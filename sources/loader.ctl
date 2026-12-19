; Copyright Piranha 1987, 2026 ArcadeGeek LTD.
; NOTE: Disassembly is Work-In-Progress.
; Label naming is loosely based on Action_ActionName_SubAction e.g. Print_HighScore_Loop.

> $6D60 @start
> $6D60 @expand=#DEF1(#SKOOLKID(addr,anchor=0)(name)#HTML(<a rel="noopener nofollow" href="https://skoolkit.ca/disassemblies/rom/#IF({{mode[base]}}==16)(hex/)asm/#IF({{mode[base]}}==16)(#EVAL({addr},16,4),#EVAL({addr})).html#IF({anchor})(#CHR(35)#IF({{mode[base]}}==16)(#EVAL({anchor},16,4),#EVAL({anchor})))">){name}#HTML(</a>))
> $6D60 @remote=main:$6D60
i $6D60

c $E09C Move Code
@ $E09C label=MoveCode
  $E09C,$03 #REGde=#N$FFFF.
  $E09F,$03 #REGhl=#N$FD49.
  $E0A2,$03 #REGbc=#N$1AC2.
  $E0A5,$02
  $E0A7,$03 Jump to #R$6D60@main(Alias_GameStart).

i $E0AA

> $FE74 @org
c $FE74 Game Entry Point
@ $FE74 label=GameEntryPoint
  $FE74,$02 Jump to #R$FE99.

i $FE76

c $FE99 Decryption
@ $FE99 label=Decryption
  $FE99,$01 Restore #REGbc from the stack.
  $FE9A,$03 #REGhl=*#SKOOLKID$5CB0(NMIADD).
  $FE9D,$04 #REGde=*#SKOOLKID$5C76(SEED).
  $FEA1,$01 #REGhl+=#REGde.
  $FEA2,$03 #REGde=#R$6D60.
  $FEA5,$01 Exchange the #REGde and #REGhl registers.
  $FEA6,$03 #REGbc=#N$8FF2.
@ $FEA9 label=Decryption_Loop
  $FEA9,$01 #REGa=*#REGhl.
  $FEAA,$01 #REGd=#N$00.
  $FEAB,$01 #REGa+=#REGe.
  $FEAC,$01 Invert the bits in #REGa.
  $FEAD,$01 #REGd=#REGa.
  $FEAE,$01 Write #REGa to *#REGhl.
  $FEAF,$02 Send #REGa to the speaker.
  $FEB1,$01 Increment #REGe by one.
  $FEB2,$01 Increment #REGhl by one.
  $FEB3,$01 Decrease #REGbc by one.
  $FEB4,$04 Jump to #R$FEA9 until #REGbc is zero.
  $FEB8,$02 Send #REGa to the speaker.
  $FEBA,$01 Restore #REGbc from the stack.
  $FEBB,$01 #REGa=#REGc.
  $FEBC,$02 #REGa+=#N$32.
  $FEBE,$03 Write #REGa to *#R$FECB.
  $FEC1,$02 Exchange the *#REGsp and #REGiy registers.
  $FEC3,$04 #REGiy=#SKOOLKID$5C3A(ERR_NR).
  $FEC7,$03 #REGsp=#N$6D5E.
  $FECA,$01 Enable interrupts.
  $FECB,$03 Jump to #R$E09C.

i $FECE
