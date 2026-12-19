#!/usr/bin/env python3
# Copyright 2026 Paul Maddern (paul@arcadegeek.co.uk)
"""Render the rooms of Flunky as an OpenSeadragon Deep Zoom image.

Each room is drawn by the game's own routines, in the same way as the
#ROOM macro in sources/flunky.ctl: $89A2 sets up the level, $9394 fetches
the room's dimensions, $93CA and $9374 set up the display, $9836 draws
the entities into the display buffer, and $94A5 copies it to the screen.

Each level is a floor plan, with a door at the back of a room leading up
the map. Rooms that are side by side are read from the lists at $A404,
$B1B4, $C017 and $CF2D. Doors are read from the complex state data,
because the list of doors at $B1C6 pairs room $0A with room $09 on level
2, when the door in room $0C is the one that leads there.

Writes palace-map.dzi plus PNG tiles into each images directory.
"""
import argparse
import math
import os
import shutil
import sys

import numpy as np
from PIL import Image
from skoolkit import ROM48, read_bin_file
from skoolkit.simulator import Simulator
from skoolkit.snapshot import get_snapshot

NAME = 'palace-map'
SCALE = 2
TILE_SIZE = 512
PAD = 24
CELL_W = 256 + 32
CELL_H = 192 + 40
TITLE_H = 40

YELLOW = (255, 255, 0)
CYAN = (0, 255, 255)
GREY = (150, 150, 150)

# level: (room data, pairs of left and right rooms, complex state data)
LEVELS = {
    1: (0xA3E6, 0xA404, 0xA33D),
    2: (0xB169, 0xB1B4, 0xAEA4),
    3: (0xBFD6, 0xC017, 0xBE25),
    4: (0xCF0A, 0xCF2D, 0xCDB9),
}

# level: {room: (column, row)}. Room $00 is the open autograph book on
# levels 2 to 4, and isn't used on level 1, so it isn't on the map.
GRID = {
    1: {5: (0, 0),
        1: (0, 1), 2: (1, 1), 3: (2, 1), 4: (3, 1)},
    2: {14: (0, 0), 5: (1, 0), 4: (2, 0), 13: (3, 0), 6: (4, 0),
        1: (1, 1), 2: (2, 1), 3: (3, 1),
        8: (3, 2), 7: (4, 2),
        9: (3, 3),
        10: (1, 4), 11: (2, 4), 12: (3, 4)},
    3: {6: (0, 0), 5: (3, 0),
        7: (0, 1), 4: (3, 1),
        8: (0, 2), 10: (1, 2), 11: (2, 2), 3: (3, 2), 12: (4, 2),
        1: (0, 3), 9: (1, 3), 2: (3, 3)},
    4: {1: (0, 0), 2: (1, 0), 3: (2, 0), 4: (3, 0), 5: (4, 0), 6: (5, 0)},
}

# Types of complex entity.
FRONT_DOOR = 0x80
BACK_DOOR = 0x81


def read_doors(memory, addr):
    """Return the pairs of front and back rooms, and the doors to levels."""
    pairs = []
    exits = {}
    while memory[addr] != 0xFF:
        room, kind, dest = memory[addr], memory[addr + 8], memory[addr + 9]
        if kind in (FRONT_DOOR, BACK_DOOR):
            if dest & 0x80:
                # Level 1's doors give a level. The others give the room on
                # level 1 to go back to.
                exits[room] = dest & 0x7F
            else:
                pair = (room, dest) if kind == BACK_DOOR else (dest, room)
                if pair not in pairs:
                    pairs.append(pair)
        addr += 12
    return pairs, exits


def read_pairs(memory, addr):
    pairs = []
    while memory[addr] != 0xFF:
        pairs.append((memory[addr], memory[addr + 1]))
        addr += 2
    return pairs


def draw_room(base, level, room):
    """Match the #ROOM macro in sources/flunky.ctl."""
    memory = base[:]
    memory[0x4000:0x5B00] = [0] * 0x1B00
    memory[0x6D88] = level
    memory[0x87FC] = room
    memory[0x87FD:0x8808] = [0] * 11
    registers = {}

    def run(start):
        # A return address of $0000 is where the simulator stops.
        memory[0x8827:0x8829] = [0, 0]
        sim = Simulator(memory, registers=dict(registers, SP=0x8827))
        sim.run(start=start, stop=0)
        memory[:] = list(sim.memory)

    run(0x89A2)
    memory[0x6D73:0x6D75] = [0xFC, 0x87]
    run(0x9394)
    memory[0x6DC6:0x6DC8] = [0x00, 0x5B]
    memory[0x6D98] = 0
    for start in (0x93CA, 0x9374, 0x9836, 0x94A5):
        run(start)
    return screen_rgb(memory)


def screen_rgb(memory):
    """Convert the Spectrum display file at $4000 into an RGB array."""
    pixels = np.zeros((192, 256, 3), dtype=np.uint8)
    for cy in range(24):
        for cx in range(32):
            attr = memory[0x5800 + cy * 32 + cx]
            level = 0xFF if attr & 0x40 else 0xD7
            ink, paper = (
                (level * (c >> 1 & 1), level * (c >> 2 & 1), level * (c & 1))
                for c in (attr & 7, attr >> 3 & 7))
            for row in range(8):
                addr = 0x4000 | (cy & 0x18) << 8 | row << 8 | (cy & 7) << 5
                byte = memory[addr | cx]
                for bit in range(8):
                    pixels[cy * 8 + row, cx * 8 + bit] = (
                        ink if byte & (0x80 >> bit) else paper)
    return pixels


def crop_room(pixels, dims):
    """Keep only the part of the screen that is inside the room."""
    left, right, top, bottom = dims
    return pixels[top * 8:min(bottom + 1, 24) * 8,
                  left * 8:min(right + 1, 32) * 8]


def draw_text(canvas, memory, x, y, text, colour):
    """Draw text with the ROM font."""
    for i, char in enumerate(text):
        addr = 0x3C00 + ord(char) * 8
        for row in range(8):
            for bit in range(8):
                if memory[addr + row] & (0x80 >> bit):
                    canvas[y + row, x + i * 8 + bit] = colour


def fill(canvas, x0, y0, x1, y1, colour):
    canvas[min(y0, y1):max(y0, y1), min(x0, x1):max(x0, x1)] = colour


def level_size(level):
    cells = GRID[level].values()
    return (max(c for c, _ in cells) + 1) * CELL_W, \
        (max(r for _, r in cells) + 1) * CELL_H + TITLE_H


def draw_level(canvas, memory, level, oy):
    data, sides, state = LEVELS[level]
    doors, exits = read_doors(memory, state)
    draw_text(canvas, memory, PAD, oy, 'LEVEL %d' % level, YELLOW)
    oy += TITLE_H
    boxes = {}
    images = {}
    for room, (col, row) in GRID[level].items():
        print('draw level %d room $%02X' % (level, room), flush=True)
        dims = memory[data + room * 5 + 1:data + room * 5 + 5]
        image = crop_room(draw_room(memory, level, room), dims)
        height, width = image.shape[:2]
        x = PAD + col * CELL_W + (CELL_W - width) // 2
        y = oy + row * CELL_H + (CELL_H - height) // 2
        boxes[room] = (x, y, x + width, y + height)
        images[room] = image

    # The links go underneath the rooms, between the middles of the cells.
    for left, right in read_pairs(memory, sides):
        (lc, lr), (rc, rr) = GRID[level][left], GRID[level][right]
        lx = PAD + lc * CELL_W + CELL_W // 2
        rx = PAD + rc * CELL_W + CELL_W // 2
        y = oy + lr * CELL_H + CELL_H // 2
        if rc > lc:
            fill(canvas, lx, y - 1, rx, y + 1, CYAN)
        else:
            # Level 4 wraps around from the last room to the first one.
            low = oy + (lr + 1) * CELL_H + 4
            for x in (lx, rx):
                fill(canvas, x - 1, y, x + 1, low, CYAN)
            fill(canvas, rx - 1, low, lx + 1, low + 2, CYAN)
    for front, back in doors:
        (fc, fr), (_, br) = GRID[level][front], GRID[level][back]
        x = PAD + fc * CELL_W + CELL_W // 2
        fill(canvas, x - 1, oy + fr * CELL_H + CELL_H // 2,
             x + 1, oy + br * CELL_H + CELL_H // 2, YELLOW)

    for room, (x0, y0, x1, y1) in boxes.items():
        fill(canvas, x0 - 2, y0 - 2, x1 + 2, y1 + 2, GREY)
        canvas[y0:y1, x0:x1] = images[room]
        label = '$%02X' % room
        fill(canvas, x0 - 2, y0 - 13, x0 + len(label) * 8, y0 - 2, (0, 0, 0))
        draw_text(canvas, memory, x0, y0 - 11, label, YELLOW)
        if room in exits:
            dest = exits[room] if level == 1 else 1
            draw_text(canvas, memory, x0, y1 + 4, 'to level %d' % dest, CYAN)


def check_grid(memory):
    """Make sure that the plan agrees with the game's own room lists."""
    for level, (_, sides, state) in LEVELS.items():
        grid = GRID[level]
        for left, right in read_pairs(memory, sides):
            if grid[left][1] != grid[right][1]:
                sys.exit('level %d: rooms %d and %d are not in the same row'
                         % (level, left, right))
        for front, back in read_doors(memory, state)[0]:
            if grid[front][0] != grid[back][0] or \
                    grid[front][1] <= grid[back][1]:
                sys.exit('level %d: room %d is not behind room %d'
                         % (level, back, front))


def compose(memory, scale):
    sizes = [level_size(level) for level in LEVELS]
    width = PAD * 2 + max(w for w, _ in sizes)
    height = PAD * 2 + sum(h for _, h in sizes)
    canvas = np.zeros((height, width, 3), dtype=np.uint8)
    y = PAD
    for level, (_, level_height) in zip(LEVELS, sizes):
        draw_level(canvas, memory, level, y)
        y += level_height
    canvas = np.repeat(np.repeat(canvas, scale, axis=0), scale, axis=1)
    return Image.fromarray(canvas)


def write_dzi(image, dest):
    width, height = image.size
    max_level = math.ceil(math.log2(max(width, height)))
    files_dir = os.path.join(dest, NAME + '_files')
    if os.path.isdir(files_dir):
        shutil.rmtree(files_dir)
    with open(os.path.join(dest, NAME + '.dzi'), 'w') as handle:
        handle.write(
            '<?xml version="1.0" encoding="UTF-8"?>\n'
            '<Image xmlns="http://schemas.microsoft.com/deepzoom/2008"\n'
            '       Format="png" Overlap="0" TileSize="%d">\n'
            '  <Size Width="%d" Height="%d"/>\n'
            '</Image>\n' % (TILE_SIZE, width, height)
        )

    written = 0
    for level in range(max_level, -1, -1):
        level_dir = os.path.join(files_dir, str(level))
        os.makedirs(level_dir)
        lw, lh = image.size
        for ty in range(math.ceil(lh / TILE_SIZE)):
            for tx in range(math.ceil(lw / TILE_SIZE)):
                x, y = tx * TILE_SIZE, ty * TILE_SIZE
                tile = image.crop((x, y, min(x + TILE_SIZE, lw),
                                   min(y + TILE_SIZE, lh)))
                tile.save(os.path.join(level_dir, '%d_%d.png' % (tx, ty)))
                written += 1
        image = image.resize((math.ceil(lw / 2), math.ceil(lh / 2)),
                             Image.Resampling.BOX)
    return written


def copy_output(src, dest):
    os.makedirs(dest, exist_ok=True)
    shutil.copy2(os.path.join(src, NAME + '.dzi'), dest)
    target = os.path.join(dest, NAME + '_files')
    if os.path.isdir(target):
        shutil.rmtree(target)
    shutil.copytree(os.path.join(src, NAME + '_files'), target)


def main(argv):
    parser = argparse.ArgumentParser(
        description='Render the Flunky Deep Zoom map.')
    parser.add_argument('snapshot', help='Flunky Z80/SNA snapshot')
    parser.add_argument('dest', nargs='+',
                        help='HTML images directory (repeat to copy)')
    parser.add_argument('--scale', type=int, default=SCALE)
    args = parser.parse_args(argv)

    memory = list(get_snapshot(args.snapshot))
    memory[0:0x4000] = list(read_bin_file(ROM48))
    check_grid(memory)
    image = compose(memory, args.scale)
    print('image %dx%d' % image.size, flush=True)

    os.makedirs(args.dest[0], exist_ok=True)
    print('wrote %d tiles' % write_dzi(image, args.dest[0]), flush=True)
    for extra in args.dest[1:]:
        copy_output(args.dest[0], extra)


if __name__ == '__main__':
    main(sys.argv[1:])
