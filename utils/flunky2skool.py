#!/usr/bin/env python3
# Copyright 2026 Paul Maddern (paul@arcadegeek.co.uk)
import sys
import os
import argparse
from collections import OrderedDict
from disassemble import Disassemble

try:
    from skoolkit.snapshot import get_snapshot
    from skoolkit import tap2sna, sna2skool
except ImportError:
    SKOOLKIT_HOME = os.environ.get('SKOOLKIT_HOME')
    if not SKOOLKIT_HOME:
        sys.stderr.write('SKOOLKIT_HOME is not set; aborting\n')
        sys.exit(1)
    if not os.path.isdir(SKOOLKIT_HOME):
        sys.stderr.write('SKOOLKIT_HOME={}; directory not found\n'.format(SKOOLKIT_HOME))
        sys.exit(1)
    sys.path.insert(0, SKOOLKIT_HOME)
    from skoolkit.snapshot import get_snapshot
    from skoolkit import tap2sna, sna2skool

FLUNKY_HOME = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
BUILD_DIR = '{}/sources'.format(FLUNKY_HOME)
FLUNKY_Z80 = '{}/Flunky.z80'.format(FLUNKY_HOME)


class Flunky:
    def __init__(self, snapshot):
        self.snapshot = snapshot

    def address(self, addr):
        return self.snapshot[addr] + self.snapshot[addr + 0x01] * 0x100

    def get_message_data(self):
        lines = []

        language = 0x00
        language_map = [
            "Spanish",
            "French",
            "German",
            "Italian",
            "English"
        ]
        messages = 0x0D
        addr = 0xDB2C
        while language < 0x05:
            lines.append(f"t ${addr:04X} Messaging: {language_map[language]}")
            lines.append(f"@ ${addr:04X} label=Messaging_{language_map[language]}")
            lines.append(f"B ${addr:04X},$01 Terminator.")
            count = 0x01
            addr += 0x01
            while messages != 0x00:
                length = 0x00
                while self.snapshot[addr] != 0x24:
                    addr += 0x01
                    length += 0x01
                lines.append(f"  ${addr-length:04X},${length:02X} #N${count:02X}: \"#STR#(#PC),$0C,($b==$24)\".")
                lines.append(f"B ${addr:04X},$01 Terminator.")
                addr += 0x01
                count += 0x01
                messages -= 0x01
            messages = 0x0D
            language += 0x01
            lines.append("")

        return '\n'.join(lines)

    def get_disassembly(self):
        pc = 0x94F3
        end = 0x9554
        lines = Disassemble(get_snapshot(FLUNKY_Z80), pc, end)
        return lines.run()


def run(subcommand):
    if not os.path.isdir(BUILD_DIR):
        os.mkdir(BUILD_DIR)
    if not os.path.isfile(FLUNKY_Z80):
        tap2sna.main(('-d', BUILD_DIR, '@{}/flunky.t2s'.format(FLUNKY_HOME)))
    flunky = Flunky(get_snapshot(FLUNKY_Z80))
    ctlfile = '{}/{}.ctl'.format(BUILD_DIR, subcommand)
    with open(ctlfile, 'wt') as f:
        f.write(getattr(flunky, methods[subcommand][0])())


###############################################################################
# Begin
###############################################################################
methods = OrderedDict((
    ('disassemble', ('get_disassembly', 'Disassemble')),
    ('message_data', ('get_message_data', 'Message Data (56108-57499)')),
    ('room_data', ('get_room_data', 'Room Data (43990-47777)'))
))
subcommands = '\n'.join('  {} - {}'.format(k, v[1]) for k, v in methods.items())
parser = argparse.ArgumentParser(
    usage='%(prog)s SUBCOMMAND',
    description="Produce a skool file snippet for \"Flunky\". SUBCOMMAND must be one of:\n\n{}".format(
        subcommands),
    formatter_class=argparse.RawTextHelpFormatter,
    add_help=False
)
parser.add_argument('subcommand', help=argparse.SUPPRESS, nargs='?')
namespace, unknown_args = parser.parse_known_args()
if unknown_args or namespace.subcommand not in methods:
    parser.exit(2, parser.format_help())
run(namespace.subcommand)
