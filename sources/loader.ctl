; Copyright Piranha 1987, 2026 ArcadeGeek LTD.
; NOTE: Disassembly is Work-In-Progress.
; Label naming is loosely based on Action_ActionName_SubAction e.g. Print_HighScore_Loop.

> $6D60 @start
> $6D60 @expand=#DEF1(#SKOOLKID(addr,anchor=0)(name)#HTML(<a rel="noopener nofollow" href="https://skoolkit.ca/disassemblies/rom/#IF({{mode[base]}}==16)(hex/)asm/#IF({{mode[base]}}==16)(#EVAL({addr},16,4),#EVAL({addr})).html#IF({anchor})(#CHR(35)#IF({{mode[base]}}==16)(#EVAL({anchor},16,4),#EVAL({anchor})))">){name}#HTML(</a>))
> $6D60 @remote=main:$6D60
i $6D60

c $E09C Move Code
@ $E09C label=Move_Code
D $E09C Moves the last part of the game up to the top of memory, and then starts
. the game. This overwrites the loader, so it can only be done once the loader
. has finished.
N $E09C The data is copied backwards from the end, as the source and destination
. overlap. It moves from #N$E288-#N$FD49 to #N$E53E-#N$FFFF.
  $E09C,$0B Copy #N$1AC2 bytes of data from #N$FD49 to #N($FFFF), working
. backwards.
  $E0A7,$03 Jump to #R$6D60@main(GameStartAlias).

i $E0AA

> $FDE8 @org
c $FDE8 Load Game Data
@ $FDE8 label=Load_GameData
D $FDE8 Loads the encrypted game data from tape. This is a faster version of
. #SKOOLKID$0556(LD-BYTES) from the ROM. It has no test for BREAK, and a failed
. load starts again from the beginning.
  $FDE8,$04 Point #REGix at the destination, #R$6D60@main(GameStartAlias).
  $FDEC,$03 Load the number of bytes to load (#N$8FF2) into #REGde.
N $FDEF Any return from this routine is an error, so use its own address as the
. return address. This makes an error start the load again.
  $FDEF,$04 Stash #R$FDE8 on the stack.
N $FDF3 The shadow zero flag is reset until the block's flag byte has been
. checked. The expected flag byte is #N$00.
  $FDF3,$01 Set the expected flag byte to #N$00.
  $FDF4,$03 Reset the zero flag, and keep it with the flag byte in #REGaf'.
  $FDF7,$01 Disable interrupts.
  $FDF8,$03 Read the tape input from port #N($FE), and move it to bit 5.
  $FDFB,$02,b$01 Keep only bit 5.
  $FDFD,$02,b$01 Set bit 0, for a blue border.
  $FDFF,$01 Store the tape level and the border colour in #REGc.
  $FE00,$01 Set the zero flag.
N $FE01 Start looking for the leader tone again. The zero flag is always set
. here, so the return is never taken.
@ $FE01 label=Load_GameData_Restart
  $FE01,$01 Return if the zero flag is not set.
N $FE02 Look for a first edge on the tape.
@ $FE02 label=Load_GameData_FindEdge
  $FE02,$05 Call #R$FE7A and jump to #R$FE01 if no edge was found.
N $FE07 Wait for about a second, to let the signal settle.
  $FE07,$03 Set the delay counter to #N$0415.
@ $FE0A label=Load_GameData_Delay
  $FE0A,$02 Loop until #REGb is zero.
  $FE0C,$05 Decrease the delay counter by one, and jump to #R$FE0A until it is
. zero.
  $FE11,$05 Call #R$FE76 and jump to #R$FE01 if no edges were found.
N $FE16 Count #N($0100,$04,$04) pairs of edges that are far enough apart to be
. the leader tone.
@ $FE16 label=Load_GameData_Leader
  $FE16,$02 Set the timing constant to #N$9C.
  $FE18,$05 Call #R$FE76 and jump to #R$FE01 if no edges were found.
  $FE1D,$05 Jump to #R$FE02 if the edges were too close together.
  $FE22,$03 Jump to #R$FE16 until all of the pairs have been counted.
N $FE25 The leader tone is followed by the shorter sync pulses.
@ $FE25 label=Load_GameData_Sync
  $FE25,$02 Set the timing constant to #N$C9.
  $FE27,$05 Call #R$FE7A and jump to #R$FE01 if no edge was found.
  $FE2C,$05 Jump to #R$FE25 if this pulse was still part of the leader tone.
  $FE31,$04 Call #R$FE7A to find the second sync pulse, and return if it was not
. found.
N $FE35 The ROM changes the border colours here, but this makes no change.
  $FE35,$01 Fetch the tape level and the border colour.
  $FE36,$02,b$01 Leave the border colour unchanged.
  $FE38,$01 Write them back to #REGc.
  $FE39,$02 Set the parity to #N$00.
  $FE3B,$02 Set the timing constant for the first bit to #N$C4.
  $FE3D,$02 Jump to #R$FE59.
N $FE3F A byte has been loaded, so either check it or store it.
@ $FE3F label=Load_GameData_Byte
  $FE3F,$03 Jump to #R$FE49 if the flag byte has not been checked yet.
  $FE42,$02 This is the same test again, so it never jumps.
  $FE44,$03 Write the loaded byte to the destination.
  $FE47,$02 Jump to #R$FE53.
N $FE49 The first byte of the block is the flag byte. It is not stored.
@ $FE49 label=Load_GameData_CheckFlag
  $FE49,$02 Keep the carry flag in bit 0 of #REGc.
  $FE4B,$02 Return if the loaded byte is not the expected flag byte.
  $FE4D,$03 Restore #REGc and the carry flag.
  $FE50,$01 Increase the byte counter by one, as the flag byte is not counted.
  $FE51,$02 Jump to #R$FE55.
N $FE53 Move on to the next byte.
@ $FE53 label=Load_GameData_NextAddress
  $FE53,$02 Move to the next destination address.
@ $FE55 label=Load_GameData_NextByte
  $FE55,$01 Decrease the byte counter by one.
  $FE56,$01 Switch to the shadow #REGaf register.
  $FE57,$02 Set the timing constant for the first bit to #N$C6.
N $FE59 Load the eight bits of a byte, lowest bit first. The ROM loads the
. highest bit first.
@ $FE59 label=Load_GameData_StartByte
  $FE59,$02 Set a marker bit, which drops out after eight bits have been loaded.
@ $FE5B label=Load_GameData_Bit
  $FE5B,$04 Call #R$FE76 and return if no edges were found.
  $FE5F,$03 Compare the time taken with #N$D8. A longer time is a one.
  $FE62,$02 Rotate the new bit into the byte.
  $FE64,$02 Set the timing constant for the next bit to #N$C4.
  $FE66,$03 Jump to #R$FE5B until the marker bit drops out.
N $FE69 The last byte on the tape makes the parity zero if the load was good.
  $FE69,$03 Merge the byte into the parity.
  $FE6C,$04 Jump to #R$FE3F until the byte counter is zero.
  $FE70,$04 Return if the parity is not zero.
N $FE74 The data loaded correctly.
  $FE74,$02 Jump to #R$FE99.

c $FE76 Find Tape Edges
@ $FE76 label=Find_TapeEdges
D $FE76 Waits for two edges on the tape. This is a faster version of
. #SKOOLKID$05E3(LD-EDGE-2) from the ROM. Enter at #R$FE7A to wait for one edge.
R $FE76 B Timing constant
R $FE76 C Current tape level (bit 5) and border colour (bits 0-2)
R $FE76 O:B Time taken, counting up from the timing constant
R $FE76 O:F Carry flag set if the edges were found, reset if time ran out
  $FE76,$04 Call #R$FE7A for the first edge, and return if it was not found.
N $FE7A Wait for one edge.
@ $FE7A label=Find_TapeEdge
  $FE7A,$02 Set the delay counter to #N$11.
@ $FE7C label=Find_TapeEdge_Delay
  $FE7C,$03 Decrease the delay counter by one, and loop until it is zero.
  $FE7F,$01 Reset the carry flag.
N $FE80 Sample the tape until its level changes.
@ $FE80 label=Find_TapeEdge_Sample
  $FE80,$02 Increase the time taken by one, and return if time has run out.
  $FE82,$04 Read the tape input from port #N($FE), and move it to bit 5.
  $FE86,$02 Do nothing. The ROM tests for BREAK here.
  $FE88,$01 Compare the input with the current tape level.
  $FE89,$02,b$01 Keep only bit 5.
  $FE8B,$02 Jump to #R$FE80 if the level has not changed.
N $FE8D Record the new level, and switch the border between blue and black.
  $FE8D,$01 Fetch the tape level and the border colour.
  $FE8E,$02,b$01 Flip the tape level, and bit 0 of the border colour.
  $FE90,$01 Write them back to #REGc.
  $FE91,$02,b$01 Keep only the border colour (bits 0-2).
  $FE93,$02,b$01 Set bit 3, to keep the MIC output off.
  $FE95,$02 Set the border colour.
  $FE97,$01 Set the carry flag, as an edge was found.
  $FE98,$01 Return.

c $FE99 Decrypt Game Data
@ $FE99 label=Decrypt_GameData
D $FE99 Decrypts the game data from #N$6D60 to #N($FD51), and then jumps to
. #R$E09C. Each byte depends on the one before it, so a wrong key ruins all of
. the data.
  $FE99,$01 Discard the address of #R$FDE8 from the stack, as the load worked.
N $FE9A The decryption key is the sum of two words in the system variables. The
. loader leaves #N$53CD and #N$326B there, so the key is #N$8638. The high byte
. stands in for the previous byte, and the low byte is a counter.
  $FE9A,$08 Add *#SKOOLKID$5C76(SEED) to *#SKOOLKID$5CB0(NMIADD) to make the
. key.
  $FEA2,$04 Point #REGhl at #R$6D60@main(GameStartAlias) and move the key to
. #REGde.
  $FEA6,$03 Set the byte counter to #N$8FF2.
N $FEA9 Decrypt each byte.
@ $FEA9 label=Decrypt_GameData_Loop
  $FEA9,$02 Fetch the encrypted byte, and merge it with the previous decrypted
. byte (or the high byte of the key, the first time).
  $FEAB,$01 Add the counter from the low byte of the key.
  $FEAC,$01 Invert the result, which gives the decrypted byte.
  $FEAD,$01 Keep the decrypted byte for decrypting the next one.
  $FEAE,$01 Write the decrypted byte back to memory.
  $FEAF,$02 Send it to port #N($FE), for the border and speaker effects.
  $FEB1,$01 Increase the counter by one.
  $FEB2,$01 Move to the next byte.
  $FEB3,$05 Decrease the byte counter by one, and jump to #R$FEA9 until it is
. zero.
  $FEB8,$02 Send #N$00 to port #N($FE), for a black border.
N $FEBA The jump to the game is hidden. The instruction at #R$FECB is loaded
. from tape as "LD HL" (#N$21), and is changed here to "JP" (#N$C3). The value
. that is used to make it, #N($91), was left on the stack by the loader.
  $FEBA,$01 Fetch the value from the stack.
  $FEBB,$03 Add #N$32 to make #N$C3.
  $FEBE,$03 Write this to *#R$FECB.
N $FEC1 Set up the registers for the game.
  $FEC1,$02 Swap #REGiy with the word on the stack. Neither value is used.
  $FEC3,$04 Point #REGiy at #SKOOLKID$5C3A(ERR_NR), as the ROM expects.
  $FEC7,$03 Set the stack pointer to #N$6D5E.
  $FECA,$01 Enable interrupts.
  $FECB,$03 Jump to #R$E09C.

i $FECE
