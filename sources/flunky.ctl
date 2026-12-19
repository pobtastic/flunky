; Copyright Piranha 1987, 2026 ArcadeGeek LTD.
; NOTE: Disassembly is Work-In-Progress.
; Label naming is loosely based on Action_ActionName_SubAction e.g. Print_HighScore_Loop.

> $4000 @start
> $4000 @expand=#IF({asm})(#DEF(#TRAPDOOR(addr)(link=The Trap Door)$link))
> $4000 @expand=#IF({asm}==0)(#DEF1(#TRAPDOOR(addr)#HTML(<a href="https://skoolkit.arcadegeek.co.uk/trapdoor/#IF({{mode[base]}}==16)(,dec/)asm/#IF({{mode[base]}}==16)(#EVAL({addr},16,4),#EVAL({addr})).html">The Trap Door</a>)))
> $4000 @expand=#DEF1(#SKOOLKID(addr,anchor=0)(name)#HTML(<a rel="noopener nofollow" href="https://skoolkit.ca/disassemblies/rom/#IF({{mode[base]}}==16)(hex/)asm/#IF({{mode[base]}}==16)(#EVAL({addr},16,4),#EVAL({addr})).html#IF({anchor})(#CHR(35)#IF({{mode[base]}}==16)(#EVAL({anchor},16,4),#EVAL({anchor})))">){name}#HTML(</a>))
> $4000 @expand=#DEF(#POKE()(anchor,text) #LINK(Pokes#$anchor)($text))
> $4000 @expand=#DEF(#COLOUR(id)#LET(ink=$id&$07)#IF({ink}>=$00)(INK:#MAP({ink})(UNKNOWN,0:BLACK,1:BLUE,2:RED,3:MAGENTA,4:GREEN,5:CYAN,6:YELLOW,7:WHITE)), #LET(paper=$id>>$03&$07)#IF({paper}>=$00)(PAPER:#MAP({paper})(UNKNOWN,0:BLACK,1:BLUE,2:RED,3:MAGENTA,4:GREEN,5:CYAN,6:YELLOW,7:WHITE))#LET(bright=$id&$40)#IF({bright}>$00)( (BRIGHT))#LET(flash=$id&$80)#IF({flash}>$00)( (FLASH: ON)))
> $4000 @expand=#DEF(#INK(id)#LET(bright=$id&$40)#LET(flash=$id&$80)#LET(ink=$id&$07)#IF({ink}>=$00)(#MAP({ink})(UNKNOWN,0:BLACK,1:BLUE,2:RED,3:MAGENTA,4:GREEN,5:CYAN,6:YELLOW,7:WHITE))#IF({bright}>$00)( (BRIGHT))#IF({flash}>$00)( (FLASH: ON)))
> $4000 @set-handle-unsupported-macros=1
> $4000 @rom
> $4000 @expand=#DEF(#ROOM(level,room)(name)#PUSHS #POKES$4000,$00,$1B00;$6D88,$level;$87FC,$room;$87FD,$00,$0B;$8827,$00;$8828,$00#SIM(start=$89A2,stop=$00,sp=$8827)#POKES$6D73,$FC;$6D74,$87#SIM(start=$9394,stop=$00,sp=$8827)#POKES$6DC6,$00;$6DC7,$5B;$6D98,$00#SIM(start=$93CA,stop=$00,sp=$8827)#SIM(start=$9374,stop=$00,sp=$8827)#SIM(start=$9836,stop=$00,sp=$8827)#SIM(start=$94A5,stop=$00,sp=$8827)#SCR$02($name)#POPS)
> $4000 @expand=#DEF(#LAYOUT(lo,hi,set,cx,cy,cw,ch,attr=$00,y=$0C,x=$10)(name)#PUSHS #POKES$4000,$00,$1B00;$5B00,$00,$0900;$6400,$FF,$0900;$6DA0,$64;$6DA2,$64;$6D95,$set;$6D97,$attr;$6D98,$00;$98C9,$00;$98CA,$5B;$87FC,$00,$02;$87FE,$lo;$87FF,$hi;$8800,$y;$8801,$x;$8802,$00,$06;$6D73,$FC;$6D74,$87;$8827,$00,$02#SIM(start=$9878,stop=$00,sp=$8827,ix=$87FC)#POKES$8827,$00,$02#SIM(start=$94A5,stop=$00,sp=$8827)#SCR$02,$cx,$cy,$cw,$ch($name)#POPS)
> $4000 @expand=#DEF(#AUTOGRAPH(addr,cx,cy,cw,ch)(name)#PUSHS #POKES$4000,$00,$1800;$5800,$38,$0300;$80B5,$00;$8827,$00,$02#SIM(start=$80B7,stop=$00,sp=$8827,ix=$addr)#SCR$02,$cx,$cy,$cw,$ch($name)#POPS)
b $4000 Loading Screen
D $4000 #UDGTABLE { =h Flunky Loading Screen. } { #SCR$02(loading) } UDGTABLE#
@ $4000 org=$4000
@ $4000 label=Loading
  $4000,$1800,$20 Pixels.
  $5800,$0300,$20 Attributes.

b $5B00 Display Buffers
@ $5B00 label=DisplayBuffer_First
D $5B00 Two buffers that the room is drawn into before it is copied to the
. screen by #R$94A5. Each has #N$18 rows of #N$20 cells, and each cell has three
. bytes, for the graphic set, the tile and the attribute.
  $5B00,$0900,$18
N $6400 The second display buffer.
@ $6400 label=DisplayBuffer_Second
  $6400,$0900,$18

i $6D00

c $6D60 Game Start Alias
@ $6D60 label=GameStartAlias
D $6D60 Jumps to the start of the game.
E $6D60 View the equivalent code in;
. #LIST
. { #TRAPDOOR$72A0 }
. LIST#
  $6D60,$03 Jump to #R$882B.

u $6D63
W $6D63,$02

g $6D65 Entities In Use
@ $6D65 label=EntitiesInUse
D $6D65 The address of the door, or other entity, that each character is using.
. There is one for each of the types #N$1F to #N$22.
W $6D65,$08

g $6D6D Room Data
@ $6D6D label=RoomData
D $6D6D Address of the room data for the current level.
W $6D6D,$02

g $6D6F Table: Data Addresses (Current Level)
@ $6D6F label=StateData_SimpleEntities
D $6D6F Addresses of the state data for the entities on the current level.
W $6D6F,$02 State data for simple entities.
@ $6D71 label=StateData_ComplexEntities
W $6D71,$02 State data for complex entities.

g $6D73 Current Character
@ $6D73 label=CurrentCharacter
D $6D73 The current character, followed by more addresses for the current level.
W $6D73,$02 Address of the complex state data for the current character.
W $6D75,$04
W $6D79,$02 Address of the last complex entity.
@ $6D7B label=ConnectedRooms
W $6D7B,$02 Address of the list of rooms that are next to each other, as pairs
. of left and right rooms.
W $6D7D,$02 Address of the list of rooms that are joined by a door, as pairs.
. The door is at the back of the first room and the front of the second.
W $6D7F,$02 Address of the state data for the guard.
W $6D81,$02 Address of the state data for the first staircase.

g $6D83 Game Flags
@ $6D83 label=GameFlags
D $6D83 Bit 2 is set while Flunky is ducking, and bit 4 while the timer is
. running.
B $6D83,$01

g $6D84 Time
@ $6D84 label=Time
D $6D84 The time left for a task, which #R$89D3 counts down.
W $6D84,$02

g $6D86 Score
@ $6D86 label=Score
D $6D86 The current score, which #R$92B5 compares with the high score.
W $6D86,$02

g $6D88 Level
@ $6D88 label=Level
D $6D88 The current level, from #N$01 to #N$04.
B $6D88,$01

g $6D89 Controls
@ $6D89 label=Controls
D $6D89 The controls that are being pressed. Bits 0 to 4 are right, left, down,
. up and fire.
B $6D89,$01

g $6D8A Current Room
@ $6D8A label=CurrentRoomIndex
D $6D8A The room that the current character is in, written by #R$9394.
B $6D8A,$01

g $6D8B Message Timer
@ $6D8B label=MessageTimer
D $6D8B Also holds other variables for the game.
B $6D8B,$01 How much longer the current message will stay on the screen.
@ $6D8C label=CorgiTargetRoom
B $6D8C,$01 Room that a corgi is walking to.
@ $6D8D label=CorgiInterest
B $6D8D,$01 How much longer a corgi will follow the meat.
@ $6D8E label=FirstCorgiState
W $6D8E,$02 Copies of the last two values for the first corgi.
@ $6D90 label=SecondCorgiState
W $6D90,$02 Copies of the last two values for the second corgi.
@ $6D92 label=ObjectCarriedType
B $6D92,$01 Type of the object that Flunky is carrying.
@ $6D93 label=FirstLayoutLoopCounter
B $6D93,$01 Store for current value of loop counter in graphic layout data
. processing (instructions #N$EE and #N$EF).
@ $6D94 label=SecondLayoutLoopCounter
B $6D94,$01 Store for current value of loop counter in graphic layout data
. processing (instructions #N$F0 and #N$F1).
@ $6D95 label=CurrentGraphicSet
B $6D95,$01 Current graphic set index.
@ $6D96 label=StoredAttribute
B $6D96,$01 Attribute for text printing.
@ $6D97 label=CurrentAttribute
B $6D97,$01 Current attribute.
@ $6D98 label=PrimaryDisplayBufferFlag
B $6D98,$01 Which display buffer is the primary one: #N$00 for #R$5B00, or
. #N$01 for #R$6400.
@ $6D99 label=AutographsCollected
B $6D99,$01 Number of autographs collected.
@ $6D9A label=ObjectCarriedWidth
B $6D9A,$01 Width of the last object that Flunky picked up.
@ $6D9B label=PendingSound
B $6D9B,$01 Index of pending sound (used by playback routine at #R$D956).
@ $6D9C label=PortcullisDropping
B $6D9C,$01 Set while the portcullis drops after being fully raised.

g $6D9D Bomb Timer
@ $6D9D label=BombTimer
D $6D9D The timer for the bomb, followed by a height that is used when an object
. is put down.
B $6D9D,$01 Counts up while the wet bomb dries by the fire, and down while its
. fuse burns.
@ $6D9E label=SurfaceHeight
B $6D9E,$01 Height of the surface that Flunky is putting an object on.

g $6D9F Room Dimensions
@ $6D9F label=TempStore_RoomDimension_Depth
D $6D9F The five bytes of dimensions for the current room, copied by #R$9394.
B $6D9F,$01
@ $6DA0 label=TempStore_RoomDimension_XCoordinateLeftEdge
B $6DA0,$01
B $6DA1,$01
@ $6DA2 label=TempStore_RoomDimension_YCoordinateTopEdge
B $6DA2,$01
B $6DA3,$01

g $6DA4 Right-Hand Edge Of Room
@ $6DA4 label=RightEdgeOfRoom
D $6DA4 Position of the right-hand edge of the room, where the left-hand edge is
. #N$64.
B $6DA4,$01

g $6DA5 Current Text Attribute
@ $6DA5 label=CurrentTextAttribute
D $6DA5 The attribute that hides everything outside the room, which is also used
. for the colour of the border.
B $6DA5,$01

g $6DA6 Lives
@ $6DA6 label=Lives
D $6DA6 The number of lives that Flunky has left.
B $6DA6,$01

g $6DA7 Level Two State
@ $6DA7 label=LevelTwoState
D $6DA7 Variables that are only used on level #N$02.
B $6DA7,$01 How far the wall panels have moved.
@ $6DA8 label=PortcullisHeight
B $6DA8,$01 Height of the portcullis.
B $6DA9,$01 Switches between #N$00 and #N($01), to slow the boats down.
B $6DAA,$01
@ $6DAB label=AndrewReaction
B $6DAB,$01 How Andrew is reacting: #N$01 to ask for a boat, #N$02 to look at
. what Flunky has brought, or #N$03 to sign the book.

g $6DAC Autograph Index
@ $6DAC label=AutographIndex
D $6DAC The autograph to add to the book, counting from #N$01 in the order of
. the records at #R$7FF4.
B $6DAC,$01

g $6DAD Pocket Flag
@ $6DAD label=PocketFlag
D $6DAD Tells #R$9165 whether to put the object being carried into a pocket
. (#N$01) or take one out (#N$00).
B $6DAD,$01

g $6DAE Guard Movement
@ $6DAE label=GuardDirection
D $6DAE How the guard is to move next.
B $6DAE,$01 Direction to go next, after the planned steps have been taken.
@ $6DAF label=GuardSteps
B $6DAF,$01 Steps left to take in the current direction.

g $6DB0 Guard Alert Timer
@ $6DB0 label=GuardAlertTimer
D $6DB0 The guard is looking for Flunky while this is not zero.
B $6DB0,$01
B $6DB1,$01 Number of shots that the guard has fired.
@ $6DB2 label=PoloBallsHit
B $6DB2,$01 Number of polo balls that Charles has hit.
W $6DB3,$06 Positions of the three polo balls in the data at #R$D29D.
@ $6DB9 label=Pockets
B $6DB9,$04 Types of the objects in Flunky's pockets. The last of these is
. always empty.
B $6DBD,$01
@ $6DBE label=EntityTouched
W $6DBE,$02 Address of the last entity found by the routines at #R$9597 to
. #R$96F2.
@ $6DC0 label=ObjectCarried
W $6DC0,$02 Address of the state data for the object being carried.

g $6DC2 Messaging Area
@ $6DC2 label=MessagingArea
D $6DC2 Attribute buffer address of the line where a message is printed.
W $6DC2,$02

g $6DC4 Current Script
@ $6DC4 label=CurrentScript
D $6DC4 Address of the script instruction that is being processed.
W $6DC4,$02

g $6DC6 Primary Display Buffer
@ $6DC6 label=PrimaryDisplayBuffer
D $6DC6 Addresses and positions that are used when the room is drawn.
W $6DC6,$02 Start address of primary display buffer.
@ $6DC8 label=CurrentRoomData
W $6DC8,$02 Address of the data for the room, written by #R$93A4 but never read.
@ $6DCA label=DrawingYCo-Ordinate
B $6DCA,$01 Base y-coordinate for graphic drawing.
@ $6DCB label=DrawingXCo-Ordinate
B $6DCB,$01 Base x-coordinate for graphic drawing.

g $6DCC Script Loops
@ $6DCC label=ScriptLoops
D $6DCC The repeats that are left, and the start address, for each of the three
. kinds of loop that a script can use.
W $6DCC,$02
@ $6DCE label=FirstScriptLoopRepeats
B $6DCE,$01 First loop.
@ $6DCF label=FirstScriptLoopAddress
W $6DCF,$02
@ $6DD1 label=SecondScriptLoopRepeats
B $6DD1,$01 Second loop.
@ $6DD2 label=SecondScriptLoopAddress
W $6DD2,$02
@ $6DD4 label=ThirdScriptLoopRepeats
B $6DD4,$01 Third loop.
@ $6DD5 label=ThirdScriptLoopAddress
W $6DD5,$02

g $6DD7 Graphic Layout Loops
@ $6DD7 label=GraphicLayoutLoops
D $6DD7 Where the loops in the graphic layout data go back to, followed by the
. delay for the timer.
W $6DD7,$02 Store for address of start of current loop in graphic layout data
. processing (instructions #N$EE and #N$EF).
W $6DD9,$02 Store for address of start of current loop in graphic layout data
. processing (instructions #N$F0 and #N$F1).
@ $6DDB label=TimerDelay
B $6DDB,$01 Delay before the timer counts down again.

g $6DDC Copy Of Flunky's Flags
@ $6DDC label=CopyOfFlunkyFlags
D $6DDC Flags for the current character, copied by #R$9394.
B $6DDC,$01
@ $6DDD label=JoystickInUse
B $6DDD,$01 Set to #N$01 when the joystick is in use.
@ $6DDE label=HighScore
W $6DDE,$02 High score.

g $6DE0 Score Digits
@ $6DE0 label=ScoreDigits
D $6DE0 Text for the numbers that are shown on the screen, each with a
. terminator.
T $6DE0,$04 Score.
B $6DE4,$01 Terminator.
T $6DE5,$04 High score.
B $6DE9,$01 Terminator.
T $6DEA,$04 Time left.
B $6DEE,$01 Terminator.

w $6DEF Table: Level Addresses
@ $6DEF label=Table_LevelAddresses
D $6DEF Eleven addresses for each of the four levels, copied to #R$6D6D by
. #R$89A2.
  $6DEF,$58,$16

b $6E47 Graphic Layout: Flunky
@ $6E47 label=GraphicLayout_Flunky
D $6E47 Flunky's graphic layouts, facing out of the screen (#R$6E47), into the
. screen (#R$6E8E) and to the side (#R$7396). Most frames are built from nested
. layouts for the arms, legs and head.
N $6E47 #UDGTABLE
. { #LAYOUT$47,$6E,$02,$0F,$0C,$05,$0A(layout-6e47) }
. UDGTABLE#
  $6E47,$02 Set the graphic set to #R$E662(#N$02).
  $6E49,$03 Process the nested layout at #R$7210, then return to the base
. coordinates.
  $6E4C,$03 Process the nested layout at #R$6E58, then return to the base
. coordinates.
  $6E4F,$03 Process the nested layout at #R$6E60, then return to the base
. coordinates.
  $6E52,$03 Process the nested layout at #R$6E68, then return to the base
. coordinates.
  $6E55,$03 Jump to the layout at #R$6E6E.
N $6E58 #UDGTABLE
. { #LAYOUT$58,$6E,$02,$0F,$0D,$02,$04(layout-6e58) }
. UDGTABLE#
  $6E58,$08 Jump to one of #R$70AE, #R$70C1, #R$6E74 at random.
N $6E60 #UDGTABLE
. { #LAYOUT$60,$6E,$02,$13,$0D,$02,$04(layout-6e60) }
. UDGTABLE#
  $6E60,$08 Jump to one of #R$70D4, #R$70E7, #R$6E81 at random.
N $6E68 #UDGTABLE
. { #LAYOUT$68,$6E,$02,$11,$13,$01,$03(layout-6e68) }
. UDGTABLE#
  $6E68,$06 Jump to one of #R$7342, #R$7328 at random.
N $6E6E #UDGTABLE
. { #LAYOUT$6E,$6E,$02,$12,$13,$01,$03(layout-6e6e) }
. UDGTABLE#
  $6E6E,$06 Jump to one of #R$734F, #R$7335 at random.
N $6E74 #UDGTABLE
. { #LAYOUT$74,$6E,$02,$10,$10,$01,$03(layout-6e74) }
. UDGTABLE#
  $6E74,$03 Move the cursor down by #N$04.
  $6E77,$03 Draw tile #N$08 in bright green ink on black paper (#N$44), then
. move down by #N($01), taking the paper from the background.
  $6E7A,$03 Draw tile #N$0D in bright green ink on black paper (#N$44), then
. move down by #N($01), taking the paper from the background.
  $6E7D,$03 Draw tile #N$0E in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $6E80,$01 Load the stored coordinates and return.
N $6E81 #UDGTABLE
. { #LAYOUT$81,$6E,$02,$13,$10,$01,$03(layout-6e81) }
. UDGTABLE#
  $6E81,$03 Move the cursor right by #N$03 and down by #N$04.
  $6E84,$03 Draw tile #N$08 in bright green ink on black paper, mirrored
. (#N$C4), then move down by #N($01), taking the paper from the background.
  $6E87,$03 Draw tile #N$0D in bright green ink on black paper, mirrored
. (#N$C4), then move down by #N($01), taking the paper from the background.
  $6E8A,$03 Draw tile #N$0E in yellow ink on black paper, mirrored (#N$86), then
. move right by #N($01), taking the paper from the background.
  $6E8D,$01 Load the stored coordinates and return.
N $6E8E #UDGTABLE
. { #LAYOUT$8E,$6E,$02,$10,$0F,$04,$07(layout-6e8e) }
. UDGTABLE#
  $6E8E,$02 Set the graphic set to #R$E662(#N$02).
  $6E90,$03 Process the nested layout at #R$6ED3, then return to the base
. coordinates.
  $6E93,$03 Move the cursor down by #N$03.
  $6E96,$03 Draw tile #N$0A in white ink on black paper (#N$07), then move right
. by #N($01), taking the paper from the background.
  $6E99,$03 Draw tile #N$0B in bright white ink on black paper (#N$47), then
. move right by #N($01), taking the paper from the background.
  $6E9C,$03 Draw tile #N$0B in bright white ink on black paper, mirrored
. (#N$C7), then move right by #N($01), taking the paper from the background.
  $6E9F,$03 Draw tile #N$0A in white ink on black paper, mirrored (#N$87), then
. move left by #N$03 and down by #N($01), taking the paper from the background.
  $6EA2,$03 Draw tile #N$60 in white ink on black paper (#N$07), then move right
. by #N($01), taking the paper from the background.
  $6EA5,$03 Draw tile #N$61 in white ink on green paper (#N$27), then move right
. by #N$01.
  $6EA8,$03 Draw tile #N$61 in white ink on green paper, mirrored (#N$A7), then
. move right by #N$01.
  $6EAB,$03 Draw tile #N$60 in white ink on black paper, mirrored (#N$87), then
. move left by #N$03 and down by #N($01), taking the paper from the background.
  $6EAE,$03 Draw tile #N$62 in bright green ink on black paper (#N$44), then
. move right by #N($01), taking the paper from the background.
  $6EB1,$03 Draw tile #N$63 in bright green ink on black paper (#N$44), then
. move right by #N($01), keeping black paper.
  $6EB4,$03 Draw tile #N$63 in bright green ink on black paper, mirrored
. (#N$C4), then move right by #N($01), keeping black paper.
  $6EB7,$03 Draw tile #N$62 in bright green ink on black paper, mirrored
. (#N$C4), then move left by #N$03 and down by #N($01), taking the paper from
. the background.
  $6EBA,$03 Draw tile #N$64 in bright green ink on black paper (#N$44), then
. move right by #N($01), taking the paper from the background.
  $6EBD,$03 Draw tile #N$66 in green ink on cyan paper (#N$2C), then move right
. by #N$01.
  $6EC0,$03 Draw tile #N$67 in green ink on cyan paper (#N$2C), then move right
. by #N$01.
  $6EC3,$03 Draw tile #N$64 in bright green ink on black paper, mirrored
. (#N$C4), then move left by #N$03 and down by #N($01), taking the paper from
. the background.
  $6EC6,$03 Draw tile #N$66 in bright green ink on black paper (#N$44), then
. move right by #N($03), taking the paper from the background.
  $6EC9,$03 Draw tile #N$66 in bright green ink on black paper, mirrored
. (#N$C4), then move right by #N($01), taking the paper from the background.
  $6ECC,$01 Load the stored coordinates and return.
N $6ECD #UDGTABLE
. { #LAYOUT$CD,$6E,$02,$10,$0C,$04,$0A(layout-6ecd) }
. UDGTABLE#
  $6ECD,$03 Process the nested layout at #R$6F56, then return to the base
. coordinates.
  $6ED0,$03 Process the nested layout at #R$6FA7, then return to the base
. coordinates.
N $6ED3 #UDGTABLE
. { #LAYOUT$D3,$6E,$02,$11,$13,$02,$03(layout-6ed3) }
. UDGTABLE#
  $6ED3,$03 Process the nested layout at #R$704C, then return to the base
. coordinates.
  $6ED6,$03 Jump to the layout at #R$7059.
N $6ED9 #UDGTABLE
. { #LAYOUT$D9,$6E,$02,$10,$0C,$04,$0A(layout-6ed9) }
. UDGTABLE#
  $6ED9,$03 Process the nested layout at #R$6F56, then return to the base
. coordinates.
  $6EDC,$03 Process the nested layout at #R$6F95, then return to the base
. coordinates.
  $6EDF,$03 Process the nested layout at #R$7080, then return to the base
. coordinates.
  $6EE2,$03 Jump to the layout at #R$7059.
N $6EE5 #UDGTABLE
. { #LAYOUT$E5,$6E,$02,$10,$0C,$04,$0A(layout-6ee5) }
. UDGTABLE#
  $6EE5,$03 Process the nested layout at #R$6F56, then return to the base
. coordinates.
  $6EE8,$03 Process the nested layout at #R$6F95, then return to the base
. coordinates.
  $6EEB,$03 Process the nested layout at #R$709A, then return to the base
. coordinates.
  $6EEE,$03 Jump to the layout at #R$7059.
N $6EF1 #UDGTABLE
. { #LAYOUT$F1,$6E,$02,$10,$0C,$04,$0A(layout-6ef1) }
. UDGTABLE#
N $6EF1 #HTML(#AUDIO0(flunky-footstep.wav)(#INCLUDE(FlunkyFootstep)))
  $6EF1,$02 Queue sound #N$13.
  $6EF3,$03 Process the nested layout at #R$6F56, then return to the base
. coordinates.
  $6EF6,$03 Process the nested layout at #R$6F95, then return to the base
. coordinates.
  $6EF9,$03 Process the nested layout at #R$709A, then return to the base
. coordinates.
  $6EFC,$03 Jump to the layout at #R$7073.
N $6EFF #UDGTABLE
. { #LAYOUT$FF,$6E,$02,$10,$0C,$04,$0A(layout-6eff) }
. UDGTABLE#
  $6EFF,$03 Process the nested layout at #R$6F56, then return to the base
. coordinates.
  $6F02,$03 Process the nested layout at #R$6F95, then return to the base
. coordinates.
  $6F05,$03 Process the nested layout at #R$704C, then return to the base
. coordinates.
  $6F08,$03 Jump to the layout at #R$708D.
N $6F0B #UDGTABLE
. { #LAYOUT$0B,$6F,$02,$10,$0C,$04,$0A(layout-6f0b) }
. UDGTABLE#
  $6F0B,$03 Process the nested layout at #R$6F56, then return to the base
. coordinates.
  $6F0E,$03 Process the nested layout at #R$6F95, then return to the base
. coordinates.
  $6F11,$03 Process the nested layout at #R$704C, then return to the base
. coordinates.
  $6F14,$03 Jump to the layout at #R$70A4.
N $6F17 #UDGTABLE
. { #LAYOUT$17,$6F,$02,$10,$0C,$04,$0A(layout-6f17) }
. UDGTABLE#
N $6F17 #HTML(#AUDIO0(flunky-footstep.wav)(#INCLUDE(FlunkyFootstep)))
  $6F17,$02 Queue sound #N$13.
  $6F19,$03 Process the nested layout at #R$6F56, then return to the base
. coordinates.
  $6F1C,$03 Process the nested layout at #R$6F95, then return to the base
. coordinates.
  $6F1F,$03 Process the nested layout at #R$7066, then return to the base
. coordinates.
  $6F22,$03 Jump to the layout at #R$70A4.
N $6F25 #UDGTABLE
. { #LAYOUT$25,$6F,$02,$0F,$0C,$06,$0A(layout-6f25) }
. UDGTABLE#
  $6F25,$03 Process the nested layout at #R$6F4D, then return to the base
. coordinates.
  $6F28,$03 Process the nested layout at #R$70AE, then return to the base
. coordinates.
  $6F2B,$03 Jump to the layout at #R$70D4.
N $6F2E #UDGTABLE
. { #LAYOUT$2E,$6F,$02,$0F,$0C,$06,$0A(layout-6f2e) }
. UDGTABLE#
  $6F2E,$03 Process the nested layout at #R$6F4D, then return to the base
. coordinates.
  $6F31,$03 Process the nested layout at #R$70C1, then return to the base
. coordinates.
  $6F34,$03 Jump to the layout at #R$70E7.
N $6F37 #UDGTABLE
. { #LAYOUT$37,$6F,$02,$10,$0C,$04,$0A(layout-6f37) }
. UDGTABLE#
  $6F37,$02 Set the graphic set to #R$E662(#N$02).
  $6F39,$03 Process the nested layout at #R$70FA, then return to the base
. coordinates.
  $6F3C,$03 Process the nested layout at #R$710A, then return to the base
. coordinates.
  $6F3F,$03 Jump to the layout at #R$6F4D.
N $6F42 #UDGTABLE
. { #LAYOUT$42,$6F,$02,$0F,$0C,$06,$0A(layout-6f42) }
. UDGTABLE#
  $6F42,$02 Set the graphic set to #R$E662(#N$02).
  $6F44,$03 Process the nested layout at #R$711A, then return to the base
. coordinates.
  $6F47,$03 Process the nested layout at #R$712D, then return to the base
. coordinates.
  $6F4A,$03 Jump to the layout at #R$6F4D.
N $6F4D #UDGTABLE
. { #LAYOUT$4D,$6F,$02,$10,$0C,$04,$0A(layout-6f4d) }
. UDGTABLE#
  $6F4D,$03 Process the nested layout at #R$6F56, then return to the base
. coordinates.
  $6F50,$03 Process the nested layout at #R$704C, then return to the base
. coordinates.
  $6F53,$03 Jump to the layout at #R$7059.
N $6F56 #UDGTABLE
. { #LAYOUT$56,$6F,$02,$10,$0C,$04,$07(layout-6f56) }
. UDGTABLE#
  $6F56,$02 Set the graphic set to #R$E662(#N$02).
  $6F58,$03 Draw tile #N$0A in bright white ink on black paper (#N$47), then
. move right by #N($01), taking the paper from the background.
  $6F5B,$03 Draw tile #N$0B in bright white ink on black paper (#N$47), then
. move right by #N($01), taking the paper from the background.
  $6F5E,$03 Draw tile #N$0B in bright white ink on black paper, mirrored
. (#N$C7), then move right by #N($01), taking the paper from the background.
  $6F61,$03 Draw tile #N$0A in bright white ink on black paper, mirrored
. (#N$C7), then move left by #N$03 and down by #N($01), taking the paper from
. the background.
  $6F64,$03 Draw tile #N$1B in bright white ink on black paper (#N$47), then
. move right by #N($01), taking the paper from the background.
  $6F67,$03 Draw tile #N$00 in white ink on white paper (#N$3F), then move right
. by #N$01.
  $6F6A,$03 Draw tile #N$00 in white ink on white paper (#N$3F), then move right
. by #N$01.
  $6F6D,$03 Draw tile #N$1B in bright white ink on black paper, mirrored
. (#N$C7), then move left by #N$03 and down by #N($01), taking the paper from
. the background.
  $6F70,$03 Draw tile #N$60 in bright white ink on black paper (#N$47), then
. move right by #N($01), taking the paper from the background.
  $6F73,$03 Draw tile #N$61 in bright white ink on green paper (#N$67), then
. move right by #N$01.
  $6F76,$03 Draw tile #N$61 in bright white ink on green paper, mirrored
. (#N$E7), then move right by #N$01.
  $6F79,$03 Draw tile #N$60 in bright white ink on black paper, mirrored
. (#N$C7), then move left by #N$02 and down by #N($01), taking the paper from
. the background.
  $6F7C,$03 Draw tile #N$63 in bright green ink on black paper (#N$44), then
. move right by #N($01), keeping black paper.
  $6F7F,$03 Draw tile #N$63 in bright green ink on black paper, mirrored
. (#N$C4), then move left by #N$01 and down by #N($01), keeping black paper.
  $6F82,$03 Draw tile #N$00 in green ink on green paper (#N$24), then move right
. by #N$01.
  $6F85,$03 Draw tile #N$00 in green ink on green paper (#N$24), then move left
. by #N$01 and down by #N$01.
  $6F88,$03 Draw tile #N$00 in green ink on green paper (#N$24), then move right
. by #N$01.
  $6F8B,$03 Draw tile #N$65 in bright green ink on cyan paper (#N$6C), then move
. left by #N$01 and down by #N$01.
  $6F8E,$03 Draw tile #N$66 in bright green ink on cyan paper (#N$6C), then move
. right by #N$01.
  $6F91,$03 Draw tile #N$67 in bright green ink on cyan paper (#N$6C), then move
. right by #N$01.
  $6F94,$01 Load the stored coordinates and return.
N $6F95 #UDGTABLE
. { #LAYOUT$95,$6F,$02,$10,$0F,$04,$04(layout-6f95) }
. UDGTABLE#
  $6F95,$03 Jump to #R$6FF8 if bit #N$04 of the current character's flags is
. set.
  $6F98,$0F,$0F Increment the index and jump to one of #R$6FC6, #R$6FAA,
. #R$6FDF, #R$6FDF, #R$6FAA, #R$6FC6.
N $6FA7 #UDGTABLE
. { #LAYOUT$A7,$6F,$02,$10,$0F,$04,$04(layout-6fa7) }
. UDGTABLE#
  $6FA7,$03 Jump to #R$6FF8 if bit #N$04 of the current character's flags is
. set.
N $6FAA #UDGTABLE
. { #LAYOUT$AA,$6F,$02,$10,$0F,$04,$04(layout-6faa) }
. UDGTABLE#
  $6FAA,$03 Move the cursor down by #N$03.
  $6FAD,$03 Draw tile #N$62 in green ink on black paper (#N$04), then move right
. by #N($03), taking the paper from the background.
  $6FB0,$03 Draw tile #N$62 in green ink on black paper, mirrored (#N$84), then
. move left by #N$03 and down by #N($01), taking the paper from the background.
  $6FB3,$03 Draw tile #N$64 in bright green ink on black paper (#N$44), then
. move right by #N($03), taking the paper from the background.
  $6FB6,$03 Draw tile #N$64 in bright green ink on black paper, mirrored
. (#N$C4), then move left by #N$03 and down by #N($01), taking the paper from
. the background.
  $6FB9,$03 Draw tile #N$0D in bright green ink on black paper (#N$44), then
. move right by #N($03), taking the paper from the background.
  $6FBC,$03 Draw tile #N$0D in bright green ink on black paper, mirrored
. (#N$C4), then move left by #N$03 and down by #N($01), taking the paper from
. the background.
  $6FBF,$03 Draw tile #N$0E in yellow ink on black paper (#N$06), then move
. right by #N($03), taking the paper from the background.
  $6FC2,$03 Draw tile #N$0E in yellow ink on black paper, mirrored (#N$86), then
. move right by #N($01), taking the paper from the background.
  $6FC5,$01 Load the stored coordinates and return.
N $6FC6 #UDGTABLE
. { #LAYOUT$C6,$6F,$02,$10,$0F,$04,$03(layout-6fc6) }
. UDGTABLE#
  $6FC6,$03 Move the cursor down by #N$03.
  $6FC9,$03 Draw tile #N$62 in green ink on black paper (#N$04), then move right
. by #N($03), taking the paper from the background.
  $6FCC,$03 Draw tile #N$62 in green ink on black paper, mirrored (#N$84), then
. move left by #N$03 and down by #N($01), taking the paper from the background.
  $6FCF,$03 Draw tile #N$64 in bright green ink on black paper (#N$44), then
. move right by #N($03), taking the paper from the background.
  $6FD2,$03 Draw tile #N$64 in bright green ink on black paper, mirrored
. (#N$C4), then move left by #N$03 and down by #N($01), taking the paper from
. the background.
  $6FD5,$03 Draw tile #N$68 in bright green ink on black paper (#N$44), then
. move right by #N($01), taking the paper from the background.
  $6FD8,$03 Draw tile #N$69 in bright green ink on yellow paper (#N$74), then
. move right by #N$02.
  $6FDB,$03 Draw tile #N$11 in bright green ink on black paper, mirrored
. (#N$C4), then move right by #N($01), taking the paper from the background.
  $6FDE,$01 Load the stored coordinates and return.
N $6FDF #UDGTABLE
. { #LAYOUT$DF,$6F,$02,$10,$0F,$04,$03(layout-6fdf) }
. UDGTABLE#
  $6FDF,$03 Move the cursor down by #N$03.
  $6FE2,$03 Draw tile #N$62 in green ink on black paper (#N$04), then move right
. by #N($03), taking the paper from the background.
  $6FE5,$03 Draw tile #N$62 in green ink on black paper, mirrored (#N$84), then
. move left by #N$03 and down by #N($01), taking the paper from the background.
  $6FE8,$03 Draw tile #N$64 in bright green ink on black paper (#N$44), then
. move right by #N($03), taking the paper from the background.
  $6FEB,$03 Draw tile #N$64 in bright green ink on black paper, mirrored
. (#N$C4), then move left by #N$03 and down by #N($01), taking the paper from
. the background.
  $6FEE,$03 Draw tile #N$11 in bright green ink on black paper (#N$44), then
. move right by #N($02), taking the paper from the background.
  $6FF1,$03 Draw tile #N$69 in bright green ink on yellow paper, mirrored
. (#N$F4), then move right by #N$01.
  $6FF4,$03 Draw tile #N$68 in bright green ink on black paper, mirrored
. (#N$C4), then move right by #N($01), taking the paper from the background.
  $6FF7,$01 Load the stored coordinates and return.
N $6FF8 #UDGTABLE
. { #LAYOUT$F8,$6F,$02,$10,$0F,$04,$03(layout-6ff8) }
. UDGTABLE#
  $6FF8,$09,$09 Jump to one of #R$7001, #R$7001, #R$7017, #R$7030, using the
. index at #R$6D9A.
N $7001 #UDGTABLE
. { #LAYOUT$01,$70,$02,$10,$0F,$04,$03(layout-7001) }
. UDGTABLE#
  $7001,$03 Move the cursor down by #N$03.
  $7004,$03 Draw tile #N$62 in green ink on black paper (#N$04), then move right
. by #N($03), taking the paper from the background.
  $7007,$03 Draw tile #N$62 in green ink on black paper, mirrored (#N$84), then
. move left by #N$03 and down by #N($01), taking the paper from the background.
  $700A,$03 Draw tile #N$64 in bright green ink on black paper (#N$44), then
. move right by #N($03), taking the paper from the background.
  $700D,$03 Draw tile #N$64 in bright green ink on black paper, mirrored
. (#N$C4), then move left by #N$03 and down by #N($01), taking the paper from
. the background.
  $7010,$03 Draw tile #N$7C in green ink on black paper (#N$04), then move right
. by #N($03), taking the paper from the background.
  $7013,$03 Draw tile #N$7C in green ink on black paper, mirrored (#N$84), then
. move right by #N($01), taking the paper from the background.
  $7016,$01 Load the stored coordinates and return.
N $7017 #UDGTABLE
. { #LAYOUT$17,$70,$02,$0F,$0F,$05,$03(layout-7017) }
. UDGTABLE#
  $7017,$03 Move the cursor down by #N$03.
  $701A,$03 Draw tile #N$62 in green ink on black paper (#N$04), then move right
. by #N($03), taking the paper from the background.
  $701D,$03 Draw tile #N$62 in green ink on black paper, mirrored (#N$84), then
. move left by #N$03 and down by #N($01), taking the paper from the background.
  $7020,$03 Draw tile #N$7D in bright green ink on black paper (#N$44), then
. move right by #N($03), taking the paper from the background.
  $7023,$03 Draw tile #N$64 in bright green ink on black paper, mirrored
. (#N$C4), then move left by #N$04 and down by #N($01), taking the paper from
. the background.
  $7026,$03 Draw tile #N$7F in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $7029,$03 Draw tile #N$7E in bright green ink on black paper (#N$44), then
. move right by #N($03), taking the paper from the background.
  $702C,$03 Draw tile #N$7C in green ink on black paper, mirrored (#N$84), then
. move right by #N($01), taking the paper from the background.
  $702F,$01 Load the stored coordinates and return.
N $7030 #UDGTABLE
. { #LAYOUT$30,$70,$02,$0F,$0F,$06,$03(layout-7030) }
. UDGTABLE#
  $7030,$03 Move the cursor down by #N$03.
  $7033,$03 Draw tile #N$62 in green ink on black paper (#N$04), then move right
. by #N($03), taking the paper from the background.
  $7036,$03 Draw tile #N$62 in green ink on black paper, mirrored (#N$84), then
. move left by #N$03 and down by #N($01), taking the paper from the background.
  $7039,$03 Draw tile #N$7D in bright green ink on black paper (#N$44), then
. move right by #N($03), taking the paper from the background.
  $703C,$03 Draw tile #N$7D in bright green ink on black paper, mirrored
. (#N$C4), then move left by #N$04 and down by #N($01), taking the paper from
. the background.
  $703F,$03 Draw tile #N$7F in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $7042,$03 Draw tile #N$7E in bright green ink on black paper (#N$44), then
. move right by #N($03), taking the paper from the background.
  $7045,$03 Draw tile #N$7E in bright green ink on black paper, mirrored
. (#N$C4), then move right by #N($01), taking the paper from the background.
  $7048,$03 Draw tile #N$7F in yellow ink on black paper, mirrored (#N$86), then
. move right by #N($01), taking the paper from the background.
  $704B,$01 Load the stored coordinates and return.
N $704C #UDGTABLE
. { #LAYOUT$4C,$70,$02,$11,$13,$01,$03(layout-704c) }
. UDGTABLE#
  $704C,$03 Move the cursor right by #N$01 and down by #N$07.
  $704F,$03 Draw tile #N$13 in bright cyan ink on black paper (#N$45), then move
. down by #N($01), taking the paper from the background.
  $7052,$03 Draw tile #N$14 in blue ink on black paper (#N$01), then move down
. by #N($01), taking the paper from the background.
  $7055,$03 Draw tile #N$15 in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $7058,$01 Load the stored coordinates and return.
N $7059 #UDGTABLE
. { #LAYOUT$59,$70,$02,$12,$13,$01,$03(layout-7059) }
. UDGTABLE#
  $7059,$03 Move the cursor right by #N$02 and down by #N$07.
  $705C,$03 Draw tile #N$13 in bright cyan ink on black paper, mirrored (#N$C5),
. then move down by #N($01), taking the paper from the background.
  $705F,$03 Draw tile #N$14 in blue ink on black paper, mirrored (#N$81), then
. move down by #N($01), taking the paper from the background.
  $7062,$03 Draw tile #N$15 in blue ink on black paper, mirrored (#N$81), then
. move right by #N($01), taking the paper from the background.
  $7065,$01 Load the stored coordinates and return.
N $7066 #UDGTABLE
. { #LAYOUT$66,$70,$02,$11,$13,$01,$03(layout-7066) }
. UDGTABLE#
  $7066,$03 Move the cursor right by #N$01 and down by #N$07.
  $7069,$03 Draw tile #N$13 in bright cyan ink on black paper (#N$45), then move
. down by #N($01), taking the paper from the background.
  $706C,$03 Draw tile #N$6A in blue ink on black paper (#N$01), then move down
. by #N($01), taking the paper from the background.
  $706F,$03 Draw tile #N$6B in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $7072,$01 Load the stored coordinates and return.
N $7073 #UDGTABLE
. { #LAYOUT$73,$70,$02,$12,$13,$01,$03(layout-7073) }
. UDGTABLE#
  $7073,$03 Move the cursor right by #N$02 and down by #N$07.
  $7076,$03 Draw tile #N$13 in bright cyan ink on black paper, mirrored (#N$C5),
. then move down by #N($01), taking the paper from the background.
  $7079,$03 Draw tile #N$6A in blue ink on black paper, mirrored (#N$81), then
. move down by #N($01), taking the paper from the background.
  $707C,$03 Draw tile #N$6B in blue ink on black paper, mirrored (#N$81), then
. move right by #N($01), taking the paper from the background.
  $707F,$01 Load the stored coordinates and return.
N $7080 #UDGTABLE
. { #LAYOUT$80,$70,$02,$11,$13,$01,$03(layout-7080) }
. UDGTABLE#
  $7080,$03 Move the cursor right by #N$01 and down by #N$07.
  $7083,$03 Draw tile #N$18 in bright cyan ink on black paper (#N$45), then move
. down by #N($01), taking the paper from the background.
  $7086,$03 Draw tile #N$19 in blue ink on black paper (#N$01), then move down
. by #N($01), taking the paper from the background.
  $7089,$03 Draw tile #N$1A in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $708C,$01 Load the stored coordinates and return.
N $708D #UDGTABLE
. { #LAYOUT$8D,$70,$02,$12,$13,$01,$03(layout-708d) }
. UDGTABLE#
  $708D,$03 Move the cursor right by #N$02 and down by #N$07.
  $7090,$03 Draw tile #N$18 in bright cyan ink on black paper, mirrored (#N$C5),
. then move down by #N($01), taking the paper from the background.
  $7093,$03 Draw tile #N$19 in blue ink on black paper, mirrored (#N$81), then
. move down by #N($01), taking the paper from the background.
  $7096,$03 Draw tile #N$1A in blue ink on black paper, mirrored (#N$81), then
. move right by #N($01), taking the paper from the background.
  $7099,$01 Load the stored coordinates and return.
N $709A #UDGTABLE
. { #LAYOUT$9A,$70,$02,$11,$13,$01,$02(layout-709a) }
. UDGTABLE#
  $709A,$03 Move the cursor right by #N$01 and down by #N$07.
  $709D,$03 Draw tile #N$18 in bright cyan ink on black paper (#N$45), then move
. down by #N($01), taking the paper from the background.
  $70A0,$03 Draw tile #N$15 in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $70A3,$01 Load the stored coordinates and return.
N $70A4 #UDGTABLE
. { #LAYOUT$A4,$70,$02,$12,$13,$01,$02(layout-70a4) }
. UDGTABLE#
  $70A4,$03 Move the cursor right by #N$02 and down by #N$07.
  $70A7,$03 Draw tile #N$18 in bright cyan ink on black paper, mirrored (#N$C5),
. then move down by #N($01), taking the paper from the background.
  $70AA,$03 Draw tile #N$15 in blue ink on black paper, mirrored (#N$81), then
. move right by #N($01), taking the paper from the background.
  $70AD,$01 Load the stored coordinates and return.
N $70AE #UDGTABLE
. { #LAYOUT$AE,$70,$02,$0F,$0D,$02,$04(layout-70ae) }
. UDGTABLE#
  $70AE,$03 Move the cursor left by #N$01 and down by #N$01.
  $70B1,$03 Draw tile #N$6C in yellow ink on black paper (#N$06), then move down
. by #N($01), taking the paper from the background.
  $70B4,$03 Draw tile #N$6D in bright green ink on black paper (#N$44), then
. move down by #N($01), taking the paper from the background.
  $70B7,$03 Draw tile #N$6E in green ink on black paper (#N$04), then move right
. by #N($01), taking the paper from the background.
  $70BA,$03 Draw tile #N$6F in bright green ink on black paper (#N$44), then
. move down by #N($01), taking the paper from the background.
  $70BD,$03 Draw tile #N$70 in green ink on black paper (#N$04), then move right
. by #N($01), taking the paper from the background.
  $70C0,$01 Load the stored coordinates and return.
N $70C1 #UDGTABLE
. { #LAYOUT$C1,$70,$02,$0F,$0E,$02,$03(layout-70c1) }
. UDGTABLE#
  $70C1,$03 Move the cursor left by #N$01 and down by #N$02.
  $70C4,$03 Draw tile #N$6C in yellow ink on black paper (#N$06), then move down
. by #N($01), taking the paper from the background.
  $70C7,$03 Draw tile #N$71 in bright green ink on black paper (#N$44), then
. move right by #N($01), taking the paper from the background.
  $70CA,$03 Draw tile #N$72 in bright green ink on black paper (#N$44), then
. move left by #N$01 and down by #N($01), taking the paper from the background.
  $70CD,$03 Draw tile #N$73 in bright green ink on black paper (#N$44), then
. move right by #N($01), taking the paper from the background.
  $70D0,$03 Draw tile #N$74 in bright green ink on black paper (#N$44), then
. move right by #N($01), taking the paper from the background.
  $70D3,$01 Load the stored coordinates and return.
N $70D4 #UDGTABLE
. { #LAYOUT$D4,$70,$02,$13,$0D,$02,$04(layout-70d4) }
. UDGTABLE#
  $70D4,$03 Move the cursor right by #N$04 and down by #N$01.
  $70D7,$03 Draw tile #N$6C in yellow ink on black paper, mirrored (#N$86), then
. move down by #N($01), taking the paper from the background.
  $70DA,$03 Draw tile #N$6D in bright green ink on black paper, mirrored
. (#N$C4), then move left by #N$01 and down by #N($01), taking the paper from
. the background.
  $70DD,$03 Draw tile #N$6F in bright green ink on black paper, mirrored
. (#N$C4), then move right by #N($01), taking the paper from the background.
  $70E0,$03 Draw tile #N$6E in green ink on black paper, mirrored (#N$84), then
. move left by #N$01 and down by #N($01), taking the paper from the background.
  $70E3,$03 Draw tile #N$70 in green ink on black paper, mirrored (#N$84), then
. move right by #N($01), taking the paper from the background.
  $70E6,$01 Load the stored coordinates and return.
N $70E7 #UDGTABLE
. { #LAYOUT$E7,$70,$02,$13,$0E,$02,$03(layout-70e7) }
. UDGTABLE#
  $70E7,$03 Move the cursor right by #N$04 and down by #N$02.
  $70EA,$03 Draw tile #N$6C in yellow ink on black paper, mirrored (#N$86), then
. move left by #N$01 and down by #N($01), taking the paper from the background.
  $70ED,$03 Draw tile #N$72 in bright green ink on black paper, mirrored
. (#N$C4), then move right by #N($01), taking the paper from the background.
  $70F0,$03 Draw tile #N$71 in bright green ink on black paper, mirrored
. (#N$C4), then move left by #N$01 and down by #N($01), taking the paper from
. the background.
  $70F3,$03 Draw tile #N$74 in bright green ink on black paper, mirrored
. (#N$C4), then move right by #N($01), taking the paper from the background.
  $70F6,$03 Draw tile #N$73 in bright green ink on black paper, mirrored
. (#N$C4), then move right by #N($01), taking the paper from the background.
  $70F9,$01 Load the stored coordinates and return.
N $70FA #UDGTABLE
. { #LAYOUT$FA,$70,$02,$10,$0D,$01,$04(layout-70fa) }
. UDGTABLE#
  $70FA,$03 Move the cursor down by #N$01.
  $70FD,$03 Draw tile #N$00 in green ink on green paper (#N$24), then move down
. by #N$01.
  $7100,$03 Draw tile #N$00 in green ink on green paper (#N$24), then move down
. by #N$01.
  $7103,$03 Draw tile #N$87 in green ink on black paper (#N$04), then move down
. by #N($01), taking the paper from the background.
  $7106,$03 Draw tile #N$86 in green ink on black paper (#N$04), then move right
. by #N($01), taking the paper from the background.
  $7109,$01 Load the stored coordinates and return.
N $710A #UDGTABLE
. { #LAYOUT$0A,$71,$02,$13,$0D,$01,$04(layout-710a) }
. UDGTABLE#
  $710A,$03 Move the cursor right by #N$03 and down by #N$01.
  $710D,$03 Draw tile #N$00 in green ink on green paper (#N$24), then move down
. by #N$01.
  $7110,$03 Draw tile #N$00 in green ink on green paper (#N$24), then move down
. by #N$01.
  $7113,$03 Draw tile #N$87 in green ink on black paper, mirrored (#N$84), then
. move down by #N($01), taking the paper from the background.
  $7116,$03 Draw tile #N$86 in green ink on black paper, mirrored (#N$84), then
. move right by #N($01), taking the paper from the background.
  $7119,$01 Load the stored coordinates and return.
N $711A #UDGTABLE
. { #LAYOUT$1A,$71,$02,$0F,$0E,$02,$03(layout-711a) }
. UDGTABLE#
  $711A,$03 Move the cursor left by #N$01 and down by #N$02.
  $711D,$03 Draw tile #N$83 in green ink on black paper (#N$04), then move right
. by #N($01), taking the paper from the background.
  $7120,$03 Draw tile #N$00 in green ink on green paper (#N$24), then move left
. by #N$01 and down by #N$01.
  $7123,$03 Draw tile #N$84 in green ink on black paper (#N$04), then move right
. by #N($01), taking the paper from the background.
  $7126,$03 Draw tile #N$85 in bright green ink on black paper (#N$44), then
. move down by #N($01), taking the paper from the background.
  $7129,$03 Draw tile #N$86 in green ink on black paper (#N$04), then move right
. by #N($01), taking the paper from the background.
  $712C,$01 Load the stored coordinates and return.
N $712D #UDGTABLE
. { #LAYOUT$2D,$71,$02,$13,$0E,$02,$03(layout-712d) }
. UDGTABLE#
  $712D,$03 Move the cursor right by #N$03 and down by #N$02.
  $7130,$03 Draw tile #N$00 in green ink on green paper (#N$24), then move right
. by #N$01.
  $7133,$03 Draw tile #N$83 in green ink on black paper, mirrored (#N$84), then
. move left by #N$01 and down by #N($01), taking the paper from the background.
  $7136,$03 Draw tile #N$85 in bright green ink on black paper, mirrored
. (#N$C4), then move right by #N($01), taking the paper from the background.
  $7139,$03 Draw tile #N$84 in green ink on black paper, mirrored (#N$84), then
. move left by #N$01 and down by #N($01), taking the paper from the background.
  $713C,$03 Draw tile #N$86 in green ink on black paper, mirrored (#N$84), then
. move right by #N($01), taking the paper from the background.
  $713F,$01 Load the stored coordinates and return.
N $7140 #UDGTABLE
. { #LAYOUT$40,$71,$02,$10,$0F,$04,$07(layout-7140) }
. UDGTABLE#
  $7140,$02 Set the graphic set to #R$E662(#N$02).
  $7142,$03 Move the cursor down by #N$03.
  $7145,$03 Draw tile #N$0A in white ink on black paper (#N$07), then move right
. by #N($01), taking the paper from the background.
  $7148,$03 Draw tile #N$0B in bright white ink on black paper (#N$47), then
. move right by #N($01), taking the paper from the background.
  $714B,$03 Draw tile #N$0B in bright white ink on black paper, mirrored
. (#N$C7), then move right by #N($01), taking the paper from the background.
  $714E,$03 Draw tile #N$0A in white ink on black paper, mirrored (#N$87), then
. move left by #N$03 and down by #N($01), taking the paper from the background.
  $7151,$03 Draw tile #N$1B in white ink on black paper (#N$07), then move right
. by #N($01), taking the paper from the background.
  $7154,$03 Draw tile #N$00 in white ink on white paper (#N$3F), then move right
. by #N$01.
  $7157,$03 Draw tile #N$00 in white ink on white paper (#N$3F), then move right
. by #N$01.
  $715A,$03 Draw tile #N$1B in white ink on black paper, mirrored (#N$87), then
. move left by #N$03 and down by #N($01), taking the paper from the background.
  $715D,$03 Draw tile #N$60 in white ink on black paper (#N$07), then move right
. by #N($01), taking the paper from the background.
  $7160,$03 Draw tile #N$61 in white ink on yellow paper (#N$37), then move
. right by #N$01.
  $7163,$03 Draw tile #N$61 in white ink on yellow paper, mirrored (#N$B7), then
. move right by #N$01.
  $7166,$03 Draw tile #N$60 in white ink on black paper, mirrored (#N$87), then
. move left by #N$03 and down by #N($01), taking the paper from the background.
  $7169,$03 Draw tile #N$08 in bright green ink on black paper (#N$44), then
. move right by #N($01), taking the paper from the background.
  $716C,$03 Draw tile #N$80 in green ink on yellow paper (#N$34), then move
. right by #N$01.
  $716F,$03 Draw tile #N$80 in green ink on yellow paper, mirrored (#N$B4), then
. move right by #N$01.
  $7172,$03 Draw tile #N$08 in green ink on black paper, mirrored (#N$84), then
. move left by #N$03 and down by #N($01), taking the paper from the background.
  $7175,$03 Draw tile #N$0D in bright green ink on black paper (#N$44), then
. move right by #N($01), taking the paper from the background.
  $7178,$03 Draw tile #N$13 in bright cyan ink on black paper (#N$45), then move
. right by #N($01), taking the paper from the background.
  $717B,$03 Draw tile #N$13 in bright cyan ink on black paper, mirrored (#N$C5),
. then move right by #N($01), taking the paper from the background.
  $717E,$03 Draw tile #N$0D in bright green ink on black paper, mirrored
. (#N$C4), then move left by #N$03 and down by #N($01), taking the paper from
. the background.
  $7181,$03 Draw tile #N$0E in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $7184,$03 Draw tile #N$14 in bright blue ink on black paper (#N$41), then move
. right by #N($01), taking the paper from the background.
  $7187,$03 Draw tile #N$14 in bright blue ink on black paper, mirrored (#N$C1),
. then move right by #N($01), taking the paper from the background.
  $718A,$03 Draw tile #N$0E in yellow ink on black paper, mirrored (#N$86), then
. move left by #N$02 and down by #N($01), taking the paper from the background.
  $718D,$03 Draw tile #N$34 in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $7190,$03 Draw tile #N$34 in blue ink on black paper, mirrored (#N$81), then
. move right by #N($01), taking the paper from the background.
  $7193,$01 Load the stored coordinates and return.
N $7194 #UDGTABLE
. { #LAYOUT$94,$71,$02,$0F,$0C,$06,$0A(layout-7194) }
. UDGTABLE#
  $7194,$03 Process the nested layout at #R$7210, then return to the base
. coordinates.
  $7197,$03 Move the cursor down by #N$01.
  $719A,$03 Process the nested layout at #R$70AE, then return to the base
. coordinates.
  $719D,$03 Move the cursor down by #N$01.
  $71A0,$03 Process the nested layout at #R$70D4, then return to the base
. coordinates.
  $71A3,$03 Jump to the layout at #R$71BE.
N $71A6 #UDGTABLE
. { #LAYOUT$A6,$71,$02,$0F,$0C,$06,$0A(layout-71a6) }
. UDGTABLE#
  $71A6,$03 Process the nested layout at #R$7210, then return to the base
. coordinates.
  $71A9,$03 Move the cursor down by #N$01.
  $71AC,$03 Process the nested layout at #R$70C1, then return to the base
. coordinates.
  $71AF,$03 Move the cursor down by #N$01.
  $71B2,$03 Process the nested layout at #R$70E7, then return to the base
. coordinates.
  $71B5,$03 Jump to the layout at #R$71BE.
N $71B8 #UDGTABLE
. { #LAYOUT$B8,$71,$03,$10,$0C,$04,$0A(layout-71b8) }
. UDGTABLE#
  $71B8,$03 Process the nested layout at #R$7210, then return to the base
. coordinates.
  $71BB,$03 Process the nested layout at #R$7297, then return to the base
. coordinates.
N $71BE #UDGTABLE
. { #LAYOUT$BE,$71,$02,$11,$13,$02,$03(layout-71be) }
. UDGTABLE#
  $71BE,$03 Process the nested layout at #R$7328, then return to the base
. coordinates.
  $71C1,$03 Jump to the layout at #R$7335.
N $71C4 #UDGTABLE
. { #LAYOUT$C4,$71,$02,$10,$0C,$04,$0A(layout-71c4) }
. UDGTABLE#
  $71C4,$03 Process the nested layout at #R$7210, then return to the base
. coordinates.
  $71C7,$03 Process the nested layout at #R$7285, then return to the base
. coordinates.
  $71CA,$03 Process the nested layout at #R$7328, then return to the base
. coordinates.
  $71CD,$03 Jump to the layout at #R$734F.
N $71D0 #UDGTABLE
. { #LAYOUT$D0,$71,$02,$10,$0C,$04,$0A(layout-71d0) }
. UDGTABLE#
  $71D0,$03 Process the nested layout at #R$7210, then return to the base
. coordinates.
  $71D3,$03 Process the nested layout at #R$7285, then return to the base
. coordinates.
  $71D6,$03 Process the nested layout at #R$7328, then return to the base
. coordinates.
  $71D9,$03 Jump to the layout at #R$736F.
N $71DC #UDGTABLE
. { #LAYOUT$DC,$71,$02,$10,$0C,$04,$0A(layout-71dc) }
. UDGTABLE#
N $71DC #HTML(#AUDIO0(flunky-footstep.wav)(#INCLUDE(FlunkyFootstep)))
  $71DC,$02 Queue sound #N$13.
  $71DE,$03 Process the nested layout at #R$7210, then return to the base
. coordinates.
  $71E1,$03 Process the nested layout at #R$7285, then return to the base
. coordinates.
  $71E4,$03 Process the nested layout at #R$7382, then return to the base
. coordinates.
  $71E7,$03 Jump to the layout at #R$7335.
N $71EA #UDGTABLE
. { #LAYOUT$EA,$71,$02,$10,$0C,$04,$0A(layout-71ea) }
. UDGTABLE#
  $71EA,$03 Process the nested layout at #R$7210, then return to the base
. coordinates.
  $71ED,$03 Process the nested layout at #R$7285, then return to the base
. coordinates.
  $71F0,$03 Process the nested layout at #R$7342, then return to the base
. coordinates.
  $71F3,$03 Jump to the layout at #R$7335.
N $71F6 #UDGTABLE
. { #LAYOUT$F6,$71,$02,$10,$0C,$04,$0A(layout-71f6) }
. UDGTABLE#
  $71F6,$03 Process the nested layout at #R$7210, then return to the base
. coordinates.
  $71F9,$03 Process the nested layout at #R$7285, then return to the base
. coordinates.
  $71FC,$03 Process the nested layout at #R$735C, then return to the base
. coordinates.
  $71FF,$03 Jump to the layout at #R$7335.
N $7202 #UDGTABLE
. { #LAYOUT$02,$72,$02,$10,$0C,$04,$0A(layout-7202) }
. UDGTABLE#
N $7202 #HTML(#AUDIO0(flunky-footstep.wav)(#INCLUDE(FlunkyFootstep)))
  $7202,$02 Queue sound #N$13.
  $7204,$03 Process the nested layout at #R$7210, then return to the base
. coordinates.
  $7207,$03 Process the nested layout at #R$7285, then return to the base
. coordinates.
  $720A,$03 Process the nested layout at #R$7328, then return to the base
. coordinates.
  $720D,$03 Jump to the layout at #R$738C.
N $7210 #UDGTABLE
. { #LAYOUT$10,$72,$02,$10,$0C,$04,$07(layout-7210) }
. UDGTABLE#
  $7210,$02 Set the graphic set to #R$E662(#N$02).
  $7212,$03 Draw tile #N$0A in white ink on black paper (#N$07), then move right
. by #N($01), taking the paper from the background.
  $7215,$03 Draw tile #N$0B in bright white ink on black paper (#N$47), then
. move right by #N($01), taking the paper from the background.
  $7218,$03 Draw tile #N$0B in bright white ink on black paper, mirrored
. (#N$C7), then move right by #N($01), taking the paper from the background.
  $721B,$03 Draw tile #N$0A in white ink on black paper, mirrored (#N$87), then
. move left by #N$03 and down by #N($01), taking the paper from the background.
  $721E,$03 Draw tile #N$1B in white ink on black paper (#N$07), then move right
. by #N($03), taking the paper from the background.
  $7221,$03 Draw tile #N$1B in white ink on black paper, mirrored (#N$87), then
. move left by #N$03 and down by #N($01), taking the paper from the background.
  $7224,$03 Draw tile #N$02 in white ink on black paper (#N$07), then move right
. by #N($01), taking the paper from the background.
  $7227,$03 Draw tile #N$04 in black ink on yellow paper (#N$30), then move
. right by #N$01.
  $722A,$03 Draw tile #N$04 in black ink on yellow paper, mirrored (#N$B0), then
. move right by #N$01.
  $722D,$03 Draw tile #N$02 in white ink on black paper, mirrored (#N$87), then
. move left by #N$03 and down by #N($01), taking the paper from the background.
  $7230,$03 Draw tile #N$06 in green ink on black paper (#N$04), then move right
. by #N($01), taking the paper from the background.
  $7233,$03 Draw tile #N$07 in green ink on yellow paper (#N$34), then move
. right by #N$01.
  $7236,$03 Draw tile #N$07 in green ink on yellow paper, mirrored (#N$B4), then
. move right by #N$01.
  $7239,$03 Draw tile #N$06 in green ink on black paper, mirrored (#N$84), then
. move left by #N$02 and down by #N($01), taking the paper from the background.
  $723C,$03 Draw tile #N$09 in bright green ink on white paper (#N$7C), then
. move right by #N$01.
  $723F,$03 Draw tile #N$09 in bright green ink on white paper, mirrored
. (#N$FC), then move left by #N$01 and down by #N$01.
  $7242,$03 Draw tile #N$0C in bright green ink on yellow paper (#N$74), then
. move right by #N$01.
  $7245,$03 Draw tile #N$0C in bright green ink on yellow paper, mirrored
. (#N$F4), then move left by #N$01 and down by #N$01.
  $7248,$03 Draw tile #N$12 in bright cyan ink on yellow paper (#N$75), then
. move right by #N$01.
  $724B,$03 Draw tile #N$12 in bright cyan ink on yellow paper, mirrored
. (#N$F5), then move right by #N$01.
  $724E,$03 Move the cursor left by #N$02 and up by #N$05.
  $7251,$03 Jump to #R$7278 if bit #N$03 of the current character's flags is
. set.
  $7254,$0F,$0F Jump to a time-weighted random layout address (#R$7263, #R$726A,
. #R$7271).
N $7263 #UDGTABLE
. { #LAYOUT$63,$72,$02,$10,$0C,$02,$01(layout-7263) }
. UDGTABLE#
  $7263,$03 Draw tile #N$05 in black ink on yellow paper (#N$30), then move
. right by #N$01.
  $7266,$03 Draw tile #N$05 in black ink on yellow paper, mirrored (#N$B0), then
. move right by #N$01.
  $7269,$01 Load the stored coordinates and return.
N $726A #UDGTABLE
. { #LAYOUT$6A,$72,$02,$10,$0C,$02,$01(layout-726a) }
. UDGTABLE#
  $726A,$03 Draw tile #N$01 in black ink on yellow paper (#N$30), then move
. right by #N$01.
  $726D,$03 Draw tile #N$05 in black ink on yellow paper, mirrored (#N$B0), then
. move right by #N$01.
  $7270,$01 Load the stored coordinates and return.
N $7271 #UDGTABLE
. { #LAYOUT$71,$72,$02,$10,$0C,$02,$01(layout-7271) }
. UDGTABLE#
  $7271,$03 Draw tile #N$05 in black ink on yellow paper (#N$30), then move
. right by #N$01.
  $7274,$03 Draw tile #N$01 in black ink on yellow paper, mirrored (#N$B0), then
. move right by #N$01.
  $7277,$01 Load the stored coordinates and return.
N $7278 #UDGTABLE
. { #LAYOUT$78,$72,$02,$10,$0C,$02,$02(layout-7278) }
. UDGTABLE#
  $7278,$03 Draw tile #N$81 in black ink on yellow paper (#N$30), then move
. right by #N$01.
  $727B,$03 Draw tile #N$81 in black ink on yellow paper, mirrored (#N$B0), then
. move left by #N$01 and down by #N$01.
  $727E,$03 Draw tile #N$82 in black ink on yellow paper (#N$30), then move
. right by #N$01.
  $7281,$03 Draw tile #N$82 in black ink on yellow paper, mirrored (#N$B0), then
. move right by #N$01.
  $7284,$01 Load the stored coordinates and return.
N $7285 #UDGTABLE
. { #LAYOUT$85,$72,$02,$10,$10,$04,$03(layout-7285) }
. UDGTABLE#
  $7285,$03 Jump to #R$72D0 if bit #N$04 of the current character's flags is
. set.
  $7288,$0F,$0F Increment the index and jump to one of #R$72B0, #R$729A,
. #R$72C0, #R$72C0, #R$729A, #R$72B0.
N $7297 #UDGTABLE
. { #LAYOUT$97,$72,$02,$10,$10,$04,$03(layout-7297) }
. UDGTABLE#
  $7297,$03 Jump to #R$72D0 if bit #N$04 of the current character's flags is
. set.
N $729A #UDGTABLE
. { #LAYOUT$9A,$72,$02,$10,$10,$04,$03(layout-729a) }
. UDGTABLE#
  $729A,$03 Move the cursor down by #N$04.
  $729D,$03 Draw tile #N$08 in bright green ink on black paper (#N$44), then
. move right by #N($03), taking the paper from the background.
  $72A0,$03 Draw tile #N$08 in bright green ink on black paper, mirrored
. (#N$C4), then move left by #N$03 and down by #N($01), taking the paper from
. the background.
  $72A3,$03 Draw tile #N$0D in bright green ink on black paper (#N$44), then
. move right by #N($03), taking the paper from the background.
  $72A6,$03 Draw tile #N$0D in bright green ink on black paper, mirrored
. (#N$C4), then move left by #N$03 and down by #N($01), taking the paper from
. the background.
  $72A9,$03 Draw tile #N$0E in yellow ink on black paper (#N$06), then move
. right by #N($03), taking the paper from the background.
  $72AC,$03 Draw tile #N$0E in yellow ink on black paper, mirrored (#N$86), then
. move right by #N($01), taking the paper from the background.
  $72AF,$01 Load the stored coordinates and return.
N $72B0 #UDGTABLE
. { #LAYOUT$B0,$72,$02,$10,$10,$04,$02(layout-72b0) }
. UDGTABLE#
  $72B0,$03 Move the cursor down by #N$04.
  $72B3,$03 Draw tile #N$08 in bright green ink on black paper (#N$44), then
. move right by #N($03), taking the paper from the background.
  $72B6,$03 Draw tile #N$08 in bright green ink on black paper, mirrored
. (#N$C4), then move left by #N$03 and down by #N($01), taking the paper from
. the background.
  $72B9,$03 Draw tile #N$11 in bright green ink on black paper (#N$44), then
. move right by #N($03), taking the paper from the background.
  $72BC,$03 Draw tile #N$0F in green ink on yellow paper, mirrored (#N$B4), then
. move right by #N$01.
  $72BF,$01 Load the stored coordinates and return.
N $72C0 #UDGTABLE
. { #LAYOUT$C0,$72,$02,$10,$10,$04,$02(layout-72c0) }
. UDGTABLE#
  $72C0,$03 Move the cursor down by #N$04.
  $72C3,$03 Draw tile #N$08 in bright green ink on black paper (#N$44), then
. move right by #N($03), taking the paper from the background.
  $72C6,$03 Draw tile #N$08 in bright green ink on black paper, mirrored
. (#N$C4), then move left by #N$03 and down by #N($01), taking the paper from
. the background.
  $72C9,$03 Draw tile #N$0F in green ink on yellow paper (#N$34), then move
. right by #N$03.
  $72CC,$03 Draw tile #N$11 in bright green ink on black paper, mirrored
. (#N$C4), then move right by #N($01), taking the paper from the background.
  $72CF,$01 Load the stored coordinates and return.
N $72D0 #UDGTABLE
. { #LAYOUT$D0,$72,$02,$10,$10,$04,$02(layout-72d0) }
. UDGTABLE#
  $72D0,$09,$09 Jump to one of #R$72D9, #R$72EF, #R$72FF, #R$7312, using the
. index at #R$6D9A.
N $72D9 #UDGTABLE
. { #LAYOUT$D9,$72,$02,$10,$10,$04,$02(layout-72d9) }
. UDGTABLE#
  $72D9,$03 Move the cursor down by #N$04.
  $72DC,$03 Draw tile #N$75 in bright green ink on black paper (#N$44), then
. move right by #N($02), taking the paper from the background.
  $72DF,$03 Draw tile #N$79 in bright green ink on yellow paper, mirrored
. (#N$F4), then move right by #N$01.
  $72E2,$03 Draw tile #N$77 in bright green ink on black paper, mirrored
. (#N$C4), then move left by #N$03 and down by #N($01), taking the paper from
. the background.
  $72E5,$03 Draw tile #N$76 in yellow ink on black paper (#N$06), then move
. right by #N($02), taking the paper from the background.
  $72E8,$03 Draw tile #N$76 in yellow ink on green paper, mirrored (#N$A6), then
. move right by #N$01.
  $72EB,$03 Draw tile #N$78 in green ink on black paper, mirrored (#N$84), then
. move right by #N($01), taking the paper from the background.
  $72EE,$01 Load the stored coordinates and return.
N $72EF #UDGTABLE
. { #LAYOUT$EF,$72,$02,$10,$10,$04,$02(layout-72ef) }
. UDGTABLE#
  $72EF,$03 Move the cursor down by #N$04.
  $72F2,$03 Draw tile #N$75 in bright green ink on black paper (#N$44), then
. move right by #N($03), taking the paper from the background.
  $72F5,$03 Draw tile #N$75 in bright green ink on black paper, mirrored
. (#N$C4), then move left by #N$03 and down by #N($01), taking the paper from
. the background.
  $72F8,$03 Draw tile #N$76 in yellow ink on black paper (#N$06), then move
. right by #N($03), taking the paper from the background.
  $72FB,$03 Draw tile #N$76 in yellow ink on black paper, mirrored (#N$86), then
. move right by #N($01), taking the paper from the background.
  $72FE,$01 Load the stored coordinates and return.
N $72FF #UDGTABLE
. { #LAYOUT$FF,$72,$02,$0F,$10,$05,$02(layout-72ff) }
. UDGTABLE#
  $72FF,$03 Move the cursor left by #N$01 and down by #N$04.
  $7302,$03 Draw tile #N$7B in green ink on black paper (#N$04), then move right
. by #N($01), taking the paper from the background.
  $7305,$03 Draw tile #N$7A in bright green ink on black paper (#N$44), then
. move right by #N($03), taking the paper from the background.
  $7308,$03 Draw tile #N$75 in bright green ink on black paper, mirrored
. (#N$C4), then move left by #N$04 and down by #N($01), taking the paper from
. the background.
  $730B,$03 Draw tile #N$76 in yellow ink on black paper (#N$06), then move
. right by #N($04), taking the paper from the background.
  $730E,$03 Draw tile #N$76 in yellow ink on black paper, mirrored (#N$86), then
. move right by #N($01), taking the paper from the background.
  $7311,$01 Load the stored coordinates and return.
N $7312 #UDGTABLE
. { #LAYOUT$12,$73,$02,$0F,$10,$06,$02(layout-7312) }
. UDGTABLE#
  $7312,$03 Move the cursor left by #N$01 and down by #N$04.
  $7315,$03 Draw tile #N$7B in green ink on black paper (#N$04), then move right
. by #N($01), taking the paper from the background.
  $7318,$03 Draw tile #N$7A in bright green ink on black paper (#N$44), then
. move right by #N($03), taking the paper from the background.
  $731B,$03 Draw tile #N$7A in bright green ink on black paper, mirrored
. (#N$C4), then move right by #N($01), taking the paper from the background.
  $731E,$03 Draw tile #N$7B in green ink on black paper, mirrored (#N$84), then
. move left by #N$05 and down by #N($01), taking the paper from the background.
  $7321,$03 Draw tile #N$76 in yellow ink on black paper (#N$06), then move
. right by #N($05), taking the paper from the background.
  $7324,$03 Draw tile #N$76 in yellow ink on black paper, mirrored (#N$86), then
. move right by #N($01), taking the paper from the background.
  $7327,$01 Load the stored coordinates and return.
N $7328 #UDGTABLE
. { #LAYOUT$28,$73,$02,$11,$13,$01,$03(layout-7328) }
. UDGTABLE#
  $7328,$03 Move the cursor right by #N$01 and down by #N$07.
  $732B,$03 Draw tile #N$13 in bright cyan ink on black paper (#N$45), then move
. down by #N($01), taking the paper from the background.
  $732E,$03 Draw tile #N$14 in bright blue ink on black paper (#N$41), then move
. down by #N($01), taking the paper from the background.
  $7331,$03 Draw tile #N$34 in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $7334,$01 Load the stored coordinates and return.
N $7335 #UDGTABLE
. { #LAYOUT$35,$73,$02,$12,$13,$01,$03(layout-7335) }
. UDGTABLE#
  $7335,$03 Move the cursor right by #N$02 and down by #N$07.
  $7338,$03 Draw tile #N$13 in bright cyan ink on black paper, mirrored (#N$C5),
. then move down by #N($01), taking the paper from the background.
  $733B,$03 Draw tile #N$14 in bright blue ink on black paper, mirrored (#N$C1),
. then move down by #N($01), taking the paper from the background.
  $733E,$03 Draw tile #N$34 in blue ink on black paper, mirrored (#N$81), then
. move right by #N($01), taking the paper from the background.
  $7341,$01 Load the stored coordinates and return.
N $7342 #UDGTABLE
. { #LAYOUT$42,$73,$02,$11,$13,$01,$03(layout-7342) }
. UDGTABLE#
  $7342,$03 Move the cursor right by #N$01 and down by #N$07.
  $7345,$03 Draw tile #N$18 in bright cyan ink on black paper (#N$45), then move
. down by #N($01), taking the paper from the background.
  $7348,$03 Draw tile #N$19 in bright blue ink on black paper (#N$41), then move
. down by #N($01), taking the paper from the background.
  $734B,$03 Draw tile #N$1A in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $734E,$01 Load the stored coordinates and return.
N $734F #UDGTABLE
. { #LAYOUT$4F,$73,$02,$12,$13,$01,$03(layout-734f) }
. UDGTABLE#
  $734F,$03 Move the cursor right by #N$02 and down by #N$07.
  $7352,$03 Draw tile #N$18 in bright cyan ink on black paper, mirrored (#N$C5),
. then move down by #N($01), taking the paper from the background.
  $7355,$03 Draw tile #N$19 in bright blue ink on black paper, mirrored (#N$C1),
. then move down by #N($01), taking the paper from the background.
  $7358,$03 Draw tile #N$1A in blue ink on black paper, mirrored (#N$81), then
. move right by #N($01), taking the paper from the background.
  $735B,$01 Load the stored coordinates and return.
N $735C #UDGTABLE
. { #LAYOUT$5C,$73,$02,$10,$13,$02,$03(layout-735c) }
. UDGTABLE#
  $735C,$03 Move the cursor right by #N$01 and down by #N$07.
  $735F,$03 Draw tile #N$18 in bright cyan ink on black paper (#N$45), then move
. left by #N$01 and down by #N($01), taking the paper from the background.
  $7362,$03 Draw tile #N$1C in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $7365,$03 Draw tile #N$1D in bright blue ink on black paper (#N$41), then move
. left by #N$01 and down by #N($01), taking the paper from the background.
  $7368,$03 Draw tile #N$1E in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $736B,$03 Draw tile #N$1F in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $736E,$01 Load the stored coordinates and return.
N $736F #UDGTABLE
. { #LAYOUT$6F,$73,$02,$12,$13,$02,$03(layout-736f) }
. UDGTABLE#
  $736F,$03 Move the cursor right by #N$02 and down by #N$07.
  $7372,$03 Draw tile #N$18 in bright cyan ink on black paper, mirrored (#N$C5),
. then move down by #N($01), taking the paper from the background.
  $7375,$03 Draw tile #N$1D in bright blue ink on black paper, mirrored (#N$C1),
. then move right by #N($01), taking the paper from the background.
  $7378,$03 Draw tile #N$1C in blue ink on black paper, mirrored (#N$81), then
. move left by #N$01 and down by #N($01), taking the paper from the background.
  $737B,$03 Draw tile #N$1F in blue ink on black paper, mirrored (#N$81), then
. move right by #N($01), taking the paper from the background.
  $737E,$03 Draw tile #N$1E in blue ink on black paper, mirrored (#N$81), then
. move right by #N($01), taking the paper from the background.
  $7381,$01 Load the stored coordinates and return.
N $7382 #UDGTABLE
. { #LAYOUT$82,$73,$02,$11,$13,$01,$02(layout-7382) }
. UDGTABLE#
  $7382,$03 Move the cursor right by #N$01 and down by #N$07.
  $7385,$03 Draw tile #N$13 in bright cyan ink on black paper (#N$45), then move
. down by #N($01), taking the paper from the background.
  $7388,$03 Draw tile #N$20 in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $738B,$01 Load the stored coordinates and return.
N $738C #UDGTABLE
. { #LAYOUT$8C,$73,$02,$12,$13,$01,$02(layout-738c) }
. UDGTABLE#
  $738C,$03 Move the cursor right by #N$02 and down by #N$07.
  $738F,$03 Draw tile #N$13 in bright cyan ink on black paper, mirrored (#N$C5),
. then move down by #N($01), taking the paper from the background.
  $7392,$03 Draw tile #N$20 in blue ink on black paper, mirrored (#N$81), then
. move right by #N($01), taking the paper from the background.
  $7395,$01 Load the stored coordinates and return.
N $7396 #UDGTABLE
. { #LAYOUT$96,$73,$02,$0F,$0C,$05,$0A(layout-7396) }
. UDGTABLE#
  $7396,$0F,$0F Increment the index and jump to one of #R$73C4, #R$73E3,
. #R$7410, #R$7429, #R$7448, #R$7475.
N $73A5 #UDGTABLE
. { #LAYOUT$A5,$73,$02,$10,$0C,$03,$0A(layout-73a5) }
. UDGTABLE#
  $73A5,$03 Process the nested layout at #R$748E, then return to the base
. coordinates.
  $73A8,$03 Move the cursor down by #N$04.
  $73AB,$03 Draw tile #N$2E in green ink on black paper, mirrored (#N$84), then
. move right by #N($01), taking the paper from the background.
  $73AE,$03 Draw tile #N$2D in bright green ink on yellow paper, mirrored
. (#N$F4), then move left by #N$01 and down by #N$01.
  $73B1,$03 Draw tile #N$30 in bright green ink on black paper, mirrored
. (#N$C4), then move right by #N($01), taking the paper from the background.
  $73B4,$03 Draw tile #N$2F in bright green ink on black paper, mirrored
. (#N$C4), then move down by #N($01), taking the paper from the background.
  $73B7,$03 Draw tile #N$31 in cyan ink on yellow paper, mirrored (#N$B5), then
. move down by #N$01.
  $73BA,$03 Draw tile #N$32 in bright cyan ink on black paper, mirrored (#N$C5),
. then move down by #N($01), taking the paper from the background.
  $73BD,$03 Draw tile #N$33 in blue ink on black paper, mirrored (#N$81), then
. move down by #N($01), taking the paper from the background.
  $73C0,$03 Draw tile #N$34 in blue ink on black paper, mirrored (#N$81), then
. move right by #N($01), taking the paper from the background.
  $73C3,$01 Load the stored coordinates and return.
N $73C4 #UDGTABLE
. { #LAYOUT$C4,$73,$02,$0F,$0C,$04,$0A(layout-73c4) }
. UDGTABLE#
  $73C4,$03 Process the nested layout at #R$748E, then return to the base
. coordinates.
  $73C7,$03 Process the nested layout at #R$74B5, then return to the base
. coordinates.
  $73CA,$03 Move the cursor right by #N$01 and down by #N$06.
  $73CD,$03 Draw tile #N$37 in bright cyan ink on black paper, mirrored (#N$C5),
. then move right by #N($01), keeping black paper.
  $73D0,$03 Draw tile #N$36 in cyan ink on black paper, mirrored (#N$85), then
. move left by #N$01 and down by #N($01), taking the paper from the background.
  $73D3,$03 Draw tile #N$3A in bright cyan ink on black paper, mirrored (#N$C5),
. then move right by #N($01), taking the paper from the background.
  $73D6,$03 Draw tile #N$39 in bright cyan ink on black paper, mirrored (#N$C5),
. then move left by #N$01 and down by #N($01), taking the paper from the
. background.
  $73D9,$03 Draw tile #N$3C in blue ink on black paper, mirrored (#N$81), then
. move right by #N($01), taking the paper from the background.
  $73DC,$03 Draw tile #N$3B in blue ink on black paper, mirrored (#N$81), then
. move down by #N($01), taking the paper from the background.
  $73DF,$03 Draw tile #N$34 in blue ink on black paper, mirrored (#N$81), then
. move right by #N($01), taking the paper from the background.
  $73E2,$01 Load the stored coordinates and return.
N $73E3 #UDGTABLE
. { #LAYOUT$E3,$73,$02,$0F,$0C,$05,$0A(layout-73e3) }
. UDGTABLE#
N $73E3 #HTML(#AUDIO0(flunky-footstep.wav)(#INCLUDE(FlunkyFootstep)))
  $73E3,$02 Queue sound #N$13.
  $73E5,$03 Process the nested layout at #R$748E, then return to the base
. coordinates.
  $73E8,$03 Process the nested layout at #R$74B5, then return to the base
. coordinates.
  $73EB,$03 Move the cursor down by #N$06.
  $73EE,$03 Draw tile #N$44 in cyan ink on black paper, mirrored (#N$85), then
. move right by #N($01), taking the paper from the background.
  $73F1,$03 Draw tile #N$37 in bright cyan ink on black paper, mirrored (#N$C5),
. then move right by #N($01), keeping black paper.
  $73F4,$03 Draw tile #N$36 in cyan ink on black paper, mirrored (#N$85), then
. move left by #N$02 and down by #N($01), taking the paper from the background.
  $73F7,$03 Draw tile #N$46 in bright cyan ink on black paper, mirrored (#N$C5),
. then move right by #N($01), taking the paper from the background.
  $73FA,$03 Draw tile #N$45 in bright cyan ink on black paper, mirrored (#N$C5),
. then move right by #N($01), taking the paper from the background.
  $73FD,$03 Draw tile #N$39 in bright cyan ink on black paper, mirrored (#N$C5),
. then move left by #N$02 and down by #N($01), taking the paper from the
. background.
  $7400,$03 Draw tile #N$49 in blue ink on black paper, mirrored (#N$81), then
. move right by #N($02), taking the paper from the background.
  $7403,$03 Draw tile #N$48 in blue ink on black paper, mirrored (#N$81), then
. move right by #N($01), taking the paper from the background.
  $7406,$03 Draw tile #N$47 in blue ink on black paper, mirrored (#N$81), then
. move left by #N$03 and down by #N($01), taking the paper from the background.
  $7409,$03 Draw tile #N$34 in blue ink on black paper, mirrored (#N$81), then
. move right by #N($03), taking the paper from the background.
  $740C,$03 Draw tile #N$4A in blue ink on black paper, mirrored (#N$81), then
. move right by #N($01), taking the paper from the background.
  $740F,$01 Load the stored coordinates and return.
N $7410 #UDGTABLE
. { #LAYOUT$10,$74,$02,$0F,$0C,$04,$0A(layout-7410) }
. UDGTABLE#
  $7410,$03 Process the nested layout at #R$748E, then return to the base
. coordinates.
  $7413,$03 Process the nested layout at #R$74B5, then return to the base
. coordinates.
  $7416,$03 Move the cursor right by #N$01 and down by #N$06.
  $7419,$03 Draw tile #N$4B in bright cyan ink on black paper, mirrored (#N$C5),
. then move down by #N($01), taking the paper from the background.
  $741C,$03 Draw tile #N$4C in bright cyan ink on black paper, mirrored (#N$C5),
. then move down by #N($01), taking the paper from the background.
  $741F,$03 Draw tile #N$4E in blue ink on black paper, mirrored (#N$81), then
. move right by #N($01), taking the paper from the background.
  $7422,$03 Draw tile #N$4D in blue ink on black paper, mirrored (#N$81), then
. move left by #N$01 and down by #N($01), taking the paper from the background.
  $7425,$03 Draw tile #N$34 in blue ink on black paper, mirrored (#N$81), then
. move right by #N($01), taking the paper from the background.
  $7428,$01 Load the stored coordinates and return.
N $7429 #UDGTABLE
. { #LAYOUT$29,$74,$02,$0F,$0C,$04,$0A(layout-7429) }
. UDGTABLE#
  $7429,$03 Process the nested layout at #R$748E, then return to the base
. coordinates.
  $742C,$03 Process the nested layout at #R$74B5, then return to the base
. coordinates.
  $742F,$03 Move the cursor right by #N$01 and down by #N$06.
  $7432,$03 Draw tile #N$55 in bright cyan ink on black paper, mirrored (#N$C5),
. then move right by #N($01), keeping black paper.
  $7435,$03 Draw tile #N$54 in cyan ink on black paper, mirrored (#N$85), then
. move left by #N$01 and down by #N($01), taking the paper from the background.
  $7438,$03 Draw tile #N$57 in bright cyan ink on black paper, mirrored (#N$C5),
. then move right by #N($01), taking the paper from the background.
  $743B,$03 Draw tile #N$39 in bright cyan ink on black paper, mirrored (#N$C5),
. then move left by #N$01 and down by #N($01), taking the paper from the
. background.
  $743E,$03 Draw tile #N$3C in blue ink on black paper, mirrored (#N$81), then
. move right by #N($01), taking the paper from the background.
  $7441,$03 Draw tile #N$3B in blue ink on black paper, mirrored (#N$81), then
. move down by #N($01), taking the paper from the background.
  $7444,$03 Draw tile #N$34 in blue ink on black paper, mirrored (#N$81), then
. move right by #N($01), taking the paper from the background.
  $7447,$01 Load the stored coordinates and return.
N $7448 #UDGTABLE
. { #LAYOUT$48,$74,$02,$0F,$0C,$05,$0A(layout-7448) }
. UDGTABLE#
N $7448 #HTML(#AUDIO0(flunky-footstep.wav)(#INCLUDE(FlunkyFootstep)))
  $7448,$02 Queue sound #N$13.
  $744A,$03 Process the nested layout at #R$748E, then return to the base
. coordinates.
  $744D,$03 Process the nested layout at #R$74B5, then return to the base
. coordinates.
  $7450,$03 Move the cursor down by #N$06.
  $7453,$03 Draw tile #N$44 in cyan ink on black paper, mirrored (#N$85), then
. move right by #N($01), taking the paper from the background.
  $7456,$03 Draw tile #N$5E in bright cyan ink on black paper, mirrored (#N$C5),
. then move right by #N($01), keeping black paper.
  $7459,$03 Draw tile #N$5D in cyan ink on black paper, mirrored (#N$85), then
. move left by #N$02 and down by #N($01), taking the paper from the background.
  $745C,$03 Draw tile #N$46 in bright cyan ink on black paper, mirrored (#N$C5),
. then move right by #N($01), taking the paper from the background.
  $745F,$03 Draw tile #N$5F in bright cyan ink on black paper, mirrored (#N$C5),
. then move right by #N($01), taking the paper from the background.
  $7462,$03 Draw tile #N$39 in bright cyan ink on black paper, mirrored (#N$C5),
. then move left by #N$02 and down by #N($01), taking the paper from the
. background.
  $7465,$03 Draw tile #N$49 in blue ink on black paper, mirrored (#N$81), then
. move right by #N($02), taking the paper from the background.
  $7468,$03 Draw tile #N$48 in blue ink on black paper, mirrored (#N$81), then
. move right by #N($01), taking the paper from the background.
  $746B,$03 Draw tile #N$47 in blue ink on black paper, mirrored (#N$81), then
. move left by #N$03 and down by #N($01), taking the paper from the background.
  $746E,$03 Draw tile #N$34 in blue ink on black paper, mirrored (#N$81), then
. move right by #N($03), taking the paper from the background.
  $7471,$03 Draw tile #N$4A in blue ink on black paper, mirrored (#N$81), then
. move right by #N($01), taking the paper from the background.
  $7474,$01 Load the stored coordinates and return.
N $7475 #UDGTABLE
. { #LAYOUT$75,$74,$02,$0F,$0C,$04,$0A(layout-7475) }
. UDGTABLE#
  $7475,$03 Process the nested layout at #R$748E, then return to the base
. coordinates.
  $7478,$03 Process the nested layout at #R$74B5, then return to the base
. coordinates.
  $747B,$03 Move the cursor right by #N$01 and down by #N$06.
  $747E,$03 Draw tile #N$4B in bright cyan ink on black paper, mirrored (#N$C5),
. then move down by #N($01), taking the paper from the background.
  $7481,$03 Draw tile #N$32 in bright cyan ink on black paper, mirrored (#N$C5),
. then move down by #N($01), taking the paper from the background.
  $7484,$03 Draw tile #N$33 in blue ink on black paper, mirrored (#N$81), then
. move right by #N($01), taking the paper from the background.
  $7487,$03 Draw tile #N$4D in blue ink on black paper, mirrored (#N$81), then
. move left by #N$01 and down by #N($01), taking the paper from the background.
  $748A,$03 Draw tile #N$34 in blue ink on black paper, mirrored (#N$81), then
. move right by #N($01), taking the paper from the background.
  $748D,$01 Load the stored coordinates and return.
N $748E #UDGTABLE
. { #LAYOUT$8E,$74,$02,$10,$0C,$03,$04(layout-748e) }
. UDGTABLE#
  $748E,$02 Set the graphic set to #R$E662(#N$02).
  $7490,$03 Draw tile #N$23 in white ink on black paper, mirrored (#N$87), then
. move right by #N($01), taking the paper from the background.
  $7493,$03 Draw tile #N$22 in bright white ink on black paper, mirrored
. (#N$C7), then move right by #N($01), taking the paper from the background.
  $7496,$03 Draw tile #N$21 in bright white ink on black paper, mirrored
. (#N$C7), then move left by #N$02 and down by #N($01), taking the paper from
. the background.
  $7499,$03 Draw tile #N$26 in bright yellow ink on black paper, mirrored
. (#N$C6), then move right by #N($01), taking the paper from the background.
  $749C,$03 Draw tile #N$25 in bright white ink on yellow paper, mirrored
. (#N$F7), then move right by #N$01.
  $749F,$03 Draw tile #N$24 in bright white ink on black paper, mirrored
. (#N$C7), then move left by #N$02 and down by #N($01), taking the paper from
. the background.
  $74A2,$03 Draw tile #N$29 in bright yellow ink on black paper, mirrored
. (#N$C6), then move right by #N($01), taking the paper from the background.
  $74A5,$03 Draw tile #N$28 in bright white ink on yellow paper, mirrored
. (#N$F7), then move right by #N$01.
  $74A8,$03 Draw tile #N$27 in bright white ink on black paper, mirrored
. (#N$C7), then move left by #N$02 and down by #N($01), taking the paper from
. the background.
  $74AB,$03 Draw tile #N$2C in yellow ink on black paper, mirrored (#N$86), then
. move right by #N($01), taking the paper from the background.
  $74AE,$03 Draw tile #N$2B in bright green ink on yellow paper, mirrored
. (#N$F4), then move right by #N$01.
  $74B1,$03 Draw tile #N$2A in green ink on black paper, mirrored (#N$84), then
. move right by #N($01), taking the paper from the background.
  $74B4,$01 Load the stored coordinates and return.
N $74B5 #UDGTABLE
. { #LAYOUT$B5,$74,$02,$0F,$10,$04,$02(layout-74b5) }
. UDGTABLE#
  $74B5,$03 Jump to #R$74C7 if bit #N$04 of the current character's flags is
. set.
  $74B8,$0F,$0F Increment the index and jump to one of #R$74DA, #R$74F3,
. #R$74DA, #R$750C, #R$7525, #R$750C.
N $74C7 #UDGTABLE
. { #LAYOUT$C7,$74,$02,$0F,$10,$03,$02(layout-74c7) }
. UDGTABLE#
  $74C7,$03 Move the cursor down by #N$04.
  $74CA,$03 Draw tile #N$3F in bright green ink on black paper, mirrored
. (#N$C4), then move right by #N($01), taking the paper from the background.
  $74CD,$03 Draw tile #N$3E in bright green ink on yellow paper, mirrored
. (#N$F4), then move left by #N$02 and down by #N$01.
  $74D0,$03 Draw tile #N$43 in yellow ink on black paper, mirrored (#N$86), then
. move right by #N($01), taking the paper from the background.
  $74D3,$03 Draw tile #N$42 in bright green ink on black paper, mirrored
. (#N$C4), then move right by #N($01), taking the paper from the background.
  $74D6,$03 Draw tile #N$41 in bright green ink on yellow paper, mirrored
. (#N$F4), then move right by #N$01.
  $74D9,$01 Load the stored coordinates and return.
N $74DA #UDGTABLE
. { #LAYOUT$DA,$74,$02,$10,$10,$03,$03(layout-74da) }
. UDGTABLE#
  $74DA,$03 Move the cursor down by #N$04.
  $74DD,$03 Draw tile #N$2E in green ink on black paper, mirrored (#N$84), then
. move right by #N($01), taking the paper from the background.
  $74E0,$03 Draw tile #N$16 in bright green ink on yellow paper, mirrored
. (#N$F4), then move right by #N$01.
  $74E3,$03 Draw tile #N$10 in green ink on black paper, mirrored (#N$84), then
. move left by #N$02 and down by #N($01), taking the paper from the background.
  $74E6,$03 Draw tile #N$35 in bright green ink on black paper, mirrored
. (#N$C4), then move right by #N($01), taking the paper from the background.
  $74E9,$03 Draw tile #N$17 in bright green ink on yellow paper, mirrored
. (#N$F4), then move right by #N$01.
  $74EC,$03 Draw tile #N$03 in green ink on black paper, mirrored (#N$84), then
. move left by #N$02 and down by #N($01), taking the paper from the background.
  $74EF,$03 Draw tile #N$38 in yellow ink on black paper, mirrored (#N$86), then
. move right by #N($01), taking the paper from the background.
  $74F2,$01 Load the stored coordinates and return.
N $74F3 #UDGTABLE
. { #LAYOUT$F3,$74,$02,$0F,$10,$04,$02(layout-74f3) }
. UDGTABLE#
  $74F3,$03 Move the cursor down by #N$04.
  $74F6,$03 Draw tile #N$3F in bright green ink on black paper, mirrored
. (#N$C4), then move right by #N($01), taking the paper from the background.
  $74F9,$03 Draw tile #N$3E in bright green ink on yellow paper, mirrored
. (#N$F4), then move right by #N$01.
  $74FC,$03 Draw tile #N$3D in green ink on black paper, mirrored (#N$84), then
. move left by #N$03 and down by #N($01), taking the paper from the background.
  $74FF,$03 Draw tile #N$43 in yellow ink on black paper, mirrored (#N$86), then
. move right by #N($01), taking the paper from the background.
  $7502,$03 Draw tile #N$42 in bright green ink on black paper, mirrored
. (#N$C4), then move right by #N($01), taking the paper from the background.
  $7505,$03 Draw tile #N$41 in bright green ink on yellow paper, mirrored
. (#N$F4), then move right by #N$01.
  $7508,$03 Draw tile #N$40 in green ink on black paper, mirrored (#N$84), then
. move right by #N($01), taking the paper from the background.
  $750B,$01 Load the stored coordinates and return.
N $750C #UDGTABLE
. { #LAYOUT$0C,$75,$02,$10,$10,$03,$03(layout-750c) }
. UDGTABLE#
  $750C,$03 Move the cursor down by #N$04.
  $750F,$03 Draw tile #N$2E in green ink on black paper, mirrored (#N$84), then
. move right by #N($01), taking the paper from the background.
  $7512,$03 Draw tile #N$50 in bright green ink on yellow paper, mirrored
. (#N$F4), then move right by #N$01.
  $7515,$03 Draw tile #N$4F in green ink on black paper, mirrored (#N$84), then
. move left by #N$02 and down by #N($01), taking the paper from the background.
  $7518,$03 Draw tile #N$53 in bright green ink on black paper, mirrored
. (#N$C4), then move right by #N($01), taking the paper from the background.
  $751B,$03 Draw tile #N$52 in bright green ink on yellow paper, mirrored
. (#N$F4), then move right by #N$01.
  $751E,$03 Draw tile #N$51 in green ink on black paper, mirrored (#N$84), then
. move left by #N$02 and down by #N($01), taking the paper from the background.
  $7521,$03 Draw tile #N$56 in yellow ink on black paper, mirrored (#N$86), then
. move right by #N($01), taking the paper from the background.
  $7524,$01 Load the stored coordinates and return.
N $7525 #UDGTABLE
. { #LAYOUT$25,$75,$02,$0F,$10,$04,$02(layout-7525) }
. UDGTABLE#
  $7525,$03 Move the cursor down by #N$04.
  $7528,$03 Draw tile #N$2E in green ink on black paper, mirrored (#N$84), then
. move right by #N($01), taking the paper from the background.
  $752B,$03 Draw tile #N$59 in bright green ink on yellow paper, mirrored
. (#N$F4), then move right by #N$01.
  $752E,$03 Draw tile #N$58 in bright green ink on black paper, mirrored
. (#N$C4), then move left by #N$03 and down by #N($01), taking the paper from
. the background.
  $7531,$03 Draw tile #N$43 in yellow ink on black paper, mirrored (#N$86), then
. move right by #N($01), taking the paper from the background.
  $7534,$03 Draw tile #N$5C in bright green ink on black paper, mirrored
. (#N$C4), then move right by #N($01), taking the paper from the background.
  $7537,$03 Draw tile #N$5B in bright green ink on yellow paper, mirrored
. (#N$F4), then move right by #N$01.
  $753A,$03 Draw tile #N$5A in bright green ink on black paper, mirrored
. (#N$C4), then move right by #N($01), taking the paper from the background.
  $753D,$01 Load the stored coordinates and return.
N $753E #UDGTABLE
. { #LAYOUT$3E,$75,$02,$10,$0C,$04,$0A(layout-753e) }
. UDGTABLE#
  $753E,$03 Process the nested layout at #R$76C8, then return to the base
. coordinates.
  $7541,$03 Process the nested layout at #R$7651, then return to the base
. coordinates.
  $7544,$03 Jump to the layout at #R$762C.
N $7547 #UDGTABLE
. { #LAYOUT$47,$75,$02,$0F,$0C,$05,$0A(layout-7547) }
. UDGTABLE#
  $7547,$0F,$0F Increment the index and jump to one of #R$7575, #R$7594,
. #R$75C1, #R$75DA, #R$75F9, #R$7626.
N $7556 #UDGTABLE
. { #LAYOUT$56,$75,$02,$10,$0C,$03,$0A(layout-7556) }
. UDGTABLE#
  $7556,$03 Process the nested layout at #R$76C8, then return to the base
. coordinates.
  $7559,$03 Move the cursor right by #N$01 and down by #N$04.
  $755C,$03 Draw tile #N$2D in bright green ink on black paper (#N$44), then
. move right by #N($01), keeping black paper.
  $755F,$03 Draw tile #N$2E in green ink on black paper (#N$04), then move left
. by #N$01 and down by #N($01), taking the paper from the background.
  $7562,$03 Draw tile #N$2F in bright green ink on black paper (#N$44), then
. move right by #N($01), keeping black paper.
  $7565,$03 Draw tile #N$30 in bright green ink on black paper (#N$44), then
. move left by #N$01 and down by #N($01), taking the paper from the background.
  $7568,$03 Draw tile #N$31 in cyan ink on yellow paper (#N$35), then move down
. by #N$01.
  $756B,$03 Draw tile #N$32 in bright cyan ink on black paper (#N$45), then move
. down by #N($01), taking the paper from the background.
  $756E,$03 Draw tile #N$33 in bright blue ink on black paper (#N$41), then move
. down by #N($01), taking the paper from the background.
  $7571,$03 Draw tile #N$34 in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $7574,$01 Load the stored coordinates and return.
N $7575 #UDGTABLE
. { #LAYOUT$75,$75,$02,$10,$0C,$04,$0A(layout-7575) }
. UDGTABLE#
  $7575,$03 Process the nested layout at #R$76C8, then return to the base
. coordinates.
  $7578,$03 Process the nested layout at #R$763F, then return to the base
. coordinates.
  $757B,$03 Move the cursor down by #N$06.
  $757E,$03 Draw tile #N$36 in cyan ink on black paper (#N$05), then move right
. by #N($01), taking the paper from the background.
  $7581,$03 Draw tile #N$37 in bright cyan ink on black paper (#N$45), then move
. left by #N$01 and down by #N($01), taking the paper from the background.
  $7584,$03 Draw tile #N$39 in bright cyan ink on black paper (#N$45), then move
. right by #N($01), taking the paper from the background.
  $7587,$03 Draw tile #N$3A in bright cyan ink on black paper (#N$45), then move
. left by #N$01 and down by #N($01), taking the paper from the background.
  $758A,$03 Draw tile #N$3B in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $758D,$03 Draw tile #N$3C in blue ink on black paper (#N$01), then move left
. by #N$01 and down by #N($01), taking the paper from the background.
  $7590,$03 Draw tile #N$34 in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $7593,$01 Load the stored coordinates and return.
N $7594 #UDGTABLE
. { #LAYOUT$94,$75,$02,$0F,$0C,$05,$0A(layout-7594) }
. UDGTABLE#
N $7594 #HTML(#AUDIO0(flunky-footstep.wav)(#INCLUDE(FlunkyFootstep)))
  $7594,$02 Queue sound #N$13.
  $7596,$03 Process the nested layout at #R$76C8, then return to the base
. coordinates.
  $7599,$03 Process the nested layout at #R$763F, then return to the base
. coordinates.
  $759C,$03 Move the cursor down by #N$06.
  $759F,$03 Draw tile #N$36 in cyan ink on black paper (#N$05), then move right
. by #N($01), taking the paper from the background.
  $75A2,$03 Draw tile #N$37 in bright cyan ink on black paper (#N$45), then move
. right by #N($01), taking the paper from the background.
  $75A5,$03 Draw tile #N$44 in cyan ink on black paper (#N$05), then move left
. by #N$02 and down by #N($01), taking the paper from the background.
  $75A8,$03 Draw tile #N$39 in bright cyan ink on black paper (#N$45), then move
. right by #N($01), taking the paper from the background.
  $75AB,$03 Draw tile #N$45 in bright cyan ink on black paper (#N$45), then move
. right by #N($01), taking the paper from the background.
  $75AE,$03 Draw tile #N$46 in bright cyan ink on black paper (#N$45), then move
. left by #N$03 and down by #N($01), taking the paper from the background.
  $75B1,$03 Draw tile #N$47 in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $75B4,$03 Draw tile #N$48 in blue ink on black paper (#N$01), then move right
. by #N($02), taking the paper from the background.
  $75B7,$03 Draw tile #N$49 in blue ink on black paper (#N$01), then move left
. by #N$03 and down by #N($01), taking the paper from the background.
  $75BA,$03 Draw tile #N$4A in blue ink on black paper (#N$01), then move right
. by #N($03), taking the paper from the background.
  $75BD,$03 Draw tile #N$34 in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $75C0,$01 Load the stored coordinates and return.
N $75C1 #UDGTABLE
. { #LAYOUT$C1,$75,$02,$10,$0C,$04,$0A(layout-75c1) }
. UDGTABLE#
  $75C1,$03 Process the nested layout at #R$76C8, then return to the base
. coordinates.
  $75C4,$03 Process the nested layout at #R$763F, then return to the base
. coordinates.
  $75C7,$03 Move the cursor right by #N$01 and down by #N$06.
  $75CA,$03 Draw tile #N$4B in bright cyan ink on black paper (#N$45), then move
. down by #N($01), taking the paper from the background.
  $75CD,$03 Draw tile #N$4C in bright cyan ink on black paper (#N$45), then move
. left by #N$01 and down by #N($01), taking the paper from the background.
  $75D0,$03 Draw tile #N$4D in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $75D3,$03 Draw tile #N$4E in blue ink on black paper (#N$01), then move down
. by #N($01), taking the paper from the background.
  $75D6,$03 Draw tile #N$34 in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $75D9,$01 Load the stored coordinates and return.
N $75DA #UDGTABLE
. { #LAYOUT$DA,$75,$02,$10,$0C,$04,$0A(layout-75da) }
. UDGTABLE#
  $75DA,$03 Process the nested layout at #R$76C8, then return to the base
. coordinates.
  $75DD,$03 Process the nested layout at #R$763F, then return to the base
. coordinates.
  $75E0,$03 Move the cursor down by #N$06.
  $75E3,$03 Draw tile #N$54 in cyan ink on black paper (#N$05), then move right
. by #N($01), taking the paper from the background.
  $75E6,$03 Draw tile #N$55 in bright cyan ink on black paper (#N$45), then move
. left by #N$01 and down by #N($01), taking the paper from the background.
  $75E9,$03 Draw tile #N$39 in bright cyan ink on black paper (#N$45), then move
. right by #N($01), taking the paper from the background.
  $75EC,$03 Draw tile #N$57 in bright cyan ink on black paper (#N$45), then move
. left by #N$01 and down by #N($01), taking the paper from the background.
  $75EF,$03 Draw tile #N$3B in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $75F2,$03 Draw tile #N$3C in blue ink on black paper (#N$01), then move left
. by #N$01 and down by #N($01), taking the paper from the background.
  $75F5,$03 Draw tile #N$34 in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $75F8,$01 Load the stored coordinates and return.
N $75F9 #UDGTABLE
. { #LAYOUT$F9,$75,$02,$0F,$0C,$05,$0A(layout-75f9) }
. UDGTABLE#
N $75F9 #HTML(#AUDIO0(flunky-footstep.wav)(#INCLUDE(FlunkyFootstep)))
  $75F9,$02 Queue sound #N$13.
  $75FB,$03 Process the nested layout at #R$76C8, then return to the base
. coordinates.
  $75FE,$03 Process the nested layout at #R$763F, then return to the base
. coordinates.
  $7601,$03 Move the cursor down by #N$06.
  $7604,$03 Draw tile #N$5D in cyan ink on black paper (#N$05), then move right
. by #N($01), taking the paper from the background.
  $7607,$03 Draw tile #N$5E in bright cyan ink on black paper (#N$45), then move
. right by #N($01), taking the paper from the background.
  $760A,$03 Draw tile #N$44 in cyan ink on black paper (#N$05), then move left
. by #N$02 and down by #N($01), taking the paper from the background.
  $760D,$03 Draw tile #N$39 in bright cyan ink on black paper (#N$45), then move
. right by #N($01), taking the paper from the background.
  $7610,$03 Draw tile #N$5F in bright cyan ink on black paper (#N$45), then move
. right by #N($01), taking the paper from the background.
  $7613,$03 Draw tile #N$46 in bright cyan ink on black paper (#N$45), then move
. left by #N$03 and down by #N($01), taking the paper from the background.
  $7616,$03 Draw tile #N$47 in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $7619,$03 Draw tile #N$48 in blue ink on black paper (#N$01), then move right
. by #N($02), taking the paper from the background.
  $761C,$03 Draw tile #N$49 in blue ink on black paper (#N$01), then move left
. by #N$03 and down by #N($01), taking the paper from the background.
  $761F,$03 Draw tile #N$4A in blue ink on black paper (#N$01), then move right
. by #N($03), taking the paper from the background.
  $7622,$03 Draw tile #N$34 in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $7625,$01 Load the stored coordinates and return.
N $7626 #UDGTABLE
. { #LAYOUT$26,$76,$02,$10,$0C,$04,$0A(layout-7626) }
. UDGTABLE#
  $7626,$03 Process the nested layout at #R$76C8, then return to the base
. coordinates.
  $7629,$03 Process the nested layout at #R$763F, then return to the base
. coordinates.
N $762C #UDGTABLE
. { #LAYOUT$2C,$76,$02,$10,$12,$02,$04(layout-762c) }
. UDGTABLE#
  $762C,$03 Move the cursor right by #N$01 and down by #N$06.
  $762F,$03 Draw tile #N$4B in bright cyan ink on black paper (#N$45), then move
. down by #N($01), taking the paper from the background.
  $7632,$03 Draw tile #N$32 in bright cyan ink on black paper (#N$45), then move
. left by #N$01 and down by #N($01), taking the paper from the background.
  $7635,$03 Draw tile #N$4D in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $7638,$03 Draw tile #N$33 in blue ink on black paper (#N$01), then move down
. by #N($01), taking the paper from the background.
  $763B,$03 Draw tile #N$34 in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $763E,$01 Load the stored coordinates and return.
N $763F #UDGTABLE
. { #LAYOUT$3F,$76,$02,$10,$10,$04,$02(layout-763f) }
. UDGTABLE#
  $763F,$03 Jump to #R$7651 if bit #N$04 of the current character's flags is
. set.
  $7642,$0F,$0F Increment the index and jump to one of #R$7664, #R$767D,
. #R$7664, #R$7696, #R$76AF, #R$7696.
N $7651 #UDGTABLE
. { #LAYOUT$51,$76,$02,$11,$10,$03,$02(layout-7651) }
. UDGTABLE#
  $7651,$03 Move the cursor right by #N$01 and down by #N$04.
  $7654,$03 Draw tile #N$3E in bright green ink on yellow paper (#N$74), then
. move right by #N$01.
  $7657,$03 Draw tile #N$3F in bright green ink on black paper (#N$44), then
. move left by #N$01 and down by #N($01), taking the paper from the background.
  $765A,$03 Draw tile #N$41 in bright green ink on yellow paper (#N$74), then
. move right by #N$01.
  $765D,$03 Draw tile #N$42 in bright green ink on black paper (#N$44), then
. move right by #N($01), taking the paper from the background.
  $7660,$03 Draw tile #N$43 in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $7663,$01 Load the stored coordinates and return.
N $7664 #UDGTABLE
. { #LAYOUT$64,$76,$02,$10,$10,$03,$03(layout-7664) }
. UDGTABLE#
  $7664,$03 Move the cursor down by #N$04.
  $7667,$03 Draw tile #N$10 in green ink on black paper (#N$04), then move right
. by #N($01), taking the paper from the background.
  $766A,$03 Draw tile #N$16 in bright green ink on yellow paper (#N$74), then
. move right by #N$01.
  $766D,$03 Draw tile #N$2E in green ink on black paper (#N$04), then move left
. by #N$02 and down by #N($01), taking the paper from the background.
  $7670,$03 Draw tile #N$03 in green ink on black paper (#N$04), then move right
. by #N($01), taking the paper from the background.
  $7673,$03 Draw tile #N$17 in bright green ink on yellow paper (#N$74), then
. move right by #N$01.
  $7676,$03 Draw tile #N$35 in bright green ink on black paper (#N$44), then
. move down by #N($01), taking the paper from the background.
  $7679,$03 Draw tile #N$38 in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $767C,$01 Load the stored coordinates and return.
N $767D #UDGTABLE
. { #LAYOUT$7D,$76,$02,$10,$10,$04,$02(layout-767d) }
. UDGTABLE#
  $767D,$03 Move the cursor down by #N$04.
  $7680,$03 Draw tile #N$3D in green ink on black paper (#N$04), then move right
. by #N($01), taking the paper from the background.
  $7683,$03 Draw tile #N$3E in bright green ink on yellow paper (#N$74), then
. move right by #N$01.
  $7686,$03 Draw tile #N$3F in bright green ink on black paper (#N$44), then
. move left by #N$02 and down by #N($01), taking the paper from the background.
  $7689,$03 Draw tile #N$40 in green ink on black paper (#N$04), then move right
. by #N($01), taking the paper from the background.
  $768C,$03 Draw tile #N$41 in bright green ink on yellow paper (#N$74), then
. move right by #N$01.
  $768F,$03 Draw tile #N$42 in bright green ink on black paper (#N$44), then
. move right by #N($01), taking the paper from the background.
  $7692,$03 Draw tile #N$43 in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $7695,$01 Load the stored coordinates and return.
N $7696 #UDGTABLE
. { #LAYOUT$96,$76,$02,$10,$10,$03,$03(layout-7696) }
. UDGTABLE#
  $7696,$03 Move the cursor down by #N$04.
  $7699,$03 Draw tile #N$4F in green ink on black paper (#N$04), then move right
. by #N($01), taking the paper from the background.
  $769C,$03 Draw tile #N$50 in bright green ink on yellow paper (#N$74), then
. move right by #N$01.
  $769F,$03 Draw tile #N$2E in green ink on black paper (#N$04), then move left
. by #N$02 and down by #N($01), taking the paper from the background.
  $76A2,$03 Draw tile #N$51 in green ink on black paper (#N$04), then move right
. by #N($01), taking the paper from the background.
  $76A5,$03 Draw tile #N$52 in bright green ink on yellow paper (#N$74), then
. move right by #N$01.
  $76A8,$03 Draw tile #N$53 in bright green ink on black paper (#N$44), then
. move down by #N($01), taking the paper from the background.
  $76AB,$03 Draw tile #N$56 in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $76AE,$01 Load the stored coordinates and return.
N $76AF #UDGTABLE
. { #LAYOUT$AF,$76,$02,$10,$10,$04,$02(layout-76af) }
. UDGTABLE#
  $76AF,$03 Move the cursor down by #N$04.
  $76B2,$03 Draw tile #N$58 in bright green ink on black paper (#N$44), then
. move right by #N($01), taking the paper from the background.
  $76B5,$03 Draw tile #N$59 in bright green ink on yellow paper (#N$74), then
. move right by #N$01.
  $76B8,$03 Draw tile #N$2E in green ink on black paper (#N$04), then move left
. by #N$02 and down by #N($01), taking the paper from the background.
  $76BB,$03 Draw tile #N$5A in bright green ink on black paper (#N$44), then
. move right by #N($01), taking the paper from the background.
  $76BE,$03 Draw tile #N$5B in bright green ink on yellow paper (#N$74), then
. move right by #N$01.
  $76C1,$03 Draw tile #N$5C in bright green ink on black paper (#N$44), then
. move right by #N($01), taking the paper from the background.
  $76C4,$03 Draw tile #N$43 in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $76C7,$01 Load the stored coordinates and return.
N $76C8 #UDGTABLE
. { #LAYOUT$C8,$76,$02,$10,$0C,$03,$04(layout-76c8) }
. UDGTABLE#
  $76C8,$02 Set the graphic set to #R$E662(#N$02).
  $76CA,$03 Draw tile #N$21 in white ink on black paper (#N$07), then move right
. by #N($01), taking the paper from the background.
  $76CD,$03 Draw tile #N$22 in bright white ink on black paper (#N$47), then
. move right by #N($01), taking the paper from the background.
  $76D0,$03 Draw tile #N$23 in bright white ink on black paper (#N$47), then
. move left by #N$02 and down by #N($01), taking the paper from the background.
  $76D3,$03 Draw tile #N$24 in bright white ink on black paper (#N$47), then
. move right by #N($01), taking the paper from the background.
  $76D6,$03 Draw tile #N$25 in white ink on yellow paper (#N$37), then move
. right by #N$01.
  $76D9,$03 Draw tile #N$26 in bright yellow ink on black paper (#N$46), then
. move left by #N$02 and down by #N($01), taking the paper from the background.
  $76DC,$03 Draw tile #N$27 in bright white ink on black paper (#N$47), then
. move right by #N($01), taking the paper from the background.
  $76DF,$03 Draw tile #N$28 in white ink on yellow paper (#N$37), then move
. right by #N$01.
  $76E2,$03 Draw tile #N$29 in bright yellow ink on black paper (#N$46), then
. move left by #N$02 and down by #N($01), taking the paper from the background.
  $76E5,$03 Draw tile #N$2A in bright green ink on black paper (#N$44), then
. move right by #N($01), taking the paper from the background.
  $76E8,$03 Draw tile #N$2B in green ink on yellow paper (#N$34), then move
. right by #N$01.
  $76EB,$03 Draw tile #N$2C in bright yellow ink on black paper (#N$46), then
. move right by #N($01), taking the paper from the background.
  $76EE,$01 Load the stored coordinates and return.

b $76EF Graphic Layout: Dungeon
@ $76EF label=GraphicLayout_Dungeon
D $76EF Scenery for the dungeon: archways, pillars, walls, a ladder, water and
. rubble.
N $76EF #UDGTABLE
. { #LAYOUT$EF,$76,$03,$0E,$07,$0A,$0D,$00,$07,$04(layout-76ef) }
. UDGTABLE#
  $76EF,$03 Move the cursor right by #N$0A and store it as the base coordinates.
N $76F2 #UDGTABLE
. { #LAYOUT$F2,$76,$01,$0C,$07,$0A,$0D,$00,$07,$0C(layout-76f2) }
. UDGTABLE#
  $76F2,$02 Set the current attribute to #COLOUR$06.
  $76F4,$03 Process the nested layout at #R$7772, then return to the base
. coordinates.
  $76F7,$02 Set the current attribute to #COLOUR$06.
  $76F9,$03 Process the nested layout at #R$774A, then return to the base
. coordinates.
  $76FC,$02 Set the current attribute to #COLOUR$06.
  $76FE,$03 Jump to the layout at #R$7722.
N $7701 #UDGTABLE
. { #LAYOUT$01,$77,$01,$10,$07,$02,$11,$00,$07,$10(layout-7701) }
. UDGTABLE#
  $7701,$02 Set the graphic set to #R$E855(#N$03).
  $7703,$02 Set the current attribute to #COLOUR$06.
  $7705,$03 Process the nested layout at #R$7725, then return to the base
. coordinates.
  $7708,$03 Move the cursor down by #N$09.
  $770B,$02 Set the current attribute to #COLOUR$06.
  $770D,$03 Jump to the layout at #R$774D.
N $7710 #UDGTABLE
. { #LAYOUT$10,$77,$01,$0C,$07,$0A,$0D,$00,$07,$0C(layout-7710) }
. UDGTABLE#
  $7710,$03 Move the cursor right by #N$02 and down by #N$02.
  $7713,$03 Process the nested layout at #R$7DFD, then return to the base
. coordinates.
  $7716,$02 Set the current attribute to #COLOUR$04.
  $7718,$03 Process the nested layout at #R$7772, then return to the base
. coordinates.
  $771B,$02 Set the current attribute to #COLOUR$04.
  $771D,$03 Process the nested layout at #R$774A, then return to the base
. coordinates.
  $7720,$02 Set the current attribute to #COLOUR$04.
N $7722 #UDGTABLE
. { #LAYOUT$22,$77,$03,$10,$09,$02,$09,$06,$05,$08(layout-7722) }
. UDGTABLE#
  $7722,$03 Move the cursor right by #N$08 and down by #N$04.
N $7725 #UDGTABLE
. { #LAYOUT$25,$77,$03,$10,$0C,$02,$09,$06(layout-7725) }
. UDGTABLE#
  $7725,$02 Draw tile #N($4B), then move right by #N($01), keeping black paper.
  $7727,$02 Draw tile #N($54), then move left by #N$01 and down by #N($01),
. keeping black paper.
  $7729,$02 Draw tile #N($4C), then move right by #N($01), keeping black paper.
  $772B,$02 Draw tile #N($51), then move left by #N$01 and down by #N($01),
. keeping black paper.
  $772D,$02 Draw tile #N($4E), then move right by #N($01), keeping black paper.
  $772F,$02 Draw tile #N($53), then move left by #N$01 and down by #N($01),
. keeping black paper.
  $7731,$02 Draw tile #N($4A), then move right by #N($01), keeping black paper.
  $7733,$02 Draw tile #N($55), then move left by #N$01 and down by #N($01),
. keeping black paper.
  $7735,$02 Draw tile #N($4B), then move right by #N($01), keeping black paper.
  $7737,$02 Draw tile #N($54), then move left by #N$01 and down by #N($01),
. keeping black paper.
  $7739,$02 Draw tile #N($4D), then move right by #N($01), keeping black paper.
  $773B,$02 Draw tile #N($50), then move left by #N$01 and down by #N($01),
. keeping black paper.
  $773D,$02 Draw tile #N($4E), then move right by #N($01), keeping black paper.
  $773F,$02 Draw tile #N($53), then move left by #N$01 and down by #N($01),
. keeping black paper.
  $7741,$02 Draw tile #N($4C), then move right by #N($01), keeping black paper.
  $7743,$02 Draw tile #N($51), then move left by #N$01 and down by #N($01),
. keeping black paper.
  $7745,$02 Draw tile #N($4F), then move right by #N($01), keeping black paper.
  $7747,$02 Draw tile #N($52), then move left by #N$01 and down by #N($01),
. keeping black paper.
  $7749,$01 Load the stored coordinates and return.
N $774A #UDGTABLE
. { #LAYOUT$4A,$77,$03,$10,$09,$02,$09,$04,$05,$10(layout-774a) }
. UDGTABLE#
  $774A,$03 Move the cursor down by #N$04.
N $774D #UDGTABLE
. { #LAYOUT$4D,$77,$03,$10,$0C,$02,$09,$04(layout-774d) }
. UDGTABLE#
  $774D,$02 Draw tile #N($4D), then move right by #N($01), keeping black paper.
  $774F,$02 Draw tile #N($50), then move left by #N$01 and down by #N($01),
. keeping black paper.
  $7751,$02 Draw tile #N($4E), then move right by #N($01), keeping black paper.
  $7753,$02 Draw tile #N($53), then move left by #N$01 and down by #N($01),
. keeping black paper.
  $7755,$02 Draw tile #N($4A), then move right by #N($01), keeping black paper.
  $7757,$02 Draw tile #N($55), then move left by #N$01 and down by #N($01),
. keeping black paper.
  $7759,$02 Draw tile #N($4C), then move right by #N($01), keeping black paper.
  $775B,$02 Draw tile #N($51), then move left by #N$01 and down by #N($01),
. keeping black paper.
  $775D,$02 Draw tile #N($4F), then move right by #N($01), keeping black paper.
  $775F,$02 Draw tile #N($52), then move left by #N$01 and down by #N($01),
. keeping black paper.
  $7761,$02 Draw tile #N($4B), then move right by #N($01), keeping black paper.
  $7763,$02 Draw tile #N($54), then move left by #N$01 and down by #N($01),
. keeping black paper.
  $7765,$02 Draw tile #N($4D), then move right by #N($01), keeping black paper.
  $7767,$02 Draw tile #N($50), then move left by #N$01 and down by #N($01),
. keeping black paper.
  $7769,$02 Draw tile #N($5A), then move right by #N($01), keeping black paper.
  $776B,$02 Draw tile #N($85), then move left by #N$01 and down by #N($01),
. keeping black paper.
  $776D,$02 Draw tile #N($4E), then move right by #N($01), keeping black paper.
  $776F,$02 Draw tile #N($53), then move left by #N$01 and down by #N($01),
. keeping black paper.
  $7771,$01 Load the stored coordinates and return.
N $7772 #UDGTABLE
. { #LAYOUT$72,$77,$01,$10,$0C,$0A,$04,$04(layout-7772) }
. UDGTABLE#
  $7772,$02 Set the graphic set to #R$E855(#N$03).
  $7774,$03 Move the cursor right by #N$02.
  $7777,$02 Draw tile #N($4C), then move right by #N($01), keeping black paper.
  $7779,$02 Draw tile #N($56), then move right by #N($01), keeping black paper.
  $777B,$02 Draw tile #N($57), then move right by #N($01), keeping black paper.
  $777D,$02 Draw tile #N($56), then move right by #N($01), keeping black paper.
  $777F,$02 Draw tile #N($56), then move right by #N($01), keeping black paper.
  $7781,$02 Draw tile #N($50), then move left by #N$05 and down by #N($01),
. keeping black paper.
  $7783,$02 Draw tile #N($4F), then move right by #N($01), keeping black paper.
  $7785,$02 Draw tile #N($58), then move right by #N($01), keeping black paper.
  $7787,$02 Draw tile #N($59), then move right by #N($01), keeping black paper.
  $7789,$02 Draw tile #N($58), then move right by #N($01), keeping black paper.
  $778B,$02 Draw tile #N($59), then move right by #N($01), keeping black paper.
  $778D,$02 Draw tile #N($52), then move left by #N$06 and down by #N($01),
. keeping black paper.
  $778F,$02 Draw tile #N($4A), then move right by #N($01), keeping black paper.
  $7791,$02 Draw tile #N($5C), then move right by #N($01), keeping black paper.
  $7793,$02 Draw tile #N($54), then move right by #N($03), keeping black paper.
  $7795,$02 Draw tile #N($4B), then move right by #N($01), keeping black paper.
  $7797,$02 Draw tile #N($5D), then move right by #N($01), keeping black paper.
  $7799,$02 Draw tile #N($54), then move left by #N$08 and down by #N($01),
. keeping black paper.
  $779B,$02 Draw tile #N($4B), then move right by #N($01), keeping black paper.
  $779D,$02 Draw tile #N($5D), then move right by #N($01), keeping black paper.
  $779F,$02 Draw tile #N($55), then move right by #N($05), keeping black paper.
  $77A1,$02 Draw tile #N($4A), then move right by #N($01), keeping black paper.
  $77A3,$02 Draw tile #N($5C), then move right by #N($01), keeping black paper.
  $77A5,$02 Draw tile #N($55), then move left by #N$09 and down by #N($01),
. keeping black paper.
  $77A7,$01 Load the stored coordinates and return.
N $77A8 #UDGTABLE
. { #LAYOUT$A8,$77,$01,$10,$0C,$08,$06(layout-77a8) }
. UDGTABLE#
  $77A8,$02 Set the graphic set to #R$E855(#N$03).
  $77AA,$03 Process the nested layout at #R$7802, then return to the base
. coordinates.
  $77AD,$03 Move the cursor right by #N$01 and down by #N$02.
  $77B0,$02 Set the current attribute to #COLOUR$06.
  $77B2,$02 Start a loop of count #N$06.
  $77B4,$02 Draw tile #N($49), then move right by #N($01), taking the paper from
. the background.
  $77B6,$01 End the current loop.
  $77B7,$03 Move the cursor left by #N$07 and up by #N$02.
  $77BA,$03 Jump to the layout at #R$77CF.
N $77BD #UDGTABLE
. { #LAYOUT$BD,$77,$01,$10,$0C,$08,$06(layout-77bd) }
. UDGTABLE#
  $77BD,$02 Set the graphic set to #R$E855(#N$03).
  $77BF,$03 Process the nested layout at #R$7802, then return to the base
. coordinates.
  $77C2,$03 Move the cursor right by #N$01 and down by #N$03.
  $77C5,$02 Set the current attribute to #COLOUR$06.
  $77C7,$02 Start a loop of count #N$06.
  $77C9,$02 Draw tile #N($43), then move right by #N($01), taking the paper from
. the background.
  $77CB,$01 End the current loop.
  $77CC,$03 Move the cursor left by #N$07 and up by #N$03.
N $77CF #UDGTABLE
. { #LAYOUT$CF,$77,$03,$10,$0C,$08,$06,$06(layout-77cf) }
. UDGTABLE#
  $77CF,$02 Set the current attribute to #COLOUR$04.
  $77D1,$02 Draw tile #N($4A), then move right by #N($01), keeping black paper.
  $77D3,$02 Draw tile #N($54), then move right by #N($01), keeping black paper.
  $77D5,$02 Draw tile #N($4B), then move right by #N($01), keeping black paper.
  $77D7,$02 Draw tile #N($5C), then move right by #N($01), keeping black paper.
  $77D9,$02 Draw tile #N($54), then move right by #N($01), keeping black paper.
  $77DB,$02 Draw tile #N($4A), then move right by #N($01), keeping black paper.
  $77DD,$02 Draw tile #N($5D), then move right by #N($01), keeping black paper.
  $77DF,$02 Draw tile #N($55), then move left by #N$07 and down by #N($01),
. keeping black paper.
  $77E1,$02 Draw tile #N($81), then move right by #N($07), keeping black paper.
  $77E3,$02 Draw tile #N($82), then move left by #N$07 and down by #N($01),
. keeping black paper.
  $77E5,$02 Draw tile #N($5E), then move right by #N($07), keeping black paper.
  $77E7,$02 Draw tile #N($5F), then move left by #N$07 and down by #N($01),
. keeping black paper.
  $77E9,$02 Draw tile #N($5F), then move right by #N($07), keeping black paper.
  $77EB,$02 Draw tile #N($5E), then move left by #N$07 and down by #N($01),
. keeping black paper.
  $77ED,$02 Draw tile #N($83), then move right by #N($07), keeping black paper.
  $77EF,$02 Draw tile #N($84), then move left by #N$07 and down by #N($01),
. keeping black paper.
  $77F1,$02 Draw tile #N($4B), then move right by #N($01), keeping black paper.
  $77F3,$02 Draw tile #N($5C), then move right by #N($01), keeping black paper.
  $77F5,$02 Draw tile #N($55), then move right by #N($01), keeping black paper.
  $77F7,$02 Draw tile #N($4B), then move right by #N($01), keeping black paper.
  $77F9,$02 Draw tile #N($54), then move right by #N($01), keeping black paper.
  $77FB,$02 Draw tile #N($4A), then move right by #N($01), keeping black paper.
  $77FD,$02 Draw tile #N($5D), then move right by #N($01), keeping black paper.
  $77FF,$02 Draw tile #N($55), then move right by #N($01), keeping black paper.
  $7801,$01 Load the stored coordinates and return.
  $7802,$03 Move the cursor right by #N$01 and down by #N$01.
  $7805,$02 Start a loop of count #N$04.
  $7807,$03 Draw tile #N$00 in black ink on black paper (#N$00), then move right
. by #N($01), keeping black paper.
  $780A,$03 Draw tile #N$00 in black ink on black paper (#N$00), then move right
. by #N($01), keeping black paper.
  $780D,$03 Draw tile #N$00 in black ink on black paper (#N$00), then move right
. by #N($01), keeping black paper.
  $7810,$03 Draw tile #N$00 in black ink on black paper (#N$00), then move right
. by #N($01), keeping black paper.
  $7813,$03 Draw tile #N$00 in black ink on black paper (#N$00), then move right
. by #N($01), keeping black paper.
  $7816,$03 Draw tile #N$00 in black ink on black paper (#N$00), then move left
. by #N$05 and down by #N($01), keeping black paper.
  $7819,$01 End the current loop.
  $781A,$01 Load the stored coordinates and return.
N $781B #UDGTABLE
. { #LAYOUT$1B,$78,$03,$0E,$06,$06,$0E,$00,$07,$0E(layout-781b) }
. UDGTABLE#
  $781B,$02 Set the graphic set to #R$E855(#N$03).
  $781D,$02 Set the current attribute to #COLOUR$04.
  $781F,$03 Move the cursor right by #N$01 and up by #N$01.
  $7822,$02 Draw tile #N($7E), then move right by #N($01), keeping black paper.
  $7824,$02 Draw tile #N($7F), then move right by #N($01), keeping black paper.
  $7826,$02 Draw tile #N($7F), then move right by #N($01), keeping black paper.
  $7828,$02 Draw tile #N($80), then move left by #N$04 and down by #N($01),
. keeping black paper.
  $782A,$02 Start a loop of count #N$07.
  $782C,$02 Draw tile #N($7D), then move right by #N($01), keeping black paper.
  $782E,$02 Draw tile #N($7E), then move right by #N($01), keeping black paper.
  $7830,$02 Draw tile #N($7F), then move right by #N($01), keeping black paper.
  $7832,$02 Draw tile #N($7F), then move right by #N($01), keeping black paper.
  $7834,$02 Draw tile #N($80), then move right by #N($01), keeping black paper.
  $7836,$02 Draw tile #N($7D), then move left by #N$05 and down by #N($01),
. keeping black paper.
  $7838,$01 End the current loop.
  $7839,$02 Draw tile #N($81), then move right by #N($05), keeping black paper.
  $783B,$02 Draw tile #N($82), then move left by #N$05 and down by #N($01),
. keeping black paper.
  $783D,$02 Draw tile #N($83), then move right by #N($05), keeping black paper.
  $783F,$02 Draw tile #N($84), then move left by #N$05 and down by #N($01),
. keeping black paper.
  $7841,$02 Draw tile #N($82), then move right by #N($05), keeping black paper.
  $7843,$02 Draw tile #N($81), then move left by #N$05 and down by #N($01),
. keeping black paper.
  $7845,$02 Draw tile #N($84), then move right by #N($05), keeping black paper.
  $7847,$02 Draw tile #N($83), then move left by #N$05 and down by #N($01),
. keeping black paper.
  $7849,$02 Draw tile #N($81), then move right by #N($05), keeping black paper.
  $784B,$02 Draw tile #N($82), then move left by #N$05 and down by #N($01),
. keeping black paper.
  $784D,$02 Draw tile #N($83), then move right by #N($05), keeping black paper.
  $784F,$02 Draw tile #N($84), then move left by #N$05 and down by #N($01),
. keeping black paper.
  $7851,$03 Move the cursor right by #N$01 and up by #N$06.
  $7854,$02 Start a loop of count #N$06.
  $7856,$02 Draw tile #N($7E), then move right by #N($01), keeping black paper.
  $7858,$02 Draw tile #N($7F), then move right by #N($01), keeping black paper.
  $785A,$02 Draw tile #N($7F), then move right by #N($01), keeping black paper.
  $785C,$02 Draw tile #N($80), then move left by #N$03 and down by #N($01),
. keeping black paper.
  $785E,$01 End the current loop.
  $785F,$01 Load the stored coordinates and return.
N $7860 #UDGTABLE
. { #LAYOUT$60,$78,$03,$09,$07,$17,$0E,$00,$07,$09(layout-7860) }
. UDGTABLE#
  $7860,$02 Set the graphic set to #R$E855(#N$03).
  $7862,$03 Process the nested layout at #R$7885, then return to the base
. coordinates.
  $7865,$03 Move the cursor right by #N$14.
  $7868,$03 Process the nested layout at #R$7885, then return to the base
. coordinates.
  $786B,$03 Move the cursor down by #N$0A.
  $786E,$03 Jump to the layout at #R$78F3.
N $7871 #UDGTABLE
. { #LAYOUT$71,$78,$03,$07,$07,$14,$0C,$00,$07,$11(layout-7871) }
. UDGTABLE#
  $7871,$02 Set the graphic set to #R$E855(#N$03).
  $7873,$02 Start a loop of count #N$0B.
  $7875,$02 Start a loop of count #N$05.
  $7877,$03 Draw tile #N$00 in black ink on black paper (#N$00), then move right
. by #N($01), keeping black paper.
  $787A,$03 Draw tile #N$00 in black ink on black paper (#N$00), then move right
. by #N($01), keeping black paper.
  $787D,$01 End the current loop.
  $787E,$03 Move the cursor left by #N$0A and down by #N$01.
  $7881,$01 End the current loop.
  $7882,$03 Move the cursor left by #N$0A and up by #N$0B.
N $7885 #UDGTABLE
. { #LAYOUT$85,$78,$03,$09,$07,$14,$0C,$00,$07,$09(layout-7885) }
. UDGTABLE#
  $7885,$02 Set the current attribute to #COLOUR$04.
  $7887,$02 Draw tile #N($5C), then move right by #N($01), taking the paper from
. the background.
  $7889,$02 Draw tile #N($54), then move right by #N($07), taking the paper from
. the background.
  $788B,$02 Draw tile #N($4B), then move right by #N($01), taking the paper from
. the background.
  $788D,$02 Draw tile #N($55), then move right by #N($0A), taking the paper from
. the background.
  $788F,$02 Draw tile #N($4B), then move left by #N$08 and down by #N($01),
. taking the paper from the background.
  $7891,$02 Draw tile #N($81), then move right by #N($04), taking the paper from
. the background.
  $7893,$02 Draw tile #N($4A), then move right by #N($01), taking the paper from
. the background.
  $7895,$02 Draw tile #N($54), then move left by #N$0D and down by #N($01),
. taking the paper from the background.
  $7897,$02 Draw tile #N($4A), then move right by #N($01), taking the paper from
. the background.
  $7899,$02 Draw tile #N($55), then move right by #N($07), taking the paper from
. the background.
  $789B,$02 Draw tile #N($83), then move right by #N($06), taking the paper from
. the background.
  $789D,$02 Draw tile #N($4B), then move right by #N($01), taking the paper from
. the background.
  $789F,$02 Draw tile #N($55), then move left by #N$0D and down by #N($01),
. taking the paper from the background.
  $78A1,$02 Draw tile #N($4B), then move right by #N($01), taking the paper from
. the background.
  $78A3,$02 Draw tile #N($54), then move left by #N$06 and down by #N($01),
. taking the paper from the background.
  $78A5,$02 Draw tile #N($54), then move right by #N($09), taking the paper from
. the background.
  $78A7,$02 Draw tile #N($4C), then move right by #N($01), taking the paper from
. the background.
  $78A9,$02 Draw tile #N($50), then move right by #N($03), taking the paper from
. the background.
  $78AB,$02 Draw tile #N($4A), then move right by #N($01), taking the paper from
. the background.
  $78AD,$02 Draw tile #N($5D), then move right by #N($01), taking the paper from
. the background.
  $78AF,$02 Draw tile #N($55), then move right by #N($04), taking the paper from
. the background.
  $78B1,$02 Draw tile #N($4A), then move left by #N$11 and down by #N($01),
. taking the paper from the background.
  $78B3,$02 Draw tile #N($4A), then move right by #N($01), taking the paper from
. the background.
  $78B5,$02 Draw tile #N($5C), then move right by #N($01), taking the paper from
. the background.
  $78B7,$02 Draw tile #N($54), then move right by #N($05), taking the paper from
. the background.
  $78B9,$02 Draw tile #N($4E), then move right by #N($01), taking the paper from
. the background.
  $78BB,$02 Draw tile #N($52), then move left by #N$0A and down by #N($01),
. taking the paper from the background.
  $78BD,$02 Draw tile #N($54), then move right by #N($12), taking the paper from
. the background.
  $78BF,$02 Draw tile #N($4A), then move right by #N($01), taking the paper from
. the background.
  $78C1,$02 Draw tile #N($5C), then move left by #N$0F and down by #N($01),
. taking the paper from the background.
  $78C3,$03 Move the cursor down by #N$01.
  $78C6,$02 Draw tile #N($4B), then move right by #N($01), taking the paper from
. the background.
  $78C8,$02 Draw tile #N($55), then move right by #N($09), taking the paper from
. the background.
  $78CA,$02 Draw tile #N($82), then move left by #N$04 and down by #N($01),
. taking the paper from the background.
  $78CC,$02 Draw tile #N($4A), then move right by #N($01), taking the paper from
. the background.
  $78CE,$02 Draw tile #N($54), then move right by #N($03), taking the paper from
. the background.
  $78D0,$02 Draw tile #N($84), then move left by #N$07 and down by #N($01),
. taking the paper from the background.
  $78D2,$02 Draw tile #N($4C), then move right by #N($01), taking the paper from
. the background.
  $78D4,$02 Draw tile #N($51), then move right by #N($09), taking the paper from
. the background.
  $78D6,$02 Draw tile #N($4D), then move right by #N($01), taking the paper from
. the background.
  $78D8,$02 Draw tile #N($50), then move left by #N$11 and down by #N($01),
. taking the paper from the background.
  $78DA,$02 Draw tile #N($4A), then move right by #N($01), taking the paper from
. the background.
  $78DC,$02 Draw tile #N($5C), then move right by #N($01), taking the paper from
. the background.
  $78DE,$02 Draw tile #N($55), then move right by #N($04), taking the paper from
. the background.
  $78E0,$02 Draw tile #N($4F), then move right by #N($01), taking the paper from
. the background.
  $78E2,$02 Draw tile #N($52), then move right by #N($03), taking the paper from
. the background.
  $78E4,$02 Draw tile #N($4B), then move right by #N($01), taking the paper from
. the background.
  $78E6,$02 Draw tile #N($5C), then move right by #N($01), taking the paper from
. the background.
  $78E8,$02 Draw tile #N($5D), then move right by #N($01), taking the paper from
. the background.
  $78EA,$02 Draw tile #N($5C), then move right by #N($01), taking the paper from
. the background.
  $78EC,$02 Draw tile #N($55), then move right by #N($02), taking the paper from
. the background.
  $78EE,$02 Draw tile #N($4E), then move right by #N($01), taking the paper from
. the background.
  $78F0,$02 Draw tile #N($53), then move right by #N($01), taking the paper from
. the background.
  $78F2,$01 Load the stored coordinates and return.
N $78F3 #UDGTABLE
. { #LAYOUT$F3,$78,$03,$09,$0C,$17,$02,$00,$0A,$09(layout-78f3) }
. UDGTABLE#
  $78F3,$03 Move the cursor down by #N$02 and store it as the base coordinates.
  $78F6,$02 Set the graphic set to #N$01 (the ROM).
  $78F8,$02 Set the current attribute to #COLOUR$01.
  $78FA,$03 Process the nested layout at #R$7908, then return to the base
. coordinates.
  $78FD,$02 Set the current attribute to #COLOUR$01.
  $78FF,$03 Move the cursor down by #N$01.
  $7902,$02 Draw tile #N($07), then move right by #N($01), taking the paper from
. the background.
  $7904,$02 Draw tile #N($0F), then move right by #N($01), taking the paper from
. the background.
  $7906,$02 Draw tile #N($14), then move right by #N($01), taking the paper from
. the background.
N $7908 #UDGTABLE
. { #LAYOUT$08,$79,$01,$09,$0C,$17,$01,$07,$0C,$09(layout-7908) }
. UDGTABLE#
  $7908,$02 Draw tile #N($15), then move right by #N($01), taking the paper from
. the background.
  $790A,$02 Draw tile #N($0F), then move right by #N($01), taking the paper from
. the background.
  $790C,$02 Draw tile #N($02), then move right by #N($01), taking the paper from
. the background.
  $790E,$02 Draw tile #N($01), then move right by #N($01), taking the paper from
. the background.
  $7910,$02 Draw tile #N($07), then move right by #N($01), taking the paper from
. the background.
  $7912,$02 Draw tile #N($14), then move right by #N($01), taking the paper from
. the background.
  $7914,$02 Draw tile #N($03), then move right by #N($01), taking the paper from
. the background.
  $7916,$02 Draw tile #N($06), then move right by #N($01), taking the paper from
. the background.
  $7918,$02 Draw tile #N($05), then move right by #N($01), taking the paper from
. the background.
  $791A,$02 Draw tile #N($08), then move right by #N($01), taking the paper from
. the background.
  $791C,$02 Draw tile #N($18), then move right by #N($01), taking the paper from
. the background.
  $791E,$02 Draw tile #N($04), then move right by #N($01), taking the paper from
. the background.
  $7920,$02 Draw tile #N($1D), then move right by #N($01), taking the paper from
. the background.
  $7922,$02 Draw tile #N($11), then move right by #N($01), taking the paper from
. the background.
  $7924,$02 Draw tile #N($1C), then move right by #N($01), taking the paper from
. the background.
  $7926,$02 Draw tile #N($09), then move right by #N($01), taking the paper from
. the background.
  $7928,$02 Draw tile #N($16), then move right by #N($01), taking the paper from
. the background.
  $792A,$02 Draw tile #N($0E), then move right by #N($01), taking the paper from
. the background.
  $792C,$02 Draw tile #N($21), then move right by #N($01), taking the paper from
. the background.
  $792E,$02 Draw tile #N($10), then move right by #N($01), taking the paper from
. the background.
  $7930,$02 Draw tile #N($0A), then move right by #N($01), taking the paper from
. the background.
  $7932,$02 Draw tile #N($17), then move right by #N($01), taking the paper from
. the background.
  $7934,$02 Draw tile #N($1B), then move right by #N($01), taking the paper from
. the background.
  $7936,$02 Draw tile #N($20), then move right by #N($01), taking the paper from
. the background.
  $7938,$02 Draw tile #N($0B), then move right by #N($01), taking the paper from
. the background.
  $793A,$02 Draw tile #N($15), then move right by #N($01), taking the paper from
. the background.
  $793C,$02 Draw tile #N($12), then move right by #N($01), taking the paper from
. the background.
  $793E,$02 Draw tile #N($1A), then move right by #N($01), taking the paper from
. the background.
  $7940,$02 Draw tile #N($0C), then move right by #N($01), taking the paper from
. the background.
  $7942,$02 Draw tile #N($1E), then move right by #N($01), taking the paper from
. the background.
  $7944,$02 Draw tile #N($13), then move right by #N($01), taking the paper from
. the background.
  $7946,$02 Draw tile #N($0D), then move right by #N($01), taking the paper from
. the background.
  $7948,$01 Load the stored coordinates and return.

b $7949 Graphic Layout: Palace
@ $7949 label=GraphicLayout_Palace
D $7949 Scenery and objects for the palace: cabinets, portraits, fireplaces,
. doors, a chandelier and windows. The framed picture at #R$7AFC shows one cat
. for each remaining life.
N $7949 #UDGTABLE
. { #LAYOUT$49,$79,$05,$10,$0C,$09,$07(layout-7949) }
. UDGTABLE#
  $7949,$02 Set the graphic set to #R$E855(#N$03).
  $794B,$02 Set the current attribute to #COLOUR$02.
  $794D,$02 Start a loop of count #N$08.
  $794F,$02 Draw tile #N($60), then move right by #N($01), keeping black paper.
  $7951,$01 End the current loop.
  $7952,$02 Draw tile #N($60), then move left by #N$08 and down by #N($01),
. keeping black paper.
  $7954,$03 Store the cursor as the base coordinates.
  $7957,$02 Set the graphic set to #R$EE4D(#N$05).
  $7959,$02 Start a loop of count #N$03.
  $795B,$02 Set the current attribute to #COLOUR$02.
  $795D,$03 Process the nested layout at #R$7D6D, then return to the base
. coordinates.
  $7960,$03 Move the cursor right by #N$03 and store it as the base coordinates.
  $7963,$01 End the current loop.
  $7964,$03 Move the cursor left by #N$09 and down by #N$05.
  $7967,$02 Start a loop of count #N$09.
  $7969,$03 Draw tile #N$0B in red ink on black paper (#N$02), then move right
. by #N($01), keeping black paper.
  $796C,$01 End the current loop.
  $796D,$01 Load the stored coordinates and return.
  $796E,$01 Load the stored coordinates and return.
N $796F #UDGTABLE
. { #LAYOUT$6F,$79,$03,$10,$0C,$04,$01(layout-796f) }
. UDGTABLE#
  $796F,$02 Set the graphic set to #R$EE4D(#N$05).
  $7971,$02 Start a loop of count #N$04.
  $7973,$03 Draw tile #N$9E in white ink on black paper (#N$07), then move right
. by #N($01), taking the paper from the background.
  $7976,$01 End the current loop.
  $7977,$01 Load the stored coordinates and return.
N $7978 #UDGTABLE
. { #LAYOUT$78,$79,$05,$10,$0C,$02,$01(layout-7978) }
. UDGTABLE#
  $7978,$02 Set the graphic set to #R$E855(#N$03).
  $797A,$03 Draw tile #N$72 in white ink on black paper (#N$07), then move right
. by #N($01), taking the paper from the background.
  $797D,$03 Draw tile #N$73 in white ink on black paper (#N$07), then move right
. by #N($01), taking the paper from the background.
  $7980,$01 Load the stored coordinates and return.
N $7981 #UDGTABLE
. { #LAYOUT$81,$79,$05,$11,$0B,$01,$01(layout-7981) }
. UDGTABLE#
  $7981,$02 Set the graphic set to #R$E855(#N$03).
  $7983,$03 Move the cursor right by #N$01 and up by #N$01.
  $7986,$03 Draw tile #N$74 in white ink on black paper (#N$07), then move right
. by #N($01), taking the paper from the background.
  $7989,$01 Check whether the character at #R$CE3D is hit on the right, and set
. the vertical offset of the next move.
  $798A,$02 Start a loop of count #N$13.
  $798C,$03 Move the cursor up by #N$01.
  $798F,$03 Draw tile #N$75 in white ink on black paper (#N$07), then move right
. by #N($01), taking the paper from the background.
  $7992,$01 End the current loop.
  $7993,$01 Load the stored coordinates and return.
N $7994 #UDGTABLE
. { #LAYOUT$94,$79,$05,$0F,$0B,$01,$01(layout-7994) }
. UDGTABLE#
  $7994,$02 Set the graphic set to #R$E855(#N$03).
  $7996,$03 Move the cursor left by #N$01 and up by #N$01.
  $7999,$03 Draw tile #N$74 in white ink on black paper, mirrored (#N$87), then
. move right by #N($01), taking the paper from the background.
  $799C,$01 Check whether the character at #R$CE3D is hit on the left, and set
. the vertical offset of the next move.
  $799D,$02 Start a loop of count #N$13.
  $799F,$03 Move the cursor left by #N$02 and up by #N$01.
  $79A2,$03 Draw tile #N$75 in white ink on black paper, mirrored (#N$87), then
. move right by #N($01), taking the paper from the background.
  $79A5,$01 End the current loop.
  $79A6,$01 Load the stored coordinates and return.
N $79A7 #UDGTABLE
. { #LAYOUT$A7,$79,$05,$10,$0C,$01,$01(layout-79a7) }
. UDGTABLE#
  $79A7,$02 Set the graphic set to #R$EE4D(#N$05).
  $79A9,$03 Draw tile #N$A7 in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $79AC,$01 Load the stored coordinates and return.
N $79AD #UDGTABLE
. { #LAYOUT$AD,$79,$05,$10,$0C,$01,$01(layout-79ad) }
. UDGTABLE#
  $79AD,$02 Set the graphic set to #R$EE4D(#N$05).
  $79AF,$03 Draw tile #N$A7 in cyan ink on black paper (#N$05), then move right
. by #N($01), taking the paper from the background.
  $79B2,$01 Load the stored coordinates and return.
N $79B3 #UDGTABLE
. { #LAYOUT$B3,$79,$05,$10,$0C,$01,$01(layout-79b3) }
. UDGTABLE#
  $79B3,$02 Set the graphic set to #R$EE4D(#N$05).
  $79B5,$03 Draw tile #N$A7 in white ink on black paper (#N$07), then move right
. by #N($01), taking the paper from the background.
  $79B8,$01 Load the stored coordinates and return.
N $79B9 #UDGTABLE
. { #LAYOUT$B9,$79,$03,$10,$0C,$01,$01(layout-79b9) }
. UDGTABLE#
  $79B9,$02 Set the graphic set to #R$E855(#N$03).
  $79BB,$03 Draw tile #N$61 in white ink on black paper (#N$07), then move right
. by #N($01), taking the paper from the background.
  $79BE,$01 Load the stored coordinates and return.
N $79BF #UDGTABLE
. { #LAYOUT$BF,$79,$05,$10,$07,$01,$11,$00,$07,$10(layout-79bf) }
. UDGTABLE#
  $79BF,$02 Start a loop of count #N$15.
  $79C1,$03 Draw tile #N$00 in red ink on red paper (#N$12), then move down by
. #N$01.
  $79C4,$01 End the current loop.
  $79C5,$01 Load the stored coordinates and return.
N $79C6 #UDGTABLE
. { #LAYOUT$C6,$79,$05,$10,$0C,$04,$01(layout-79c6) }
. UDGTABLE#
  $79C6,$02 Set the graphic set to #N$0B (the ROM font).
  $79C8,$02 Set the current attribute to #COLOUR$17.
@ $79CA label=GraphicLayout_Timer_Digits
  $79CA,$02 Draw tile #N($30), then move right by #N$01.
  $79CC,$02 Draw tile #N($30), then move right by #N$01.
  $79CE,$02 Draw tile #N($30), then move right by #N$01.
  $79D0,$02 Draw tile #N($30), then move right by #N$01.
  $79D2,$01 Load the stored coordinates and return.
N $79D3 #UDGTABLE
. { #LAYOUT$D3,$79,$05,$10,$0C,$01,$02(layout-79d3) }
. UDGTABLE#
  $79D3,$02 Set the graphic set to #R$F44D(#N$06).
  $79D5,$03 Draw tile #N$3C in yellow ink on red paper (#N$16), then move down
. by #N$01.
  $79D8,$03 Draw tile #N$3D in yellow ink on red paper (#N$16), then move right
. by #N$01.
  $79DB,$01 Load the stored coordinates and return.
N $79DC #UDGTABLE
. { #LAYOUT$DC,$79,$05,$10,$0C,$02,$01(layout-79dc) }
. UDGTABLE#
  $79DC,$02 Set the graphic set to #R$F44D(#N$06).
  $79DE,$03 Draw tile #N$3B in yellow ink on red paper (#N$16), then move right
. by #N$01.
  $79E1,$03 Draw tile #N$3B in yellow ink on red paper, mirrored (#N$96), then
. move right by #N$01.
  $79E4,$01 Load the stored coordinates and return.
N $79E5 #UDGTABLE
. { #LAYOUT$E5,$79,$06,$0F,$0C,$0B,$05(layout-79e5) }
. UDGTABLE#
  $79E5,$02 Set the graphic set to #R$EE4D(#N$05).
  $79E7,$03 Process the nested layout at #R$79FA, then return to the base
. coordinates.
  $79EA,$03 Move the cursor right by #N$08.
  $79ED,$03 Process the nested layout at #R$7A10, then return to the base
. coordinates.
  $79F0,$03 Move the cursor right by #N$01.
  $79F3,$02 Start a loop of count #N$07.
  $79F5,$03 Draw tile #N$7C in bright red ink on black paper (#N$42), then move
. right by #N($01), taking the paper from the background.
  $79F8,$01 End the current loop.
  $79F9,$01 Load the stored coordinates and return.
N $79FA #UDGTABLE
. { #LAYOUT$FA,$79,$05,$0F,$0C,$02,$05(layout-79fa) }
. UDGTABLE#
  $79FA,$03 Move the cursor left by #N$01.
  $79FD,$03 Draw tile #N$7B in red ink on black paper (#N$02), then move right
. by #N($01), taking the paper from the background.
  $7A00,$03 Draw tile #N$7C in red ink on black paper (#N$02), then move down by
. #N($01), keeping black paper.
  $7A03,$03 Draw tile #N$7D in bright red ink on black paper (#N$42), then move
. down by #N($01), keeping black paper.
  $7A06,$03 Draw tile #N$7E in bright red ink on black paper (#N$42), then move
. down by #N($01), keeping black paper.
  $7A09,$03 Draw tile #N$7E in bright red ink on black paper (#N$42), then move
. down by #N($01), keeping black paper.
  $7A0C,$03 Draw tile #N$7F in bright red ink on black paper (#N$42), then move
. right by #N($01), keeping black paper.
  $7A0F,$01 Load the stored coordinates and return.
N $7A10 #UDGTABLE
. { #LAYOUT$10,$7A,$05,$10,$0C,$02,$05(layout-7a10) }
. UDGTABLE#
  $7A10,$03 Draw tile #N$7C in red ink on black paper (#N$02), then move right
. by #N($01), keeping black paper.
  $7A13,$03 Draw tile #N$7B in red ink on black paper, mirrored (#N$82), then
. move left by #N$01 and down by #N($01), taking the paper from the background.
  $7A16,$03 Draw tile #N$7D in bright red ink on black paper, mirrored (#N$C2),
. then move down by #N($01), keeping black paper.
  $7A19,$03 Draw tile #N$80 in bright red ink on black paper (#N$42), then move
. down by #N($01), keeping black paper.
  $7A1C,$03 Draw tile #N$80 in bright red ink on black paper (#N$42), then move
. down by #N($01), keeping black paper.
  $7A1F,$03 Draw tile #N$7F in bright red ink on black paper, mirrored (#N$C2),
. then move right by #N($01), keeping black paper.
  $7A22,$01 Load the stored coordinates and return.
N $7A23 #UDGTABLE
. { #LAYOUT$23,$7A,$03,$09,$07,$17,$0B,$00,$07,$09(layout-7a23) }
. UDGTABLE#
  $7A23,$03 Process the nested layout at #R$7C88, then return to the base
. coordinates.
  $7A26,$02 Set the current attribute to #COLOUR$04.
  $7A28,$03 Move the cursor down by #N$01.
  $7A2B,$02 Start a loop of count #N$02.
  $7A2D,$02 Start a loop of count #N$08.
  $7A2F,$02 Draw tile #N($0C), then move right by #N($01), keeping black paper.
  $7A31,$02 Draw tile #N($0D), then move right by #N($01), keeping black paper.
  $7A33,$02 Draw tile #N($0D), then move right by #N($01), keeping black paper.
  $7A35,$02 Draw tile #N($14), then move right by #N($01), keeping black paper.
  $7A37,$01 End the current loop.
  $7A38,$03 Move the cursor left by #N$20 and down by #N$01.
  $7A3B,$02 Start a loop of count #N$03.
  $7A3D,$02 Draw tile #N($0F), then move right by #N($03), keeping black paper.
  $7A3F,$02 Draw tile #N($15), then move right by #N($01), keeping black paper.
  $7A41,$02 Draw tile #N($0F), then move right by #N($03), keeping black paper.
  $7A43,$02 Draw tile #N($15), then move right by #N($01), keeping black paper.
  $7A45,$02 Draw tile #N($0F), then move right by #N($03), keeping black paper.
  $7A47,$02 Draw tile #N($15), then move right by #N($01), keeping black paper.
  $7A49,$02 Draw tile #N($0F), then move right by #N($03), keeping black paper.
  $7A4B,$02 Draw tile #N($15), then move right by #N($01), keeping black paper.
  $7A4D,$02 Draw tile #N($0F), then move right by #N($03), keeping black paper.
  $7A4F,$02 Draw tile #N($15), then move right by #N($01), keeping black paper.
  $7A51,$02 Draw tile #N($0F), then move right by #N($03), keeping black paper.
  $7A53,$02 Draw tile #N($15), then move right by #N($01), keeping black paper.
  $7A55,$02 Draw tile #N($0F), then move right by #N($03), keeping black paper.
  $7A57,$02 Draw tile #N($15), then move right by #N($01), keeping black paper.
  $7A59,$02 Draw tile #N($0F), then move right by #N($03), keeping black paper.
  $7A5B,$02 Draw tile #N($15), then move left by #N$1F and down by #N($01),
. keeping black paper.
  $7A5D,$01 End the current loop.
  $7A5E,$02 Start a loop of count #N$08.
  $7A60,$02 Draw tile #N($11), then move right by #N($01), keeping black paper.
  $7A62,$02 Draw tile #N($12), then move right by #N($01), keeping black paper.
  $7A64,$02 Draw tile #N($12), then move right by #N($01), keeping black paper.
  $7A66,$02 Draw tile #N($16), then move right by #N($01), keeping black paper.
  $7A68,$01 End the current loop.
  $7A69,$03 Move the cursor left by #N$20 and down by #N$01.
  $7A6C,$01 End the current loop.
  $7A6D,$01 Load the stored coordinates and return.
N $7A6E #UDGTABLE
. { #LAYOUT$6E,$7A,$05,$10,$0C,$06,$03(layout-7a6e) }
. UDGTABLE#
  $7A6E,$02 Set the graphic set to #R$EE4D(#N$05).
  $7A70,$02 Set the current attribute to #COLOUR$06.
  $7A72,$02 Draw tile #N($9D), then move right by #N($01), taking the paper from
. the background.
  $7A74,$02 Draw tile #N($92), then move right by #N($01), taking the paper from
. the background.
  $7A76,$02 Draw tile #N($93), then move left by #N$02 and down by #N($01),
. taking the paper from the background.
  $7A78,$02 Draw tile #N($94), then move down by #N($01), taking the paper from
. the background.
  $7A7A,$02 Draw tile #N($9A), then move right by #N($01), taking the paper from
. the background.
  $7A7C,$02 Draw tile #N($9B), then move right by #N($01), taking the paper from
. the background.
  $7A7E,$02 Draw tile #N($9C), then move right by #N($01), taking the paper from
. the background.
  $7A80,$03 Move the cursor up by #N$02.
  $7A83,$02 Set the current attribute to yellow ink on black paper, mirrored
. (#N$86).
  $7A85,$02 Draw tile #N($93), then move right by #N($01), taking the paper from
. the background.
  $7A87,$02 Draw tile #N($92), then move right by #N($01), taking the paper from
. the background.
  $7A89,$02 Draw tile #N($9D), then move down by #N($01), taking the paper from
. the background.
  $7A8B,$02 Draw tile #N($94), then move left by #N$02 and down by #N($01),
. taking the paper from the background.
  $7A8D,$02 Draw tile #N($9C), then move right by #N($01), taking the paper from
. the background.
  $7A8F,$02 Draw tile #N($9B), then move right by #N($01), taking the paper from
. the background.
  $7A91,$02 Draw tile #N($9A), then move right by #N($01), taking the paper from
. the background.
  $7A93,$01 Load the stored coordinates and return.
N $7A94 #UDGTABLE
. { #LAYOUT$94,$7A,$05,$10,$0C,$06,$08(layout-7a94) }
. UDGTABLE#
  $7A94,$03 Process the nested layout at #R$7AAF, then return to the base
. coordinates.
  $7A97,$03 Move the cursor right by #N$01 and down by #N$01 and store it as the
. base coordinates.
  $7A9A,$03 Jump to the layout at #R$D53A.
N $7A9D #UDGTABLE
. { #LAYOUT$9D,$7A,$05,$10,$0C,$06,$08(layout-7a9d) }
. UDGTABLE#
  $7A9D,$03 Process the nested layout at #R$7AAF, then return to the base
. coordinates.
  $7AA0,$03 Move the cursor right by #N$01 and down by #N$01.
  $7AA3,$03 Jump to the layout at #R$D0D0.
N $7AA6 #UDGTABLE
. { #LAYOUT$A6,$7A,$05,$10,$0C,$06,$08(layout-7aa6) }
. UDGTABLE#
  $7AA6,$03 Process the nested layout at #R$7AAF, then return to the base
. coordinates.
  $7AA9,$03 Move the cursor right by #N$01 and down by #N$01.
  $7AAC,$03 Jump to the layout at #R$AA68.
N $7AAF #UDGTABLE
. { #LAYOUT$AF,$7A,$05,$10,$0C,$06,$08(layout-7aaf) }
. UDGTABLE#
  $7AAF,$02 Set the graphic set to #R$EE4D(#N$05).
  $7AB1,$02 Set the current attribute to #COLOUR$06.
  $7AB3,$02 Draw tile #N($9D), then move right by #N($01), keeping black paper.
  $7AB5,$02 Draw tile #N($92), then move right by #N($01), keeping black paper.
  $7AB7,$02 Draw tile #N($93), then move left by #N$02 and down by #N($01),
. keeping black paper.
  $7AB9,$02 Draw tile #N($94), then move down by #N($01), keeping black paper.
  $7ABB,$02 Draw tile #N($95), then move down by #N($01), keeping black paper.
  $7ABD,$02 Draw tile #N($96), then move down by #N($01), keeping black paper.
  $7ABF,$02 Draw tile #N($97), then move down by #N($01), keeping black paper.
  $7AC1,$02 Draw tile #N($98), then move down by #N($01), keeping black paper.
  $7AC3,$02 Draw tile #N($99), then move down by #N($01), keeping black paper.
  $7AC5,$02 Draw tile #N($9A), then move right by #N($01), keeping black paper.
  $7AC7,$02 Draw tile #N($9B), then move right by #N($01), keeping black paper.
  $7AC9,$02 Draw tile #N($9C), then move right by #N($01), keeping black paper.
  $7ACB,$03 Move the cursor up by #N$07.
  $7ACE,$02 Set the current attribute to yellow ink on black paper, mirrored
. (#N$86).
  $7AD0,$02 Draw tile #N($93), then move right by #N($01), keeping black paper.
  $7AD2,$02 Draw tile #N($92), then move right by #N($01), keeping black paper.
  $7AD4,$02 Draw tile #N($9D), then move down by #N($01), keeping black paper.
  $7AD6,$02 Draw tile #N($94), then move down by #N($01), keeping black paper.
  $7AD8,$02 Draw tile #N($95), then move down by #N($01), keeping black paper.
  $7ADA,$02 Draw tile #N($96), then move down by #N($01), keeping black paper.
  $7ADC,$02 Draw tile #N($97), then move down by #N($01), keeping black paper.
  $7ADE,$02 Draw tile #N($98), then move down by #N($01), keeping black paper.
  $7AE0,$02 Draw tile #N($99), then move left by #N$02 and down by #N($01),
. keeping black paper.
  $7AE2,$02 Draw tile #N($9C), then move right by #N($01), keeping black paper.
  $7AE4,$02 Draw tile #N($9B), then move right by #N($01), keeping black paper.
  $7AE6,$02 Draw tile #N($9A), then move right by #N($01), keeping black paper.
  $7AE8,$01 Load the stored coordinates and return.
  $7AE9,$03 Move the cursor right by #N$01 and down by #N$01.
  $7AEC,$02 Start a loop of count #N$06.
  $7AEE,$03 Draw tile #N$00 in black ink on black paper (#N$00), then move right
. by #N($01), keeping black paper.
  $7AF1,$03 Draw tile #N$00 in black ink on black paper (#N$00), then move right
. by #N($01), keeping black paper.
  $7AF4,$03 Draw tile #N$00 in black ink on black paper (#N$00), then move right
. by #N($01), keeping black paper.
  $7AF7,$03 Draw tile #N$00 in black ink on black paper (#N$00), then move left
. by #N$03 and down by #N($01), keeping black paper.
  $7AFA,$01 End the current loop.
  $7AFB,$01 Load the stored coordinates and return.
N $7AFC #UDGTABLE
. { #LAYOUT$FC,$7A,$05,$10,$0C,$06,$08(layout-7afc) }
. UDGTABLE#
  $7AFC,$03 Process the nested layout at #R$7AAF, then return to the base
. coordinates.
  $7AFF,$03 Process the nested layout at #R$7AE9, then return to the base
. coordinates.
  $7B02,$02 Set the graphic set to #R$F44D(#N$06).
  $7B04,$01 Return if no lives remain, otherwise skip one cat (#N$06 bytes) for
. each life lost.
  $7B05,$03 Move the cursor right by #N$03 and down by #N$05.
  $7B08,$03 Process the nested layout at #R$7B26, then return to the base
. coordinates.
  $7B0B,$03 Move the cursor right by #N$01 and down by #N$05.
  $7B0E,$03 Process the nested layout at #R$7B26, then return to the base
. coordinates.
  $7B11,$03 Move the cursor right by #N$03 and down by #N$03.
  $7B14,$03 Process the nested layout at #R$7B26, then return to the base
. coordinates.
  $7B17,$03 Move the cursor right by #N$01 and down by #N$03.
  $7B1A,$03 Process the nested layout at #R$7B26, then return to the base
. coordinates.
  $7B1D,$03 Move the cursor right by #N$03 and down by #N$01.
  $7B20,$03 Process the nested layout at #R$7B26, then return to the base
. coordinates.
  $7B23,$03 Move the cursor right by #N$01 and down by #N$01.
N $7B26 #UDGTABLE
. { #LAYOUT$26,$7B,$06,$10,$0C,$02,$02(layout-7b26) }
. UDGTABLE#
  $7B26,$03 Draw tile #N$30 in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $7B29,$03 Draw tile #N$30 in yellow ink on black paper, mirrored (#N$86), then
. move left by #N$01 and down by #N($01), taking the paper from the background.
  $7B2C,$03 Draw tile #N$4E in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $7B2F,$03 Draw tile #N$4E in yellow ink on black paper, mirrored (#N$86), then
. move right by #N($01), taking the paper from the background.
  $7B32,$01 Load the stored coordinates and return.
N $7B33 #UDGTABLE
. { #LAYOUT$33,$7B,$05,$10,$0C,$02,$03(layout-7b33) }
. UDGTABLE#
  $7B33,$02 Set the graphic set to #R$EE4D(#N$05).
  $7B35,$03 Draw tile #N$51 in cyan ink on black paper (#N$05), then move right
. by #N($01), taking the paper from the background.
  $7B38,$03 Draw tile #N$51 in cyan ink on black paper, mirrored (#N$85), then
. move left by #N$01 and down by #N($01), taking the paper from the background.
  $7B3B,$03 Draw tile #N$52 in cyan ink on black paper (#N$05), then move right
. by #N($01), taking the paper from the background.
  $7B3E,$03 Draw tile #N$52 in cyan ink on black paper, mirrored (#N$85), then
. move left by #N$01 and down by #N($01), taking the paper from the background.
  $7B41,$03 Draw tile #N$53 in cyan ink on black paper (#N$05), then move right
. by #N($01), taking the paper from the background.
  $7B44,$03 Draw tile #N$53 in cyan ink on black paper, mirrored (#N$85), then
. move right by #N($01), taking the paper from the background.
  $7B47,$01 Load the stored coordinates and return.
N $7B48 #UDGTABLE
. { #LAYOUT$48,$7B,$05,$0F,$0C,$0C,$0A(layout-7b48) }
. UDGTABLE#
  $7B48,$03 Move the cursor right by #N$03 and down by #N$05.
  $7B4B,$03 Process the nested layout at #R$7C18, then return to the base
. coordinates.
  $7B4E,$03 Jump to the layout at #R$7B57.
N $7B51 #UDGTABLE
. { #LAYOUT$51,$7B,$05,$0F,$0C,$0C,$0A(layout-7b51) }
. UDGTABLE#
  $7B51,$03 Move the cursor right by #N$03 and down by #N$05.
  $7B54,$03 Process the nested layout at #R$7BE2, then return to the base
. coordinates.
N $7B57 #UDGTABLE
. { #LAYOUT$57,$7B,$05,$0F,$0C,$0C,$0A(layout-7b57) }
. UDGTABLE#
  $7B57,$02 Set the current attribute to #COLOUR$06.
  $7B59,$03 Process the nested layout at #R$7B9F, then return to the base
. coordinates.
  $7B5C,$03 Move the cursor left by #N$01 and down by #N$09.
  $7B5F,$02 Set the current attribute to #COLOUR$05.
  $7B61,$03 Process the nested layout at #R$7BC8, then return to the base
. coordinates.
  $7B64,$03 Move the cursor down by #N$01.
  $7B67,$02 Set the current attribute to #COLOUR$06.
  $7B69,$03 Process the nested layout at #R$7BD2, then return to the base
. coordinates.
  $7B6C,$03 Move the cursor right by #N$08 and down by #N$01.
  $7B6F,$02 Set the current attribute to #COLOUR$06.
  $7B71,$03 Process the nested layout at #R$7BD2, then return to the base
. coordinates.
  $7B74,$03 Move the cursor right by #N$02 and down by #N$01.
  $7B77,$02 Start a loop of count #N$03.
  $7B79,$03 Draw tile #N$03 in cyan ink on black paper (#N$05), then move right
. by #N($01), taking the paper from the background.
  $7B7C,$03 Draw tile #N$04 in cyan ink on black paper (#N$05), then move right
. by #N($01), taking the paper from the background.
  $7B7F,$01 End the current loop.
  $7B80,$03 Move the cursor left by #N$06 and down by #N$01.
  $7B83,$03 Draw tile #N$05 in cyan ink on black paper (#N$05), then move right
. by #N($01), taking the paper from the background.
  $7B86,$03 Draw tile #N$06 in cyan ink on black paper (#N$05), then move right
. by #N($01), taking the paper from the background.
  $7B89,$03 Draw tile #N$07 in cyan ink on black paper (#N$05), then move right
. by #N($01), taking the paper from the background.
  $7B8C,$03 Draw tile #N$07 in cyan ink on black paper, mirrored (#N$85), then
. move right by #N($01), taking the paper from the background.
  $7B8F,$03 Draw tile #N$06 in cyan ink on black paper, mirrored (#N$85), then
. move right by #N($01), taking the paper from the background.
  $7B92,$03 Draw tile #N$05 in cyan ink on black paper, mirrored (#N$85), then
. move left by #N$05 and down by #N($01), taking the paper from the background.
  $7B95,$02 Start a loop of count #N$06.
  $7B97,$03 Draw tile #N$0B in cyan ink on black paper (#N$05), then move right
. by #N($05), taking the paper from the background.
  $7B9A,$03 Draw tile #N$0B in cyan ink on black paper (#N$05), then move left
. by #N$05 and down by #N($01), taking the paper from the background.
  $7B9D,$01 End the current loop.
  $7B9E,$01 Load the stored coordinates and return.
N $7B9F #UDGTABLE
. { #LAYOUT$9F,$7B,$05,$0F,$0C,$0C,$01,$06(layout-7b9f) }
. UDGTABLE#
  $7B9F,$03 Move the cursor left by #N$01.
  $7BA2,$02 Draw tile #N($01), then move right by #N($01), keeping black paper.
  $7BA4,$02 Start a loop of count #N$02.
  $7BA6,$02 Draw tile #N($02), then move right by #N($01), keeping black paper.
  $7BA8,$02 Draw tile #N($02), then move right by #N($01), keeping black paper.
  $7BAA,$02 Draw tile #N($02), then move right by #N($01), keeping black paper.
  $7BAC,$02 Draw tile #N($02), then move right by #N($01), keeping black paper.
  $7BAE,$02 Draw tile #N($02), then move right by #N($01), keeping black paper.
  $7BB0,$01 End the current loop.
  $7BB1,$02 Draw tile #N($74), then move right by #N($01), keeping black paper.
  $7BB3,$01 Load the stored coordinates and return.
N $7BB4 #UDGTABLE
. { #LAYOUT$B4,$7B,$05,$10,$0C,$0E,$01,$07(layout-7bb4) }
. UDGTABLE#
  $7BB4,$02 Draw tile #N($4B), then move right by #N($01), keeping black paper.
  $7BB6,$02 Start a loop of count #N$02.
  $7BB8,$02 Draw tile #N($4C), then move right by #N($01), keeping black paper.
  $7BBA,$02 Draw tile #N($4C), then move right by #N($01), keeping black paper.
  $7BBC,$02 Draw tile #N($4C), then move right by #N($01), keeping black paper.
  $7BBE,$02 Draw tile #N($4C), then move right by #N($01), keeping black paper.
  $7BC0,$02 Draw tile #N($4C), then move right by #N($01), keeping black paper.
  $7BC2,$02 Draw tile #N($4C), then move right by #N($01), keeping black paper.
  $7BC4,$01 End the current loop.
  $7BC5,$02 Draw tile #N($4D), then move right by #N($01), keeping black paper.
  $7BC7,$01 Load the stored coordinates and return.
N $7BC8 #UDGTABLE
. { #LAYOUT$C8,$7B,$05,$10,$0C,$0C,$01,$05(layout-7bc8) }
. UDGTABLE#
  $7BC8,$02 Draw tile #N($3F), then move right by #N($01), keeping black paper.
  $7BCA,$02 Start a loop of count #N$0A.
  $7BCC,$02 Draw tile #N($40), then move right by #N($01), keeping black paper.
  $7BCE,$01 End the current loop.
  $7BCF,$02 Draw tile #N($41), then move right by #N($01), keeping black paper.
  $7BD1,$01 Load the stored coordinates and return.
N $7BD2 #UDGTABLE
. { #LAYOUT$D2,$7B,$05,$10,$0C,$02,$08,$06(layout-7bd2) }
. UDGTABLE#
  $7BD2,$02 Draw tile #N($0C), then move right by #N($01), keeping black paper.
  $7BD4,$02 Draw tile #N($14), then move left by #N$01 and down by #N($01),
. keeping black paper.
  $7BD6,$02 Start a loop of count #N$06.
  $7BD8,$02 Draw tile #N($0F), then move right by #N($01), keeping black paper.
  $7BDA,$02 Draw tile #N($15), then move left by #N$01 and down by #N($01),
. keeping black paper.
  $7BDC,$01 End the current loop.
  $7BDD,$02 Draw tile #N($11), then move right by #N($01), keeping black paper.
  $7BDF,$02 Draw tile #N($16), then move right by #N($01), keeping black paper.
  $7BE1,$01 Load the stored coordinates and return.
N $7BE2 #UDGTABLE
. { #LAYOUT$E2,$7B,$05,$10,$0C,$04,$04(layout-7be2) }
. UDGTABLE#
  $7BE2,$02 Set the graphic set to #R$EE4D(#N$05).
  $7BE4,$03 Draw tile #N$3B in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $7BE7,$03 Draw tile #N$3C in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $7BEA,$03 Draw tile #N$3C in blue ink on black paper, mirrored (#N$81), then
. move right by #N($01), taking the paper from the background.
  $7BED,$03 Draw tile #N$3B in blue ink on black paper, mirrored (#N$81), then
. move left by #N$03 and down by #N($01), taking the paper from the background.
  $7BF0,$02 Start a loop of count #N$04.
  $7BF2,$06 Set the next graphic index from a random list.
  $7BF8,$03 Draw a random tile from the list at #R$7BF2 in yellow ink on black
. paper (#N$06), then move right by #N($01), taking the paper from the
. background.
  $7BFB,$01 End the current loop.
  $7BFC,$03 Move the cursor left by #N$04 and down by #N$01.
  $7BFF,$03 Draw tile #N$3D in blue ink on yellow paper (#N$31), then move right
. by #N$01.
  $7C02,$03 Draw tile #N$3D in blue ink on yellow paper (#N$31), then move right
. by #N$01.
  $7C05,$03 Draw tile #N$3D in blue ink on yellow paper (#N$31), then move right
. by #N$01.
  $7C08,$03 Draw tile #N$3D in blue ink on yellow paper (#N$31), then move left
. by #N$03 and down by #N$01.
  $7C0B,$03 Draw tile #N$3E in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $7C0E,$03 Draw tile #N$3E in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $7C11,$03 Draw tile #N$3E in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $7C14,$03 Draw tile #N$3E in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $7C17,$01 Load the stored coordinates and return.
N $7C18 #UDGTABLE
. { #LAYOUT$18,$7C,$05,$10,$0C,$04,$04(layout-7c18) }
. UDGTABLE#
  $7C18,$02 Set the graphic set to #R$EE4D(#N$05).
  $7C1A,$03 Draw tile #N$3B in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $7C1D,$03 Draw tile #N$3C in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $7C20,$03 Draw tile #N$3C in blue ink on black paper, mirrored (#N$81), then
. move right by #N($01), taking the paper from the background.
  $7C23,$03 Draw tile #N$3B in blue ink on black paper, mirrored (#N$81), then
. move left by #N$03 and down by #N($01), taking the paper from the background.
  $7C26,$03 Move the cursor down by #N$01.
  $7C29,$03 Draw tile #N$3D in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $7C2C,$03 Draw tile #N$3D in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $7C2F,$03 Draw tile #N$3D in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $7C32,$03 Draw tile #N$3D in blue ink on black paper (#N$01), then move left
. by #N$03 and down by #N($01), taking the paper from the background.
  $7C35,$03 Draw tile #N$3E in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $7C38,$03 Draw tile #N$3E in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $7C3B,$03 Draw tile #N$3E in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $7C3E,$03 Draw tile #N$3E in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $7C41,$01 Load the stored coordinates and return.
N $7C42 #UDGTABLE
. { #LAYOUT$42,$7C,$05,$09,$0B,$17,$04,$00,$0B,$09(layout-7c42) }
. UDGTABLE#
  $7C42,$02 Set the graphic set to #R$EE4D(#N$05).
  $7C44,$02 Set the current attribute to #COLOUR$05.
  $7C46,$02 Start a loop of count #N$04.
  $7C48,$02 Start a loop of count #N$08.
  $7C4A,$02 Draw tile #N($58), then move right by #N($01), keeping black paper.
  $7C4C,$02 Draw tile #N($58), then move right by #N($01), keeping black paper.
  $7C4E,$02 Draw tile #N($58), then move right by #N($01), keeping black paper.
  $7C50,$02 Draw tile #N($58), then move right by #N($01), keeping black paper.
  $7C52,$01 End the current loop.
  $7C53,$03 Move the cursor left by #N$20 and down by #N$01.
  $7C56,$01 End the current loop.
  $7C57,$01 Load the stored coordinates and return.
N $7C58 #UDGTABLE
. { #LAYOUT$58,$7C,$05,$0E,$0C,$05,$08(layout-7c58) }
. UDGTABLE#
  $7C58,$02 Set the graphic set to #R$EE4D(#N$05).
  $7C5A,$02 Set the current attribute to #COLOUR$06.
  $7C5C,$02 Draw tile #N($81), then move down by #N($01), taking the paper from
. the background.
  $7C5E,$02 Draw tile #N($81), then move down by #N($01), taking the paper from
. the background.
  $7C60,$02 Draw tile #N($82), then move down by #N($01), taking the paper from
. the background.
  $7C62,$02 Set the current attribute to #COLOUR$07.
  $7C64,$02 Draw tile #N($84), then move left by #N$01 and down by #N($01),
. taking the paper from the background.
  $7C66,$02 Draw tile #N($85), then move right by #N($01), taking the paper from
. the background.
  $7C68,$02 Draw tile #N($86), then move left by #N$02 and down by #N($01),
. taking the paper from the background.
  $7C6A,$02 Draw tile #N($87), then move right by #N($01), taking the paper from
. the background.
  $7C6C,$02 Draw tile #N($88), then move right by #N($01), taking the paper from
. the background.
  $7C6E,$02 Draw tile #N($89), then move left by #N$02 and down by #N($01),
. taking the paper from the background.
  $7C70,$02 Draw tile #N($8A), then move right by #N($01), taking the paper from
. the background.
  $7C72,$02 Draw tile #N($8B), then move right by #N($01), taking the paper from
. the background.
  $7C74,$02 Draw tile #N($8C), then move down by #N($01), taking the paper from
. the background.
  $7C76,$02 Draw tile #N($7A), then move right by #N($01), taking the paper from
. the background.
  $7C78,$02 Set the current attribute to white ink on black paper, mirrored
. (#N$87).
  $7C7A,$03 Move the cursor up by #N$03.
  $7C7D,$02 Draw tile #N($85), then move down by #N($01), taking the paper from
. the background.
  $7C7F,$02 Draw tile #N($88), then move right by #N($01), taking the paper from
. the background.
  $7C81,$02 Draw tile #N($87), then move left by #N$01 and down by #N($01),
. taking the paper from the background.
  $7C83,$02 Draw tile #N($8B), then move right by #N($01), taking the paper from
. the background.
  $7C85,$02 Draw tile #N($8A), then move right by #N($01), taking the paper from
. the background.
  $7C87,$01 Load the stored coordinates and return.
N $7C88 #UDGTABLE
. { #LAYOUT$88,$7C,$03,$09,$0C,$17,$01,$00,$0C,$09(layout-7c88) }
. UDGTABLE#
  $7C88,$02 Set the graphic set to #R$EE4D(#N$05).
  $7C8A,$02 Set the current attribute to #COLOUR$04.
  $7C8C,$02 Start a loop of count #N$08.
  $7C8E,$02 Draw tile #N($09), then move right by #N($01), keeping black paper.
  $7C90,$02 Draw tile #N($09), then move right by #N($01), keeping black paper.
  $7C92,$02 Draw tile #N($09), then move right by #N($01), keeping black paper.
  $7C94,$02 Draw tile #N($09), then move right by #N($01), keeping black paper.
  $7C96,$02 Draw tile #N($09), then move right by #N($01), keeping black paper.
  $7C98,$01 End the current loop.
  $7C99,$01 Load the stored coordinates and return.
N $7C9A #UDGTABLE
. { #LAYOUT$9A,$7C,$05,$0A,$06,$0E,$11,$00,$08,$0A(layout-7c9a) }
. UDGTABLE#
  $7C9A,$02 Set the graphic set to #R$EE4D(#N$05).
  $7C9C,$02 Set the current attribute to #COLOUR$04.
  $7C9E,$03 Move the cursor right by #N$03 and up by #N$02.
  $7CA1,$03 Process the nested layout at #R$7E13, then return to the base
. coordinates.
  $7CA4,$02 Set the current attribute to green ink on black paper, mirrored
. (#N$84).
  $7CA6,$03 Move the cursor right by #N$09 and up by #N$02.
  $7CA9,$03 Process the nested layout at #R$7E20, then return to the base
. coordinates.
  $7CAC,$03 Draw tile #N$4B in green ink on black paper (#N$04), then move right
. by #N($01), taking the paper from the background.
  $7CAF,$02 Start a loop of count #N$0C.
  $7CB1,$03 Draw tile #N$6D in green ink on black paper (#N$04), then move right
. by #N($01), taking the paper from the background.
  $7CB4,$01 End the current loop.
  $7CB5,$03 Draw tile #N$4B in green ink on black paper, mirrored (#N$84), then
. move left by #N$0D and down by #N($01), taking the paper from the background.
  $7CB8,$03 Process the nested layout at #R$7CD9, then return to the base
. coordinates.
  $7CBB,$03 Move the cursor right by #N$0B and down by #N$01.
  $7CBE,$03 Process the nested layout at #R$7CD9, then return to the base
. coordinates.
  $7CC1,$03 Move the cursor right by #N$03 and down by #N$01.
  $7CC4,$02 Set the current attribute to #COLOUR$01.
  $7CC6,$02 Draw tile #N($0C), then move right by #N($01), taking the paper from
. the background.
  $7CC8,$02 Start a loop of count #N$06.
  $7CCA,$02 Draw tile #N($0D), then move right by #N($01), taking the paper from
. the background.
  $7CCC,$01 End the current loop.
  $7CCD,$02 Draw tile #N($14), then move left by #N$07 and down by #N($01),
. taking the paper from the background.
  $7CCF,$02 Draw tile #N($11), then move right by #N($01), taking the paper from
. the background.
  $7CD1,$02 Start a loop of count #N$06.
  $7CD3,$02 Draw tile #N($12), then move right by #N($01), taking the paper from
. the background.
  $7CD5,$01 End the current loop.
  $7CD6,$02 Draw tile #N($16), then move right by #N($01), taking the paper from
. the background.
  $7CD8,$01 Load the stored coordinates and return.
N $7CD9 #UDGTABLE
. { #LAYOUT$D9,$7C,$05,$0F,$07,$03,$0E,$00,$07,$0F(layout-7cd9) }
. UDGTABLE#
  $7CD9,$03 Draw tile #N$6E in green ink on black paper (#N$04), then move right
. by #N($01), taking the paper from the background.
  $7CDC,$03 Draw tile #N$6F in green ink on black paper (#N$04), then move right
. by #N($01), taking the paper from the background.
  $7CDF,$03 Draw tile #N$6E in green ink on black paper, mirrored (#N$84), then
. move left by #N$02 and down by #N($01), taking the paper from the background.
  $7CE2,$03 Draw tile #N$70 in green ink on black paper (#N$04), then move right
. by #N($01), taking the paper from the background.
  $7CE5,$03 Draw tile #N$71 in green ink on black paper (#N$04), then move right
. by #N($01), taking the paper from the background.
  $7CE8,$03 Draw tile #N$70 in green ink on black paper, mirrored (#N$84), then
. move left by #N$02 and down by #N($01), taking the paper from the background.
  $7CEB,$02 Set the current attribute to #COLOUR$05.
  $7CED,$02 Start a loop of count #N$0B.
  $7CEF,$02 Draw tile #N($4E), then move right by #N($01), keeping black paper.
  $7CF1,$02 Draw tile #N($4F), then move right by #N($01), keeping black paper.
  $7CF3,$02 Draw tile #N($50), then move left by #N$02 and down by #N($01),
. keeping black paper.
  $7CF5,$01 End the current loop.
  $7CF6,$02 Set the current attribute to #COLOUR$04.
  $7CF8,$02 Draw tile #N($4B), then move right by #N($01), keeping black paper.
  $7CFA,$02 Draw tile #N($4C), then move right by #N($01), keeping black paper.
  $7CFC,$02 Draw tile #N($4D), then move left by #N$02 and down by #N($01),
. keeping black paper.
  $7CFE,$01 Load the stored coordinates and return.
N $7CFF #UDGTABLE
. { #LAYOUT$FF,$7C,$02,$0D,$07,$08,$0C,$00,$06,$0C(layout-7cff) }
. UDGTABLE#
  $7CFF,$03 Process the nested layout at #R$7D53, then return to the base
. coordinates.
  $7D02,$03 Move the cursor right by #N$02 and down by #N$02.
  $7D05,$03 Process the nested layout at #R$7D6B, then return to the base
. coordinates.
  $7D08,$03 Move the cursor right by #N$02 and down by #N$08.
  $7D0B,$03 Process the nested layout at #R$7D6B, then return to the base
. coordinates.
  $7D0E,$03 Move the cursor right by #N$05 and down by #N$02.
  $7D11,$03 Process the nested layout at #R$7D83, then return to the base
. coordinates.
  $7D14,$03 Move the cursor right by #N$05 and down by #N$08.
  $7D17,$03 Process the nested layout at #R$7D83, then return to the base
. coordinates.
  $7D1A,$03 Move the cursor right by #N$02 and down by #N$07.
  $7D1D,$02 Set the current attribute to #COLOUR$06.
  $7D1F,$02 Draw tile #N($24), then move right by #N($01), keeping black paper.
  $7D21,$02 Draw tile #N($17), then move right by #N($01), keeping black paper.
  $7D23,$02 Draw tile #N($3A), then move right by #N($01), keeping black paper.
  $7D25,$02 Draw tile #N($24), then move right by #N($01), keeping black paper.
  $7D27,$02 Draw tile #N($17), then move right by #N($01), keeping black paper.
  $7D29,$02 Draw tile #N($24), then move right by #N($01), keeping black paper.
  $7D2B,$01 Load the stored coordinates and return.
N $7D2C #UDGTABLE
. { #LAYOUT$2C,$7D,$02,$0D,$07,$08,$0F,$00,$07,$0C(layout-7d2c) }
. UDGTABLE#
  $7D2C,$03 Move the cursor right by #N$02 and down by #N$02.
  $7D2F,$03 Process the nested layout at #R$7DFD, then return to the base
. coordinates.
  $7D32,$03 Process the nested layout at #R$7D53, then return to the base
. coordinates.
  $7D35,$03 Move the cursor right by #N$03.
  $7D38,$03 Process the nested layout at #R$7D9B, then return to the base
. coordinates.
  $7D3B,$03 Move the cursor right by #N$06.
  $7D3E,$03 Jump to the layout at #R$7DCC.
N $7D41 #UDGTABLE
. { #LAYOUT$41,$7D,$02,$0C,$07,$0A,$0F,$00,$07,$0C(layout-7d41) }
. UDGTABLE#
  $7D41,$03 Move the cursor right by #N$02 and down by #N$02.
  $7D44,$03 Process the nested layout at #R$7DFD, then return to the base
. coordinates.
  $7D47,$03 Process the nested layout at #R$7D53, then return to the base
. coordinates.
  $7D4A,$03 Move the cursor right by #N$09.
  $7D4D,$03 Process the nested layout at #R$7D9B, then return to the base
. coordinates.
  $7D50,$03 Jump to the layout at #R$7DCC.
N $7D53 #UDGTABLE
. { #LAYOUT$53,$7D,$02,$0D,$07,$08,$0C,$00,$06,$0C(layout-7d53) }
. UDGTABLE#
  $7D53,$02 Set the graphic set to #R$EE4D(#N$05).
  $7D55,$02 Set the current attribute to #COLOUR$06.
  $7D57,$03 Move the cursor right by #N$01 and down by #N$01.
  $7D5A,$02 Draw tile #N($08), then move right by #N($01), keeping black paper.
  $7D5C,$02 Start a loop of count #N$06.
  $7D5E,$02 Draw tile #N($09), then move right by #N($01), keeping black paper.
  $7D60,$01 End the current loop.
  $7D61,$02 Draw tile #N($0A), then move left by #N$07 and down by #N($01),
. keeping black paper.
  $7D63,$02 Start a loop of count #N$0B.
  $7D65,$02 Draw tile #N($0B), then move right by #N($07), keeping black paper.
  $7D67,$02 Draw tile #N($0B), then move left by #N$07 and down by #N($01),
. keeping black paper.
  $7D69,$01 End the current loop.
  $7D6A,$01 Load the stored coordinates and return.
N $7D6B #UDGTABLE
. { #LAYOUT$6B,$7D,$05,$10,$0C,$03,$05(layout-7d6b) }
. UDGTABLE#
  $7D6B,$02 Set the current attribute to #COLOUR$06.
N $7D6D #UDGTABLE
. { #LAYOUT$6D,$7D,$05,$10,$0C,$03,$05,$02(layout-7d6d) }
. UDGTABLE#
  $7D6D,$02 Draw tile #N($0C), then move right by #N($01), keeping black paper.
  $7D6F,$02 Draw tile #N($0D), then move right by #N($01), keeping black paper.
  $7D71,$02 Draw tile #N($0E), then move left by #N$02 and down by #N($01),
. keeping black paper.
  $7D73,$02 Start a loop of count #N$03.
  $7D75,$02 Draw tile #N($0F), then move right by #N($01), keeping black paper.
  $7D77,$02 Draw tile #N($24), then move right by #N($01), keeping black paper.
  $7D79,$02 Draw tile #N($10), then move left by #N$02 and down by #N($01),
. keeping black paper.
  $7D7B,$01 End the current loop.
  $7D7C,$02 Draw tile #N($11), then move right by #N($01), keeping black paper.
  $7D7E,$02 Draw tile #N($12), then move right by #N($01), keeping black paper.
  $7D80,$02 Draw tile #N($13), then move right by #N($01), keeping black paper.
  $7D82,$01 Load the stored coordinates and return.
N $7D83 #UDGTABLE
. { #LAYOUT$83,$7D,$05,$10,$0C,$03,$05(layout-7d83) }
. UDGTABLE#
  $7D83,$02 Set the current attribute to #COLOUR$06.
  $7D85,$02 Draw tile #N($0C), then move right by #N($01), keeping black paper.
  $7D87,$02 Draw tile #N($0D), then move right by #N($01), keeping black paper.
  $7D89,$02 Draw tile #N($14), then move left by #N$02 and down by #N($01),
. keeping black paper.
  $7D8B,$02 Start a loop of count #N$03.
  $7D8D,$02 Draw tile #N($0F), then move right by #N($01), keeping black paper.
  $7D8F,$02 Draw tile #N($24), then move right by #N($01), keeping black paper.
  $7D91,$02 Draw tile #N($15), then move left by #N$02 and down by #N($01),
. keeping black paper.
  $7D93,$01 End the current loop.
  $7D94,$02 Draw tile #N($11), then move right by #N($01), keeping black paper.
  $7D96,$02 Draw tile #N($12), then move right by #N($01), keeping black paper.
  $7D98,$02 Draw tile #N($16), then move right by #N($01), keeping black paper.
  $7D9A,$01 Load the stored coordinates and return.
N $7D9B #UDGTABLE
. { #LAYOUT$9B,$7D,$05,$10,$07,$02,$0F,$00,$07,$11(layout-7d9b) }
. UDGTABLE#
  $7D9B,$02 Set the current attribute to #COLOUR$06.
  $7D9D,$02 Draw tile #N($18), then move left by #N$01 and down by #N($01),
. keeping black paper.
  $7D9F,$02 Draw tile #N($19), then move right by #N($01), keeping black paper.
  $7DA1,$02 Draw tile #N($1A), then move left by #N$01 and down by #N($01),
. keeping black paper.
  $7DA3,$02 Draw tile #N($1B), then move right by #N($01), keeping black paper.
  $7DA5,$02 Draw tile #N($1C), then move left by #N$01 and down by #N($01),
. keeping black paper.
  $7DA7,$02 Start a loop of count #N$03.
  $7DA9,$02 Draw tile #N($28), then move right by #N($01), keeping black paper.
  $7DAB,$02 Draw tile #N($1C), then move left by #N$01 and down by #N($01),
. keeping black paper.
  $7DAD,$01 End the current loop.
  $7DAE,$02 Draw tile #N($1D), then move right by #N($01), keeping black paper.
  $7DB0,$02 Draw tile #N($1E), then move left by #N$01 and down by #N($01),
. keeping black paper.
  $7DB2,$02 Draw tile #N($1F), then move right by #N($01), keeping black paper.
  $7DB4,$02 Draw tile #N($20), then move left by #N$01 and down by #N($01),
. keeping black paper.
  $7DB6,$02 Draw tile #N($21), then move right by #N($01), keeping black paper.
  $7DB8,$02 Draw tile #N($22), then move left by #N$01 and down by #N($01),
. keeping black paper.
  $7DBA,$02 Start a loop of count #N$03.
  $7DBC,$02 Draw tile #N($28), then move right by #N($01), keeping black paper.
  $7DBE,$02 Draw tile #N($1C), then move left by #N$01 and down by #N($01),
. keeping black paper.
  $7DC0,$01 End the current loop.
  $7DC1,$02 Draw tile #N($23), then move right by #N($01), keeping black paper.
  $7DC3,$02 Draw tile #N($1C), then move left by #N$01 and down by #N($01),
. keeping black paper.
  $7DC5,$02 Draw tile #N($25), then move right by #N($01), keeping black paper.
  $7DC7,$02 Draw tile #N($26), then move down by #N($01), keeping black paper.
  $7DC9,$02 Draw tile #N($27), then move right by #N($01), keeping black paper.
  $7DCB,$01 Load the stored coordinates and return.
N $7DCC #UDGTABLE
. { #LAYOUT$CC,$7D,$05,$10,$07,$02,$0F,$00,$07,$10(layout-7dcc) }
. UDGTABLE#
  $7DCC,$02 Set the current attribute to yellow ink on black paper, mirrored
. (#N$86).
  $7DCE,$02 Draw tile #N($18), then move down by #N($01), keeping black paper.
  $7DD0,$02 Draw tile #N($1A), then move right by #N($01), keeping black paper.
  $7DD2,$02 Draw tile #N($19), then move left by #N$01 and down by #N($01),
. keeping black paper.
  $7DD4,$02 Draw tile #N($1C), then move right by #N($01), keeping black paper.
  $7DD6,$02 Draw tile #N($1B), then move left by #N$01 and down by #N($01),
. keeping black paper.
  $7DD8,$02 Start a loop of count #N$03.
  $7DDA,$02 Draw tile #N($1C), then move right by #N($01), keeping black paper.
  $7DDC,$02 Draw tile #N($28), then move left by #N$01 and down by #N($01),
. keeping black paper.
  $7DDE,$01 End the current loop.
  $7DDF,$02 Draw tile #N($1E), then move right by #N($01), keeping black paper.
  $7DE1,$02 Draw tile #N($1D), then move left by #N$01 and down by #N($01),
. keeping black paper.
  $7DE3,$02 Draw tile #N($20), then move right by #N($01), keeping black paper.
  $7DE5,$02 Draw tile #N($1F), then move left by #N$01 and down by #N($01),
. keeping black paper.
  $7DE7,$02 Draw tile #N($22), then move right by #N($01), keeping black paper.
  $7DE9,$02 Draw tile #N($21), then move left by #N$01 and down by #N($01),
. keeping black paper.
  $7DEB,$02 Start a loop of count #N$03.
  $7DED,$02 Draw tile #N($1C), then move right by #N($01), keeping black paper.
  $7DEF,$02 Draw tile #N($28), then move left by #N$01 and down by #N($01),
. keeping black paper.
  $7DF1,$01 End the current loop.
  $7DF2,$02 Draw tile #N($1C), then move right by #N($01), keeping black paper.
  $7DF4,$02 Draw tile #N($23), then move left by #N$01 and down by #N($01),
. keeping black paper.
  $7DF6,$02 Draw tile #N($26), then move right by #N($01), keeping black paper.
  $7DF8,$02 Draw tile #N($25), then move left by #N$01 and down by #N($01),
. keeping black paper.
  $7DFA,$02 Draw tile #N($27), then move right by #N($01), keeping black paper.
  $7DFC,$01 Load the stored coordinates and return.
  $7DFD,$02 Start a loop of count #N$0B.
  $7DFF,$03 Draw tile #N$00 in black ink on black paper (#N$00), then move right
. by #N($01), keeping black paper.
  $7E02,$03 Draw tile #N$00 in black ink on black paper (#N$00), then move right
. by #N($01), keeping black paper.
  $7E05,$03 Draw tile #N$00 in black ink on black paper (#N$00), then move right
. by #N($01), keeping black paper.
  $7E08,$03 Draw tile #N$00 in black ink on black paper (#N$00), then move right
. by #N($01), keeping black paper.
  $7E0B,$03 Draw tile #N$00 in black ink on black paper (#N$00), then move right
. by #N($01), keeping black paper.
  $7E0E,$03 Draw tile #N$00 in black ink on black paper (#N$00), then move left
. by #N$05 and down by #N($01), keeping black paper.
  $7E11,$01 End the current loop.
  $7E12,$01 Load the stored coordinates and return.
N $7E13 #UDGTABLE
. { #LAYOUT$13,$7E,$05,$0E,$0C,$04,$02,$04(layout-7e13) }
. UDGTABLE#
  $7E13,$02 Draw tile #N($46), then move right by #N($01), keeping black paper.
  $7E15,$02 Draw tile #N($47), then move left by #N$03 and down by #N($01),
. keeping black paper.
  $7E17,$02 Draw tile #N($46), then move right by #N($01), keeping black paper.
  $7E19,$02 Draw tile #N($48), then move right by #N($01), keeping black paper.
  $7E1B,$02 Draw tile #N($49), then move right by #N($01), keeping black paper.
  $7E1D,$02 Draw tile #N($4A), then move right by #N($01), keeping black paper.
  $7E1F,$01 Load the stored coordinates and return.
N $7E20 #UDGTABLE
. { #LAYOUT$20,$7E,$05,$10,$0C,$04,$02,$87(layout-7e20) }
. UDGTABLE#
  $7E20,$02 Draw tile #N($47), then move right by #N($01), keeping black paper.
  $7E22,$02 Draw tile #N($46), then move left by #N$01 and down by #N($01),
. keeping black paper.
  $7E24,$02 Draw tile #N($4A), then move right by #N($01), keeping black paper.
  $7E26,$02 Draw tile #N($49), then move right by #N($01), keeping black paper.
  $7E28,$02 Draw tile #N($48), then move right by #N($01), keeping black paper.
  $7E2A,$02 Draw tile #N($46), then move right by #N($01), keeping black paper.
  $7E2C,$01 Load the stored coordinates and return.
N $7E2D #UDGTABLE
. { #LAYOUT$2D,$7E,$05,$09,$0B,$17,$04,$00,$0B,$09(layout-7e2d) }
. UDGTABLE#
  $7E2D,$02 Set the graphic set to #R$EE4D(#N$05).
  $7E2F,$02 Set the current attribute to #COLOUR$05.
  $7E31,$02 Draw tile #N($29), then move right by #N($01), keeping black paper.
  $7E33,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7E35,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7E37,$02 Draw tile #N($29), then move right by #N($01), keeping black paper.
  $7E39,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7E3B,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7E3D,$02 Draw tile #N($2A), then move right by #N($01), keeping black paper.
  $7E3F,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7E41,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7E43,$02 Draw tile #N($2B), then move right by #N($01), keeping black paper.
  $7E45,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7E47,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7E49,$02 Draw tile #N($2C), then move right by #N($01), keeping black paper.
  $7E4B,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7E4D,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7E4F,$02 Draw tile #N($2D), then move left by #N$0F and down by #N($01),
. keeping black paper.
  $7E51,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7E53,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7E55,$02 Draw tile #N($29), then move right by #N($01), keeping black paper.
  $7E57,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7E59,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7E5B,$02 Draw tile #N($2E), then move right by #N($01), keeping black paper.
  $7E5D,$02 Draw tile #N($2F), then move right by #N($01), keeping black paper.
  $7E5F,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7E61,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7E63,$02 Draw tile #N($30), then move right by #N($01), keeping black paper.
  $7E65,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7E67,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7E69,$02 Draw tile #N($31), then move right by #N($01), keeping black paper.
  $7E6B,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7E6D,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7E6F,$02 Draw tile #N($2D), then move left by #N$0F and down by #N($01),
. keeping black paper.
  $7E71,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7E73,$02 Draw tile #N($29), then move right by #N($01), keeping black paper.
  $7E75,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7E77,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7E79,$02 Draw tile #N($39), then move right by #N($01), keeping black paper.
  $7E7B,$02 Draw tile #N($32), then move right by #N($01), keeping black paper.
  $7E7D,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7E7F,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7E81,$02 Draw tile #N($33), then move right by #N($01), keeping black paper.
  $7E83,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7E85,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7E87,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7E89,$02 Draw tile #N($34), then move right by #N($01), keeping black paper.
  $7E8B,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7E8D,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7E8F,$02 Draw tile #N($2D), then move left by #N$0F and down by #N($01),
. keeping black paper.
  $7E91,$02 Draw tile #N($29), then move right by #N($01), keeping black paper.
  $7E93,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7E95,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7E97,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7E99,$02 Draw tile #N($35), then move right by #N($01), keeping black paper.
  $7E9B,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7E9D,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7E9F,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7EA1,$02 Draw tile #N($36), then move right by #N($01), keeping black paper.
  $7EA3,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7EA5,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7EA7,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7EA9,$02 Draw tile #N($37), then move right by #N($01), keeping black paper.
  $7EAB,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7EAD,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7EAF,$02 Draw tile #N($2D), then move right by #N($01), keeping black paper.
  $7EB1,$03 Move the cursor up by #N$03.
  $7EB4,$02 Set the current attribute to cyan ink on black paper, mirrored
. (#N$85).
  $7EB6,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7EB8,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7EBA,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7EBC,$02 Draw tile #N($2C), then move right by #N($01), keeping black paper.
  $7EBE,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7EC0,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7EC2,$02 Draw tile #N($2B), then move right by #N($01), keeping black paper.
  $7EC4,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7EC6,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7EC8,$02 Draw tile #N($2A), then move right by #N($01), keeping black paper.
  $7ECA,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7ECC,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7ECE,$02 Draw tile #N($29), then move right by #N($01), keeping black paper.
  $7ED0,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7ED2,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7ED4,$02 Draw tile #N($29), then move left by #N$0F and down by #N($01),
. keeping black paper.
  $7ED6,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7ED8,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7EDA,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7EDC,$02 Draw tile #N($31), then move right by #N($01), keeping black paper.
  $7EDE,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7EE0,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7EE2,$02 Draw tile #N($30), then move right by #N($01), keeping black paper.
  $7EE4,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7EE6,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7EE8,$02 Draw tile #N($2F), then move right by #N($01), keeping black paper.
  $7EEA,$02 Draw tile #N($2E), then move right by #N($01), keeping black paper.
  $7EEC,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7EEE,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7EF0,$02 Draw tile #N($29), then move right by #N($01), keeping black paper.
  $7EF2,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7EF4,$02 Draw tile #N($38), then move left by #N$0F and down by #N($01),
. keeping black paper.
  $7EF6,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7EF8,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7EFA,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7EFC,$02 Draw tile #N($34), then move right by #N($01), keeping black paper.
  $7EFE,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7F00,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7F02,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7F04,$02 Draw tile #N($33), then move right by #N($01), keeping black paper.
  $7F06,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7F08,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7F0A,$02 Draw tile #N($32), then move right by #N($01), keeping black paper.
  $7F0C,$02 Draw tile #N($39), then move right by #N($01), keeping black paper.
  $7F0E,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7F10,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7F12,$02 Draw tile #N($29), then move right by #N($01), keeping black paper.
  $7F14,$02 Draw tile #N($38), then move left by #N$0F and down by #N($01),
. keeping black paper.
  $7F16,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7F18,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7F1A,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7F1C,$02 Draw tile #N($37), then move right by #N($01), keeping black paper.
  $7F1E,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7F20,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7F22,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7F24,$02 Draw tile #N($36), then move right by #N($01), keeping black paper.
  $7F26,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7F28,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7F2A,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7F2C,$02 Draw tile #N($35), then move right by #N($01), keeping black paper.
  $7F2E,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7F30,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7F32,$02 Draw tile #N($38), then move right by #N($01), keeping black paper.
  $7F34,$02 Draw tile #N($29), then move right by #N($01), keeping black paper.
  $7F36,$01 Load the stored coordinates and return.
N $7F37 #UDGTABLE
. { #LAYOUT$37,$7F,$05,$10,$07,$01,$11,$00,$07,$10(layout-7f37) }
. UDGTABLE#
  $7F37,$02 Set the graphic set to #R$EE4D(#N$05).
  $7F39,$02 Start a loop of count #N$0B.
  $7F3B,$03 Draw tile #N$00 in red ink on red paper (#N$12), then move down by
. #N$01.
  $7F3E,$01 End the current loop.
  $7F3F,$02 Start a loop of count #N$0C.
  $7F41,$03 Draw tile #N$0B in yellow ink on black paper (#N$06), then move down
. by #N($01), taking the paper from the background.
  $7F44,$01 End the current loop.
  $7F45,$01 Load the stored coordinates and return.
N $7F46 #UDGTABLE
. { #LAYOUT$46,$7F,$05,$10,$07,$01,$11,$00,$07,$10(layout-7f46) }
. UDGTABLE#
  $7F46,$02 Start a loop of count #N$09.
  $7F48,$03 Draw tile #N$00 in red ink on red paper (#N$12), then move down by
. #N$01.
  $7F4B,$03 Draw tile #N$00 in red ink on red paper (#N$12), then move down by
. #N$01.
  $7F4E,$01 End the current loop.
  $7F4F,$01 Load the stored coordinates and return.
N $7F50 #UDGTABLE
. { #LAYOUT$50,$7F,$06,$10,$0C,$03,$02(layout-7f50) }
. UDGTABLE#
  $7F50,$02 Set the graphic set to #R$FB4D(#N$08).
  $7F52,$02 Set the current attribute to #COLOUR$02.
  $7F54,$02 Draw tile #N($01), then move right by #N($01), taking the paper from
. the background.
  $7F56,$02 Draw tile #N($33), then move right by #N($01), taking the paper from
. the background.
  $7F58,$02 Draw tile #N($34), then move left by #N$02 and down by #N($01),
. taking the paper from the background.
  $7F5A,$02 Draw tile #N($35), then move right by #N($01), taking the paper from
. the background.
  $7F5C,$02 Draw tile #N($36), then move right by #N($01), taking the paper from
. the background.
  $7F5E,$02 Draw tile #N($37), then move right by #N($01), taking the paper from
. the background.
  $7F60,$01 Load the stored coordinates and return.
N $7F61 #UDGTABLE
. { #LAYOUT$61,$7F,$05,$0B,$07,$0C,$11,$00,$07,$0B(layout-7f61) }
. UDGTABLE#
  $7F61,$02 Set the graphic set to #R$EE4D(#N$05).
  $7F63,$02 Set the current attribute to #COLOUR$07.
  $7F65,$03 Move the cursor right by #N$02.
  $7F68,$03 Process the nested layout at #R$7E13, then return to the base
. coordinates.
  $7F6B,$02 Set the current attribute to white ink on black paper, mirrored
. (#N$87).
  $7F6D,$03 Move the cursor right by #N$08.
  $7F70,$03 Process the nested layout at #R$7E20, then return to the base
. coordinates.
  $7F73,$03 Move the cursor right by #N$02 and down by #N$03.
  $7F76,$03 Process the nested layout at #R$7FCB, then return to the base
. coordinates.
  $7F79,$03 Move the cursor down by #N$02.
  $7F7C,$02 Start a loop of count #N$0C.
  $7F7E,$03 Draw tile #N$00 in blue ink on blue paper (#N$09), then move right
. by #N$01.
  $7F81,$01 End the current loop.
  $7F82,$03 Move the cursor left by #N$0C and down by #N$01.
  $7F85,$02 Start a loop of count #N$0C.
  $7F87,$03 Draw tile #N$90 in bright blue ink on yellow paper (#N$71), then
. move right by #N$01.
  $7F8A,$01 End the current loop.
  $7F8B,$03 Move the cursor left by #N$0B and down by #N$01.
  $7F8E,$02 Start a loop of count #N$0B.
  $7F90,$03 Draw tile #N$8D in bright blue ink on yellow paper (#N$71), then
. move right by #N$01.
  $7F93,$03 Draw tile #N$8D in bright blue ink on yellow paper (#N$71), then
. move left by #N$01 and down by #N$01.
  $7F96,$01 End the current loop.
  $7F97,$03 Draw tile #N$8D in bright blue ink on yellow paper (#N$71), then
. move right by #N$01.
  $7F9A,$03 Draw tile #N$8E in bright blue ink on yellow paper (#N$71), then
. move left by #N$01 and down by #N$01.
  $7F9D,$03 Draw tile #N$8E in bright blue ink on yellow paper (#N$71), then
. move right by #N$01.
  $7FA0,$03 Draw tile #N$8F in bright blue ink on black paper (#N$41), then move
. left by #N$01 and down by #N($01), taking the paper from the background.
  $7FA3,$03 Draw tile #N$8F in bright blue ink on black paper (#N$41), then move
. right by #N($01), keeping black paper.
  $7FA6,$03 Move the cursor right by #N$07 and up by #N$0D.
  $7FA9,$02 Start a loop of count #N$0B.
  $7FAB,$03 Draw tile #N$8D in bright blue ink on yellow paper, mirrored
. (#N$F1), then move right by #N$01.
  $7FAE,$03 Draw tile #N$8D in bright blue ink on yellow paper, mirrored
. (#N$F1), then move left by #N$01 and down by #N$01.
  $7FB1,$01 End the current loop.
  $7FB2,$03 Draw tile #N$8E in bright blue ink on yellow paper, mirrored
. (#N$F1), then move right by #N$01.
  $7FB5,$03 Draw tile #N$8D in bright blue ink on yellow paper, mirrored
. (#N$F1), then move left by #N$01 and down by #N$01.
  $7FB8,$03 Draw tile #N$8F in bright blue ink on black paper, mirrored (#N$C1),
. then move right by #N($01), taking the paper from the background.
  $7FBB,$03 Draw tile #N$8E in bright blue ink on yellow paper, mirrored
. (#N$F1), then move down by #N$01.
  $7FBE,$03 Draw tile #N$8F in bright blue ink on black paper, mirrored (#N$C1),
. then move right by #N($01), taking the paper from the background.
  $7FC1,$03 Move the cursor left by #N$08 and up by #N$02.
  $7FC4,$02 Start a loop of count #N$06.
  $7FC6,$03 Draw tile #N$3E in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $7FC9,$01 End the current loop.
  $7FCA,$01 Load the stored coordinates and return.
N $7FCB #UDGTABLE
. { #LAYOUT$CB,$7F,$05,$0D,$07,$08,$0C,$00,$07,$0D(layout-7fcb) }
. UDGTABLE#
  $7FCB,$02 Start a loop of count #N$04.
  $7FCD,$02 Start a loop of count #N$04.
  $7FCF,$03 Draw tile #N$2D in black ink on cyan paper, mirrored (#N$A8), then
. move right by #N$01.
  $7FD2,$03 Draw tile #N$2D in black ink on cyan paper (#N$28), then move left
. by #N$01 and down by #N$01.
  $7FD5,$03 Draw tile #N$3A in black ink on cyan paper, mirrored (#N$A8), then
. move right by #N$01.
  $7FD8,$03 Draw tile #N$3A in black ink on cyan paper (#N$28), then move left
. by #N$01 and down by #N$01.
  $7FDB,$03 Draw tile #N$91 in black ink on cyan paper (#N$28), then move right
. by #N$01.
  $7FDE,$03 Draw tile #N$91 in black ink on cyan paper, mirrored (#N$A8), then
. move left by #N$01 and down by #N$01.
  $7FE1,$01 End the current loop.
  $7FE2,$03 Move the cursor right by #N$02 and up by #N$0C.
  $7FE5,$01 End the current loop.
  $7FE6,$01 Load the stored coordinates and return.

c $7FE7 Clear Autographs
@ $7FE7 label=Clear_Autographs
D $7FE7 Marks all five autographs at #R$7FF4 as not yet collected.
  $7FE7,$03 Point #REGhl at #R$7FF4.
  $7FEA,$02 Set a counter of #N$05 autographs.
N $7FEC Each autograph has a three-byte record, starting with its collected
. flag.
@ $7FEC label=Clear_Autographs_Loop
  $7FEC,$02 Clear the collected flag.
  $7FEE,$03 Move to the next record.
  $7FF1,$02 Loop back to #R$7FEC until all five flags are clear.
  $7FF3,$01 Return.

g $7FF4 Autograph Records
@ $7FF4 label=Autograph_Records
D $7FF4 One record for each autograph, in the order used by *#R$6DAC. Each has a
. collected flag, then the address of the pen data.
B $7FF4,$01 Andrew.
W $7FF5,$02
B $7FF7,$01 Fergie.
W $7FF8,$02
B $7FFA,$01 Diana.
W $7FFB,$02
B $7FFD,$01 Charles.
W $7FFE,$02
B $8000,$01 The Queen.
W $8001,$02

c $8003 Sign Autograph Book
@ $8003 label=Sign_AutographBook
D $8003 Shows the open book with the autographs collected so far, draws the new
. one stroke by stroke, and then returns to the game. The fifth autograph ends
. the game instead.
N $8003 #UDGTABLE { =h The completed autograph book. }
. { #PUSHS #POKES$4000,$00,$1B00;$6D88,$02;$87FC,$00;$87FD,$00,$0B;$8827,$00;$8828,$00#SIM(start=$89A2,stop=$00,sp=$8827)#POKES$6D73,$FC;$6D74,$87#SIM(start=$9394,stop=$00,sp=$8827)#POKES$6DC6,$00;$6DC7,$5B;$6D98,$00#SIM(start=$93CA,stop=$00,sp=$8827)#SIM(start=$9374,stop=$00,sp=$8827)#SIM(start=$9836,stop=$00,sp=$8827)#SIM(start=$94A5,stop=$00,sp=$8827)#POKES$80B5,$00#POKES$8827,$00,$02#SIM(start=$80B7,stop=$00,sp=$8827,ix=$81E3)#POKES$8827,$00,$02#SIM(start=$80B7,stop=$00,sp=$8827,ix=$82AC)#POKES$8827,$00,$02#SIM(start=$80B7,stop=$00,sp=$8827,ix=$8352)#POKES$8827,$00,$02#SIM(start=$80B7,stop=$00,sp=$8827,ix=$8443)#POKES$8827,$00,$02#SIM(start=$80B7,stop=$00,sp=$8827,ix=$84D0)#SCR$02(autograph-book)#POPS }
. UDGTABLE#
  $8003,$05 Write #N$06 to *#R$6DA6, which restores all of Flunky's lives.
  $8008,$03 Stash #REGix and #REGhl on the stack.
  $800B,$04 Add one to the number of autographs collected at *#R$6D99.
N $800F Open the book, which is room #N$00.
  $800F,$04 Point #REGix at the current character.
  $8013,$09 Store the current character's depth and room at *#R$8C45.
  $801C,$07 Write #N$00 to the current character's depth and room.
  $8023,$03 Call #R$809F.
N $8026 Redraw the autographs that were collected earlier.
  $8026,$04 Point #REGiy at #R$7FF4.
  $802A,$02 Set a counter of #N$05 autographs.
N $802C Draw each collected autograph in full, with no delay.
@ $802C label=Sign_AutographBook_Loop
  $802C,$01 Stash the counter on the stack.
  $802D,$06 Jump to #R$803F if this autograph has not been collected.
  $8033,$09 Point #REGix at the pen data (using the stack).
  $803C,$03 Call #R$80B7.
@ $803F label=Sign_AutographBook_Next
  $803F,$05 Move to the next record.
  $8044,$01 Restore the counter from the stack.
  $8045,$02 Loop back to #R$802C until all five records have been checked.
  $8047,$05 Call #R$88C6 to wait for a moment.
N $804C Draw the new autograph.
  $804C,$0F Point #REGiy at the record for the autograph at *#R$6DAC. The index
. counts from #N($01), so the base address is one record before #R$7FF4.
  $805B,$04 Mark the autograph as collected.
  $805F,$09 Point #REGix at the pen data (using the stack).
  $8068,$03 Call #R$80BA.
  $806B,$07 Jump to #R$8086 if this is not the Queen's autograph.
N $8072 The Queen has signed, so the game is complete.
N $8072 #HTML(#AUDIO0(game-complete.wav)(#INCLUDE(GameComplete)))
  $8072,$05 Request sound #N$14 using #R$D899.
  $8077,$03 Call #R$D956 to play it.
  $807A,$03 Call #R$928D.
  $807D,$03 Call #R$8571.
  $8080,$03 Call #R$8916 to reset the game.
  $8083,$03 Jump to #R$8832.
N $8086 Close the book and return to the game.
@ $8086 label=Sign_AutographBook_Close
  $8086,$05 Call #R$88C6 to wait for a while.
  $808B,$0D Restore the current character's depth and room from *#R$8C45.
  $8098,$03 Call #R$809F.
  $809B,$03 Restore #REGhl and #REGix from the stack.
  $809E,$01 Return.

c $809F Draw Current Room
@ $809F label=Draw_CurrentRoom
D $809F Draws the room that holds the current character and copies it to the
. screen.
  $809F,$03 Call #R$9394.
  $80A2,$03 Call #R$93CA.
  $80A5,$03 Call #R$9374.
  $80A8,$03 Call #R$9836.
  $80AB,$03 Call #R$94A5.
  $80AE,$01 Return.

g $80AF Pen Repeat Counter
@ $80AF label=Pen_RepeatCounter
D $80AF Number of times the current loop in the pen data has still to repeat.
B $80AF,$01

g $80B0 Pen Loop Start
@ $80B0 label=Pen_LoopStart
D $80B0 Address of the first stroke of the current loop in the pen data.
W $80B0,$02

g $80B2 Pen Origin
@ $80B2 label=Pen_Origin
D $80B2 Pixel coordinates that pen lifts are measured from: the y-coordinate,
. then the x-coordinate.
W $80B2,$02

g $80B4 Pen Lift Pause
@ $80B4 label=Pen_LiftPause
D $80B4 Length of the pause each time the pen is lifted.
B $80B4,$01

g $80B5 Pen Delay
@ $80B5 label=Pen_Delay
D $80B5 Length of the pause after each pixel. When this is zero the pen draws
. instantly and in silence.
B $80B5,$01

g $80B6 Pen Animation Flag
@ $80B6 label=Pen_AnimationFlag
D $80B6 Set to #N$01 to draw stroke by stroke, or #N$00 to draw instantly.
B $80B6,$01

c $80B7 Draw Autograph
@ $80B7 label=Draw_Autograph_Instantly
D $80B7 Draws one autograph from its pen data, either instantly or, when entered
. at #R$80BA, stroke by stroke.
.
. The pen data starts with the y- and x-coordinates of the origin, and the
. length of the pause for each pen lift. After that, each byte holds two
. instructions, with the high four bits used first:
. #TABLE(default,centre,left)
. { =h Value | =h Action }
. { #N$00 | Nothing }
. { #N$03 | As #N($0E), but also make this the new origin }
. { #N$07 | Start a loop, with the number of repeats in the next byte }
. { #N$0B | Return to the start of the loop while any repeats remain }
. { #N$0C | Pause for the length in the next byte }
. { #N$0D | Set the delay for each pixel to the next byte }
. { #N$0E | Lift the pen and restart at the y- and x-offsets from the origin in
. the next two bytes }
. { #N$0F | Finish (low four bits only) }
. { Others | Move one pixel and draw. Bit #N$00 is right, bit #N$01 is left, bit
. #N$02 is down and bit #N$03 is up }
. TABLE#
R $80B7 IX Address of the pen data
  $80B7,$01 Set #REGa to #N$00 to draw instantly.
  $80B8,$02 Jump to #R$80BC.
N $80BA This entry point draws the autograph stroke by stroke.
R $80BA IX Address of the pen data
@ $80BA label=Draw_Autograph_Animated
  $80BA,$02 Set #REGa to #N$01 to draw stroke by stroke.
N $80BC Both entry points carry on from here.
@ $80BC label=Draw_Autograph
  $80BC,$03 Store the drawing mode at *#R$80B6.
  $80BF,$09 Copy the origin to *#R$80B2.
  $80C8,$04 Move past the origin.
  $80CC,$06 Copy the pen lift pause to *#R$80B4.
N $80D2 Each byte of pen data holds two instructions.
@ $80D2 label=Draw_Autograph_NextByte
  $80D2,$02 Move to the next byte of pen data.
N $80D4 Process the two instructions in this byte.
@ $80D4 label=Draw_Autograph_Loop
  $80D4,$0B Move the high four bits of the pen data into the low four bits of
. #REGa.
  $80DF,$03 Call #R$80EF.
  $80E2,$03 Fetch the same byte of pen data again.
  $80E5,$02,b$01 Keep only bits 0-3.
  $80E7,$03 Return if this is the finish marker (#N$0F).
  $80EA,$03 Call #R$80EF.
  $80ED,$02 Jump to #R$80D2.

c $80EF Process Pen Instruction
@ $80EF label=Process_PenInstruction
D $80EF Carries out one four-bit instruction from the pen data. See #R$80B7 for
. the list. Instructions that take parameters discard the return address and go
. straight back to #R$80D4, so any instruction left in the same byte is skipped.
R $80EF A Instruction
R $80EF HL Pen position (#REGh is the x-coordinate and #REGl is the y-coordinate)
R $80EF IX Address of the current byte of pen data
R $80EF O:HL Updated pen position
  $80EF,$02 Return if there is nothing to do.
  $80F1,$04 Jump to #R$8106 if this is not instruction #N$0D.
N $80F5 Instruction #N$0D: set the pen delay.
  $80F5,$02 Move to the parameter.
  $80F7,$06 Jump to #R$8100 with a delay of zero if *#R$80B6 is not set.
  $80FD,$03 Fetch the new delay.
N $8100 The delay applies to every pixel from now on.
@ $8100 label=Process_PenInstruction_StoreDelay
  $8100,$03 Write the delay to *#R$80B5.
  $8103,$03 Jump to #R$8153.
@ $8106 label=Process_PenInstruction_TestLift
  $8106,$04 Jump to #R$8112 if this is not instruction #N$0E.
N $810A Instruction #N$0E: lift the pen.
  $810A,$02 Move to the parameters.
  $810C,$03 Call #R$8185.
  $810F,$03 Jump to #R$8153.
@ $8112 label=Process_PenInstruction_TestPause
  $8112,$04 Jump to #R$8120 if this is not instruction #N$0C.
N $8116 Instruction #N$0C: pause.
  $8116,$02 Move to the parameter.
  $8118,$03 Fetch the length of the pause.
  $811B,$03 Call #R$8174.
  $811E,$02 Jump to #R$8153.
@ $8120 label=Process_PenInstruction_TestLoopStart
  $8120,$04 Jump to #R$8134 if this is not instruction #N$07.
N $8124 Instruction #N$07: start a loop.
  $8124,$02 Move to the parameter.
  $8126,$06 Copy the number of repeats to *#R$80AF.
  $812C,$02 Move to the first stroke of the loop.
  $812E,$04 Write its address to *#R$80B0.
  $8132,$02 Jump to #R$8155.
@ $8134 label=Process_PenInstruction_TestLoopEnd
  $8134,$04 Jump to #R$8147 if this is not instruction #N$0B.
N $8138 Instruction #N$0B: end a loop.
  $8138,$05 Return if *#R$80AF shows that there are no repeats left.
  $813D,$04 Take one from the number of repeats.
  $8141,$04 Return to the start of the loop at *#R$80B0.
  $8145,$02 Jump to #R$8155.
@ $8147 label=Process_PenInstruction_TestOrigin
  $8147,$04 Jump to #R$8159 if this is not instruction #N$03.
N $814B Instruction #N$03: lift the pen and move the origin.
  $814B,$02 Move to the parameters.
  $814D,$03 Call #R$8185.
  $8150,$03 Write the pen position to *#R$80B2.
N $8153 Carry on from the byte after the parameters.
@ $8153 label=Process_PenInstruction_Advance
  $8153,$02 Move to the next byte of pen data.
N $8155 Returning normally would run the second instruction in the old byte, so
. go straight back to the main loop instead.
@ $8155 label=Process_PenInstruction_Resume
  $8155,$01 Discard the return address.
  $8156,$03 Jump to #R$80D4.
N $8159 Any other value moves the pen by one pixel and draws.
@ $8159 label=Process_PenInstruction_MovePen
  $8159,$05 Move right if bit 0 is set.
N $815E More than one bit can be set, which moves the pen diagonally.
@ $815E label=Process_PenInstruction_TestLeft
  $815E,$05 Move left if bit 1 is set.
@ $8163 label=Process_PenInstruction_TestDown
  $8163,$05 Move down if bit 2 is set.
@ $8168 label=Process_PenInstruction_TestUp
  $8168,$05 Move up if bit 3 is set.
N $816D The pen is now in its new position.
@ $816D label=Process_PenInstruction_Plot
  $816D,$03 Call #R$819B.
  $8170,$04 Fetch the length of the pause from *#R$80B5.
E $80EF Continue on to #R$8174.

c $8174 Pause Pen
@ $8174 label=Pause_Pen
D $8174 Does nothing when the pen is drawing instantly.
R $8174 B Length of the pause
  $8174,$05 Return if *#R$80B5 is zero.
  $8179,$02 Set a counter of #N$0100.
N $817B Each pass of the outer loop waits for #N$0100 turns of this one.
@ $817B label=Pause_Pen_Loop
  $817B,$04 Waste some time.
  $817F,$03 Loop back to #R$817B until the counter is zero.
  $8182,$02 Loop back to #R$8174 until the pause is over.
  $8184,$01 Return.

c $8185 Lift Pen
@ $8185 label=Lift_Pen
D $8185 Pauses, then draws a single pixel at an offset from the origin.
R $8185 IX Address of the y- and x-offsets
R $8185 O:HL New pen position
  $8185,$07 Call #R$8174 with the length of the pause at *#R$80B4.
  $818C,$03 Load #REGhl with the origin at *#R$80B2.
  $818F,$05 Add the y-offset to the y-coordinate.
  $8194,$02 Move to the x-offset.
  $8196,$05 Add the x-offset to the x-coordinate.
N $819B This entry point draws a pixel at the current pen position.
R $819B HL Pen position
@ $819B label=Draw_PenPixel
  $819B,$03 Call #R$81C9 to push the speaker out.
  $819E,$01 Stash the pen position on the stack.
N $819F Convert the pen position to a screen address in #REGde.
  $819F,$01 Fetch the y-coordinate.
  $81A0,$02,b$01 Keep only bits 6-7.
  $81A2,$05 Form the top bits of the address, with bit 6 set for the screen.
  $81A7,$02,b$01 Keep only bits 3-7.
  $81A9,$02 Merge in the low bits of the y-coordinate, and store the high byte.
  $81AB,$05 Rotate the x-coordinate and merge it with the y-coordinate.
  $81B0,$02,b$01 Keep only bits 0-2 and 6-7.
  $81B2,$04 Complete the low byte, and store it.
N $81B6 Draw the pixel.
  $81B6,$01 Fetch the x-coordinate.
  $81B7,$02,b$01 Keep only bits 0-2.
  $81B9,$02 Set a counter to the position in the byte, plus one.
  $81BB,$02 Start with bit 0 set.
N $81BD Turn the pixel position into a mask with a single bit set.
@ $81BD label=Draw_PenPixel_Loop
  $81BD,$03 Rotate the bit right until it reaches the right position.
  $81C0,$04 Merge the pixel with the screen.
  $81C4,$01 Restore the pen position from the stack.
  $81C5,$03 Call #R$81D6 to pull the speaker back in.
  $81C8,$01 Return.

c $81C9 Push Speaker Out
@ $81C9 label=Push_SpeakerOut
D $81C9 With #R$81D6, makes the scratching sound of the pen. Does nothing when
. the pen is drawing instantly.
  $81C9,$05 Return if *#R$80B5 is zero.
  $81CE,$07 Set bit 4 of the border colour at *#R$6DA5 and send it to the port.
  $81D5,$01 Return.

c $81D6 Pull Speaker In
@ $81D6 label=Pull_SpeakerIn
D $81D6 Does nothing when the pen is drawing instantly.
  $81D6,$05 Return if *#R$80B5 is zero.
  $81DB,$07 Reset bit 4 of the border colour at *#R$6DA5 and send it to the
. port.
  $81E2,$01 Return.

b $81E3 Autograph: Andrew
@ $81E3 label=Autograph_Andrew
D $81E3 Andrew's autograph, which ends with a kiss. See #R$80B7 for the format.
N $81E3 #UDGTABLE
. { #AUTOGRAPH$81E3,$04,$04,$0A,$03(autograph-andrew) }
. UDGTABLE#
  $81E3,$02 Origin: #N$20 down and #N$20 across.
  $81E5,$01 Length of the pause for each pen lift.
  $81E6,$02 Set the pen delay to #N$06.
  $81E8,$03 Lift the pen and restart at #N$33 down and #N$23 across.
  $81EB,$08 Draw #N$10 pixels.
  $81F3,$02 Pause for #N$3C.
  $81F5,$09 Draw #N$12 pixels.
  $81FE,$03 Lift the pen and restart at #N$2D down and #N$26 across.
  $8201,$04 Draw #N$08 pixels.
  $8205,$03 Lift the pen and restart at #N$27 down and #N$31 across.
  $8208,$17 Draw #N$2E pixels.
  $821F,$03 Draw #N$01 pixel, then lift the pen and restart at #N$2B down and
. #N$3D across.
  $8222,$0A Draw #N$14 pixels.
  $822C,$03 Lift the pen and restart at #N$24 down and #N$41 across.
  $822F,$09 Draw #N$11 pixels.
  $8238,$03 Lift the pen and restart at #N$25 down and #N$48 across.
  $823B,$06 Draw #N$0C pixels.
  $8241,$03 Draw #N$01 pixel, then lift the pen and restart at #N$27 down and
. #N$44 across.
  $8244,$0B Draw #N$16 pixels.
  $824F,$03 Draw #N$01 pixel, then lift the pen and restart at #N$2B down and
. #N$4A across.
  $8252,$03 Draw #N$06 pixels.
  $8255,$03 Draw #N$01 pixel, then lift the pen and restart at #N$25 down and
. #N$51 across.
  $8258,$06 Draw #N$0C pixels.
  $825E,$03 Lift the pen and restart at #N$25 down and #N$4F across.
  $8261,$03 Draw #N$06 pixels.
  $8264,$03 Lift the pen and restart at #N$2A down and #N$4F across.
  $8267,$03 Draw #N$06 pixels.
  $826A,$03 Lift the pen and restart at #N$30 down and #N$52 across.
  $826D,$03 Draw #N$06 pixels.
  $8270,$03 Lift the pen and restart at #N$26 down and #N$58 across.
  $8273,$0C Draw #N$18 pixels.
  $827F,$02 Pause for #N$3C.
  $8281,$0A Draw #N$14 pixels.
  $828B,$03 Lift the pen and restart at #N$35 down and #N$53 across.
  $828E,$08 Draw #N$10 pixels.
  $8296,$02 Draw #N$01 pixel, then set the pen delay to #N$00.
  $8298,$03 Lift the pen and restart at #N$2F down and #N$66 across.
  $829B,$04 Draw #N$08 pixels.
  $829F,$03 Draw #N$01 pixel, then lift the pen and restart at #N$31 down and
. #N$68 across.
  $82A2,$09 Draw #N$12 pixels.
  $82AB,$01 Finish.

b $82AC Autograph: Fergie
@ $82AC label=Autograph_Fergie
D $82AC Fergie's autograph, which ends with a kiss. See #R$80B7 for the format.
N $82AC #UDGTABLE
. { #AUTOGRAPH$82AC,$03,$08,$0A,$05(autograph-fergie) }
. UDGTABLE#
  $82AC,$02 Origin: #N$48 down and #N$18 across.
  $82AE,$01 Length of the pause for each pen lift.
  $82AF,$02 Set the pen delay to #N$03.
  $82B1,$03 Lift the pen and restart at #N$4B down and #N$1D across.
  $82B4,$16 Draw #N$2C pixels.
  $82CA,$03 Draw #N$01 pixel, then lift the pen and restart at #N$4B down and
. #N$1F across.
  $82CD,$08 Draw #N$10 pixels.
  $82D5,$03 Lift the pen and restart at #N$5D down and #N$2A across.
  $82D8,$21 Draw #N$41 pixels.
  $82F9,$02 Set the pen delay to #N$00.
  $82FB,$03 Lift the pen and restart at #N$57 down and #N$43 across.
  $82FE,$02 Set the pen delay to #N$03.
  $8300,$12 Draw #N$24 pixels.
  $8312,$03 Draw #N$01 pixel, then lift the pen and restart at #N$53 down and
. #N$4D across.
  $8315,$13 Draw #N$25 pixels.
  $8328,$03 Draw #N$01 pixel, then lift the pen and restart at #N$57 down and
. #N$1C across.
  $832B,$17 Draw #N$2E pixels.
  $8342,$03 Draw #N$01 pixel, then lift the pen and restart at #N$4F down and
. #N$4F across.
  $8345,$03 Draw #N$01 pixel, then lift the pen and restart at #N$59 down and
. #N$5D across.
  $8348,$03 Draw #N$06 pixels.
  $834B,$03 Lift the pen and restart at #N$5E down and #N$5C across.
  $834E,$03 Draw #N$06 pixels.
  $8351,$01 Draw #N$01 pixel, then finish.

b $8352 Autograph: The Queen
@ $8352 label=Autograph_Queen
D $8352 The royal cypher in a box, with "smart, eh?" written below it. See
. #R$80B7 for the format.
N $8352 #UDGTABLE
. { #AUTOGRAPH$8352,$12,$09,$0C,$09(autograph-queen) }
. UDGTABLE#
  $8352,$02 Origin: #N$50 down and #N$90 across.
  $8354,$01 Length of the pause for each pen lift.
  $8355,$02 Set the pen delay to #N$0A.
  $8357,$03 Lift the pen and restart at #N$55 down and #N$A9 across.
  $835A,$03 Draw #N$06 pixels.
  $835D,$02 Draw #N$01 pixel, then start a loop with #N$07 repeats.
  $835F,$03 Draw #N$06 pixels.
  $8362,$01 Return to #R$835F while any repeats remain, then draw #N$01 pixel.
  $8363,$02 Draw #N$04 pixels.
  $8365,$02 Draw #N$01 pixel, then start a loop with #N$0E repeats.
  $8367,$03 Draw #N$06 pixels.
  $836A,$01 Return to #R$8367 while any repeats remain, then draw #N$01 pixel.
  $836B,$03 Draw #N$06 pixels.
  $836E,$02 Start a loop with #N$06 repeats.
  $8370,$03 Draw #N$06 pixels.
  $8373,$01 Return to #R$8370 while any repeats remain, then draw #N$01 pixel.
  $8374,$02 Draw #N$04 pixels.
  $8376,$03 Draw #N$01 pixel, then lift the pen and restart at #N$5F down and
. #N$9B across.
  $8379,$02 Start a loop with #N$03 repeats.
  $837B,$01 Draw #N$02 pixels.
  $837C,$01 Return to #R$837B while any repeats remain, then draw #N$01 pixel.
  $837D,$04 Draw #N$08 pixels.
  $8381,$03 Lift the pen and restart at #N$50 down and #N$B1 across.
  $8384,$03 Draw #N$06 pixels.
  $8387,$02 Start a loop with #N$0D repeats.
  $8389,$03 Draw #N$06 pixels.
  $838C,$01 Return to #R$8389 while any repeats remain, then draw #N$01 pixel.
  $838D,$06 Draw #N$0C pixels.
  $8393,$03 Draw #N$01 pixel, then lift the pen and restart at #N$50 down and
. #N$B4 across.
  $8396,$02 Start a loop with #N$06 repeats.
  $8398,$03 Draw #N$06 pixels.
  $839B,$01 Return to #R$8398 while any repeats remain, then draw #N$01 pixel.
  $839C,$0D Draw #N$1A pixels.
  $83A9,$02 Start a loop with #N$02 repeats.
  $83AB,$04 Draw #N$08 pixels.
  $83AF,$01 Return to #R$83AB while any repeats remain, then draw #N$01 pixel.
  $83B0,$0D Draw #N$1A pixels.
  $83BD,$02 Start a loop with #N$04 repeats.
  $83BF,$03 Draw #N$06 pixels.
  $83C2,$03 Return to #R$83BF while any repeats remain, then lift the pen and
. restart at #N$63 down and #N$BF across.
  $83C5,$02 Start a loop with #N$06 repeats.
  $83C7,$03 Draw #N$06 pixels.
  $83CA,$01 Return to #R$83C7 while any repeats remain, then draw #N$01 pixel.
  $83CB,$03 Draw #N$06 pixels.
  $83CE,$03 Draw #N$01 pixel, then lift the pen and restart at #N$5C down and
. #N$AA across.
  $83D1,$05 Draw #N$0A pixels.
  $83D6,$03 Lift the pen and restart at #N$5C down and #N$AE across.
  $83D9,$05 Draw #N$0A pixels.
  $83DE,$02 Pause for #N$C8.
  $83E0,$03 Lift the pen and restart at #N$4D down and #N$93 across.
  $83E3,$02 Start a loop with #N$39 repeats.
  $83E5,$01 Draw #N$01 pixel, then return to #R$83E5 while any repeats remain.
  $83E6,$02 Start a loop with #N$26 repeats.
  $83E8,$01 Draw #N$01 pixel, then return to #R$83E8 while any repeats remain.
  $83E9,$02 Start a loop with #N$39 repeats.
  $83EB,$01 Draw #N$01 pixel, then return to #R$83EB while any repeats remain.
  $83EC,$02 Start a loop with #N$26 repeats.
  $83EE,$01 Draw #N$01 pixel, then return to #R$83EE while any repeats remain.
  $83EF,$02 Pause for #N$C8.
  $83F1,$02 Set the pen delay to #N$05.
  $83F3,$03 Lift the pen and restart at #N$8C down and #N$B9 across, and make
. this the new origin.
  $83F6,$04 Draw #N$07 pixels.
  $83FA,$03 Draw #N$01 pixel, then lift the pen and restart at #N$88 down and
. #N$BE across.
  $83FD,$1F Draw #N$3E pixels.
  $841C,$03 Draw #N$01 pixel, then lift the pen and restart at #N$83 down and
. #N$DB across.
  $841F,$0A Draw #N$14 pixels.
  $8429,$02 Draw #N$01 pixel, then start a loop with #N$08 repeats.
  $842B,$01 Draw #N$01 pixel, then return to #R$842B while any repeats remain.
  $842C,$05 Draw #N$0A pixels.
  $8431,$03 Lift the pen and restart at #N$7C down and #N$E8 across.
  $8434,$03 Draw #N$06 pixels.
  $8437,$03 Lift the pen and restart at #N$81 down and #N$E9 across.
  $843A,$03 Draw #N$01 pixel, then lift the pen and restart at #N$87 down and
. #N$DA across.
  $843D,$01 Draw #N$02 pixels.
  $843E,$03 Lift the pen and restart at #N$82 down and #N$D4 across.
  $8441,$01 Draw #N$02 pixels.
  $8442,$01 Finish.

b $8443 Autograph: Charles
@ $8443 label=Autograph_Charles
D $8443 Charles's autograph. See #R$80B7 for the format.
N $8443 #UDGTABLE
. { #AUTOGRAPH$8443,$02,$0D,$10,$08(autograph-charles) }
. UDGTABLE#
  $8443,$02 Origin: #N$88 down and #N$24 across.
  $8445,$01 Length of the pause for each pen lift.
  $8446,$02 Set the pen delay to #N$03.
  $8448,$06 Draw #N$0C pixels.
  $844E,$02 Draw #N$01 pixel, then start a loop with #N$05 repeats.
  $8450,$01 Draw #N$02 pixels.
  $8451,$01 Return to #R$8450 while any repeats remain, then draw #N$01 pixel.
  $8452,$03 Draw #N$06 pixels.
  $8455,$02 Start a loop with #N$06 repeats.
  $8457,$01 Draw #N$01 pixel, then return to #R$8457 while any repeats remain.
  $8458,$01 Draw #N$02 pixels.
  $8459,$02 Start a loop with #N$04 repeats.
  $845B,$01 Draw #N$02 pixels.
  $845C,$01 Return to #R$845B while any repeats remain, then draw #N$01 pixel.
  $845D,$02 Draw #N$01 pixel, then start a loop with #N$0A repeats.
  $845F,$01 Draw #N$01 pixel, then return to #R$845F while any repeats remain.
  $8460,$02 Draw #N$04 pixels.
  $8462,$02 Start a loop with #N$09 repeats.
  $8464,$01 Draw #N$02 pixels.
  $8465,$02 Return to #R$8464 while any repeats remain, then start a loop with
. #N$07 repeats.
  $8467,$01 Draw #N$02 pixels.
  $8468,$01 Draw #N$01 pixel, then return to #R$8467 while any repeats remain.
  $8469,$02 Draw #N$01 pixel, then start a loop with #N$12 repeats.
  $846B,$01 Draw #N$01 pixel, then return to #R$846B while any repeats remain.
  $846C,$07 Draw #N$0E pixels.
  $8473,$02 Draw #N$01 pixel, then start a loop with #N$06 repeats.
  $8475,$01 Draw #N$01 pixel, then return to #R$8475 while any repeats remain.
  $8476,$1C Draw #N$38 pixels.
  $8492,$02 Draw #N$01 pixel, then start a loop with #N$05 repeats.
  $8494,$01 Draw #N$01 pixel, then return to #R$8494 while any repeats remain.
  $8495,$03 Draw #N$06 pixels.
  $8498,$02 Start a loop with #N$04 repeats.
  $849A,$01 Draw #N$02 pixels.
  $849B,$01 Draw #N$01 pixel, then return to #R$849A while any repeats remain.
  $849C,$01 Draw #N$02 pixels.
  $849D,$02 Start a loop with #N$07 repeats.
  $849F,$01 Draw #N$01 pixel, then return to #R$849F while any repeats remain.
  $84A0,$02 Draw #N$01 pixel, then start a loop with #N$0A repeats.
  $84A2,$01 Draw #N$01 pixel, then return to #R$84A2 while any repeats remain.
  $84A3,$02 Draw #N$01 pixel, then start a loop with #N$03 repeats.
  $84A5,$01 Draw #N$02 pixels.
  $84A6,$01 Return to #R$84A5 while any repeats remain, then draw #N$01 pixel.
  $84A7,$02 Draw #N$04 pixels.
  $84A9,$02 Draw #N$01 pixel, then start a loop with #N$05 repeats.
  $84AB,$01 Draw #N$01 pixel, then return to #R$84AB while any repeats remain.
  $84AC,$0D Draw #N$1A pixels.
  $84B9,$02 Set the pen delay to #N$02.
  $84BB,$02 Start a loop with #N$1E repeats.
  $84BD,$01 Draw #N$01 pixel, then return to #R$84BD while any repeats remain.
  $84BE,$01 Draw #N$02 pixels.
  $84BF,$02 Draw #N$01 pixel, then start a loop with #N$0B repeats.
  $84C1,$01 Draw #N$02 pixels.
  $84C2,$01 Draw #N$01 pixel, then return to #R$84C1 while any repeats remain.
  $84C3,$02 Draw #N$01 pixel, then start a loop with #N$14 repeats.
  $84C5,$01 Draw #N$01 pixel, then return to #R$84C5 while any repeats remain.
  $84C6,$01 Draw #N$02 pixels.
  $84C7,$02 Start a loop with #N$04 repeats.
  $84C9,$01 Draw #N$02 pixels.
  $84CA,$01 Draw #N$01 pixel, then return to #R$84C9 while any repeats remain.
  $84CB,$04 Draw #N$08 pixels.
  $84CF,$01 Draw #N$01 pixel, then finish.

b $84D0 Autograph: Diana
@ $84D0 label=Autograph_Diana
D $84D0 Diana signs "di" inside the first letter of Charles's autograph. See
. #R$80B7 for the format.
N $84D0 #UDGTABLE
. { #AUTOGRAPH$84D0,$02,$12,$02,$01(autograph-diana) }
. UDGTABLE#
  $84D0,$02 Origin: #N$92 down and #N$18 across.
  $84D2,$01 Length of the pause for each pen lift.
  $84D3,$02 Set the pen delay to #N$07.
  $84D5,$06 Draw #N$0C pixels.
  $84DB,$02 Draw #N$01 pixel, then pause for #N$FF.
  $84DD,$02 Pause for #N$FF.
  $84DF,$03 Lift the pen and restart at #N$91 down and #N$1B across.
  $84E2,$03 Lift the pen and restart at #N$93 down and #N$1B across.
  $84E5,$01 Draw #N$02 pixels.
  $84E6,$02 Pause for #N$FF.
  $84E8,$02 Pause for #N$FF.
  $84EA,$03 Lift the pen and restart at #N$97 down and #N$17 across.
  $84ED,$02 Draw #N$04 pixels.
  $84EF,$01 Draw #N$01 pixel, then finish.

b $84F0 Graphic Layout: Open Book
@ $84F0 label=GraphicLayout_OpenBook
D $84F0 The open book shown in room #N$00 on levels #N$02 to #N$04.
N $84F0 #UDGTABLE
. { #LAYOUT$F0,$84,$05,$08,$07,$18,$11,$00,$07,$09(layout-84f0) }
. UDGTABLE#
  $84F0,$03 Process the nested layout at #R$8517, then return to the base
. coordinates.
  $84F3,$02 Set the graphic set to #R$F44D(#N$06).
  $84F5,$03 Process the nested layout at #R$8529, then return to the base
. coordinates.
  $84F8,$03 Process the nested layout at #R$8542, then return to the base
. coordinates.
  $84FB,$03 Process the nested layout at #R$855E, then return to the base
. coordinates.
  $84FE,$03 Move the cursor right by #N$0E.
  $8501,$02 Start a loop of count #N$13.
  $8503,$03 Draw tile #N$3A in blue ink on yellow paper (#N$31), then move right
. by #N$01.
  $8506,$03 Draw tile #N$00 in yellow ink on yellow paper (#N$36), then move
. left by #N$01 and down by #N$01.
  $8509,$01 End the current loop.
  $850A,$03 Draw tile #N$37 in yellow ink on black paper (#N$06), then move
. right by #N($01), keeping black paper.
  $850D,$03 Draw tile #N$37 in yellow ink on black paper, mirrored (#N$86), then
. move left by #N$01 and down by #N($01), keeping black paper.
  $8510,$03 Draw tile #N$38 in red ink on black paper (#N$02), then move right
. by #N($01), keeping black paper.
  $8513,$03 Draw tile #N$38 in red ink on black paper, mirrored (#N$82), then
. move right by #N($01), keeping black paper.
  $8516,$01 Load the stored coordinates and return.
N $8517 #UDGTABLE
. { #LAYOUT$17,$85,$05,$09,$07,$17,$11,$00,$07,$08(layout-8517) }
. UDGTABLE#
  $8517,$02 Set the graphic set to #R$EE4D(#N$05).
  $8519,$03 Move the cursor right by #N$01.
  $851C,$02 Start a loop of count #N$13.
  $851E,$02 Start a loop of count #N$1C.
  $8520,$03 Draw tile #N$24 in black ink on white paper (#N$38), then move right
. by #N$01.
  $8523,$01 End the current loop.
  $8524,$03 Move the cursor left by #N$1C and down by #N$01.
  $8527,$01 End the current loop.
  $8528,$01 Load the stored coordinates and return.
N $8529 #UDGTABLE
. { #LAYOUT$29,$85,$06,$10,$07,$02,$11,$00,$07,$11(layout-8529) }
. UDGTABLE#
  $8529,$03 Draw tile #N$32 in yellow ink on black paper (#N$06), then move left
. by #N$01 and down by #N($01), taking the paper from the background.
  $852C,$02 Start a loop of count #N$12.
  $852E,$03 Draw tile #N$31 in red ink on black paper (#N$02), then move right
. by #N($01), keeping black paper.
  $8531,$03 Draw tile #N$33 in yellow ink on black paper (#N$06), then move left
. by #N$01 and down by #N($01), keeping black paper.
  $8534,$01 End the current loop.
  $8535,$03 Draw tile #N$31 in red ink on black paper (#N$02), then move right
. by #N($01), keeping black paper.
  $8538,$03 Draw tile #N$35 in yellow ink on black paper (#N$06), then move left
. by #N$01 and down by #N($01), keeping black paper.
  $853B,$03 Draw tile #N$34 in red ink on black paper (#N$02), then move right
. by #N($01), taking the paper from the background.
  $853E,$03 Draw tile #N$39 in red ink on black paper (#N$02), then move right
. by #N($01), keeping black paper.
  $8541,$01 Load the stored coordinates and return.
  $8542,$03 Move the cursor right by #N$1D.
  $8545,$03 Draw tile #N$32 in yellow ink on black paper, mirrored (#N$86), then
. move down by #N($01), taking the paper from the background.
  $8548,$02 Start a loop of count #N$12.
  $854A,$03 Draw tile #N$33 in yellow ink on black paper, mirrored (#N$86), then
. move right by #N($01), keeping black paper.
  $854D,$03 Draw tile #N$31 in red ink on black paper, mirrored (#N$82), then
. move left by #N$01 and down by #N($01), keeping black paper.
  $8550,$01 End the current loop.
  $8551,$03 Draw tile #N$35 in yellow ink on black paper, mirrored (#N$86), then
. move right by #N($01), keeping black paper.
  $8554,$03 Draw tile #N$31 in red ink on black paper, mirrored (#N$82), then
. move left by #N$01 and down by #N($01), keeping black paper.
  $8557,$03 Draw tile #N$39 in red ink on black paper (#N$02), then move right
. by #N($01), taking the paper from the background.
  $855A,$03 Draw tile #N$34 in red ink on black paper, mirrored (#N$82), then
. move right by #N($01), taking the paper from the background.
  $855D,$01 Load the stored coordinates and return.
  $855E,$03 Move the cursor right by #N$01 and down by #N$13.
  $8561,$02 Start a loop of count #N$1C.
  $8563,$03 Draw tile #N$36 in yellow ink on black paper (#N$06), then move
. right by #N($01), keeping black paper.
  $8566,$01 End the current loop.
  $8567,$03 Move the cursor left by #N$1C and down by #N$01.
  $856A,$02 Start a loop of count #N$1C.
  $856C,$03 Draw tile #N$39 in red ink on black paper (#N$02), then move right
. by #N($01), taking the paper from the background.
  $856F,$01 End the current loop.
  $8570,$01 Load the stored coordinates and return.

c $8571 Wipe Room
@ $8571 label=Wipe_Room
D $8571 Clears the picture of the room in a spiral, working in from the edges.
  $8571,$03 Call #R$9394.
  $8574,$05 Load #REGhl with the position of the top edge of the room.
  $8579,$06 Point #REGde at the column of the left-hand edge of the room, in the
. top row of the attribute buffer.
  $857F,$02 Set a counter for doubling the row number five times.
N $8581 Each row of the attribute buffer is #N$20 bytes long, so multiply the
. row number by #N$20.
@ $8581 label=Wipe_Room_FindRow_Loop
  $8581,$01 Double the row offset.
  $8582,$02 Decrease the counter by one and loop back to #R$8581 until the
. multiplication is complete.
  $8584,$01 Add the row offset, to find the attribute buffer address of the
. top-left corner of the room.
  $8585,$03 Load #REGa with the current text attribute.
  $8588,$03 Each row of the attribute buffer uses #N($0020,$04,$04) bytes.
  $858B,$02 No cells have been cleared yet on this turn of the spiral.
N $858D Cells that are still part of the picture have bit #N$06 of their
. attribute set.
@ $858D label=Wipe_Room_Right_Loop
  $858D,$03 Call #R$85DA.
N $8590 Clear cells to the right until reaching one that has been cleared
. already, or the edge of the screen.
@ $8590 label=Wipe_Room_Right
  $8590,$01 Move right by one cell.
  $8591,$01 Find which column this is.
  $8592,$02,b$01 Keep only bits 0-4.
  $8594,$03 Jump to #R$859B if this is past the edge of the screen.
  $8597,$04 Jump to #R$858D if this cell hasn't been cleared.
N $859B The top edge is finished, so turn the corner.
@ $859B label=Wipe_Room_TurnDown
  $859B,$01 Move back by one cell.
  $859C,$02 Jump to #R$85A1.
@ $859E label=Wipe_Room_Down_Loop
  $859E,$03 Call #R$85DA.
N $85A1 Clear cells down the right-hand side.
@ $85A1 label=Wipe_Room_Down
  $85A1,$01 Move down by one cell.
  $85A2,$05 Jump to #R$85AB if this is past the bottom of the screen.
  $85A7,$04 Jump to #R$859E if this cell hasn't been cleared.
N $85AB The right-hand side is finished, so turn the corner.
@ $85AB label=Wipe_Room_TurnLeft
  $85AB,$03 Move back up by one cell.
  $85AE,$02 Jump to #R$85B3.
@ $85B0 label=Wipe_Room_Left_Loop
  $85B0,$03 Call #R$85DA.
N $85B3 Clear cells to the left along the bottom.
@ $85B3 label=Wipe_Room_Left
  $85B3,$01 Move left by one cell.
  $85B4,$01 Find which column this is.
  $85B5,$02,b$01 Keep only bits 0-4.
  $85B7,$04 Jump to #R$85BF if this is past the edge of the screen.
  $85BB,$04 Jump to #R$85B0 if this cell hasn't been cleared.
N $85BF The bottom edge is finished, so turn the corner.
@ $85BF label=Wipe_Room_TurnUp
  $85BF,$01 Move back by one cell.
  $85C0,$02 Jump to #R$85C5.
@ $85C2 label=Wipe_Room_Up_Loop
  $85C2,$03 Call #R$85DA.
N $85C5 Clear cells up the left-hand side.
@ $85C5 label=Wipe_Room_Up
  $85C5,$03 Move up by one cell.
  $85C8,$05 Jump to #R$85D1 if this is past the top of the screen.
  $85CD,$04 Jump to #R$85C2 if this cell hasn't been cleared.
N $85D1 That is one full turn of the spiral. The room is clear once a turn finds
. nothing left to do.
@ $85D1 label=Wipe_Room_TestFinished
  $85D1,$01 Move back down by one cell.
  $85D2,$03 Return if this turn of the spiral didn't clear anything.
  $85D5,$02 Start the next turn.
  $85D7,$03 Jump to #R$8590.

c $85DA Clear Cell
@ $85DA label=Clear_Cell
D $85DA Clears one cell for #R$8571, and then pauses for a moment.
R $85DA HL Attribute buffer address of the cell
R $85DA O:C Set to #N$01 to show that a cell has been cleared
  $85DA,$02 Show that a cell has been cleared.
  $85DC,$02 Set the cell to #COLOUR($09), which hides it.
  $85DE,$02 Stash #REGaf and #REGbc on the stack.
  $85E0,$02 Count down from about #N$0200.
N $85E2 This delay is what makes the spiral slow enough to see.
@ $85E2 label=Clear_Cell_Loop
  $85E2,$01 Decrease the counter by one.
  $85E3,$04 Jump to #R$85E2 until the counter is zero.
  $85E7,$02 Restore #REGbc and #REGaf from the stack.
  $85E9,$01 Return.

g $85EA Selected Language
@ $85EA label=SelectedLanguage
D $85EA #TABLE(default,centre,centre)
. { =h Byte | =h Language }
. { #N$80 | German }
. { #N$40 | Spanish }
. { #N$20 | French }
. { #N$10 | Italian }
. { #N$08 | English }
. TABLE#
N $85EA Bit #N$02 is also set when the joystick is in use.
B $85EA,$01

g $85EB Selected Menu Option
@ $85EB label=SelectedMenuOption
D $85EB One bit is set for the selected option. #R$9188 moves it along.
B $85EB,$01

c $85EC Use Menu Option
@ $85EC label=UseMenuOption
D $85EC Carries out the option in #R$85EB when Flunky presses the button in the
. menu room.
E $85EC Continue on to #R$8679.
N $85EC #HTML(#AUDIO0(menu-option.wav)(#INCLUDE(MenuOption)))
  $85EC,$08 Play sound #N$15 using #R$D899 and #R$D956.
  $85F4,$03 Point #REGhl at the current settings at #R$85EA.
  $85F7,$04 Load #REGa with the selected option, and store a copy in #REGe.
  $85FB,$02,b$01 Keep only bits 3-7.
  $85FD,$02 Jump to #R$8608 if it isn't one of the languages.
  $85FF,$01 Keep the new language in #REGe.
  $8600,$01 Load #REGa with the current settings.
  $8601,$02,b$01 Keep only bits 0-2.
  $8603,$02 Merge in the new language, and save the settings.
  $8605,$03 Jump to #R$8679.
N $8608 The "ABORT" option wipes the room and starts again.
@ $8608 label=UseMenuOption_Abort
  $8608,$05 Jump to #R$861E if the option isn't "ABORT" (bit 1).
N $860D #HTML(#AUDIO0(room-wipe.wav)(#INCLUDE(RoomWipe)))
  $860D,$08 Play sound #N$03 using #R$D899 and #R$D956.
  $8615,$03 Call #R$8571.
  $8618,$03 Call #R$8916.
  $861B,$03 Jump to #R$8832 to start a new game.
N $861E The "NEW KEYS" option lets the player choose each of the five controls.
@ $861E label=UseMenuOption_NewKeys
  $861E,$04 Jump to #R$8666 if the option isn't "NEW KEYS" (bit 0).
  $8622,$04 Stop using the joystick.
  $8626,$02 Show that "+JOYSTICK" isn't selected.
  $8628,$03 Point #REGhl at #R$D9B6.
  $862B,$02 There are #N$05 keys to clear.
N $862D Forget all of the current keys.
@ $862D label=UseMenuOption_ClearKeys_Loop
  $862D,$02 Clear one key.
  $862F,$01 Move on to the next key.
  $8630,$02 Decrease the key counter by one and loop back to #R$862D until all
. of them are clear.
  $8632,$03 Call #R$8679.
  $8635,$04 Point #REGix at #R$D9B6.
N $8639 Wait for the player to let go of the keys, so that the last press isn't
. taken as the first choice.
@ $8639 label=UseMenuOption_WaitForRelease
  $8639,$06 Jump to #R$8639 until #R$D9BB finds that no keys are being pressed.
  $863F,$02 There are #N$05 keys to choose.
N $8641 Ask for each control in turn.
@ $8641 label=UseMenuOption_ChooseKeys_Loop
  $8641,$01 Stash the key counter on the stack.
  $8642,$04 Show a question mark for this key.
  $8646,$03 Call #R$8679.
N $8649 A key can only be used for one control.
@ $8649 label=UseMenuOption_WaitForKey
  $8649,$06 Jump to #R$8649 until #R$D9BB finds a key that is being pressed.
  $864F,$03 Point #REGhl at #R$D9B6.
  $8652,$02 There are #N$05 keys to compare.
N $8654 Compare the key with all five controls.
@ $8654 label=UseMenuOption_CompareKeys_Loop
  $8654,$03 Jump to #R$8649 if this key has been chosen already.
  $8657,$01 Move on to the next key.
  $8658,$02 Decrease the counter by one and loop back to #R$8654 until all of
. them have been compared.
  $865A,$03 Store the new key.
  $865D,$02 Move on to the next control.
  $865F,$01 Restore the key counter from the stack.
  $8660,$02 Decrease the key counter by one and loop back to #R$8641 until all
. of them have been chosen.
  $8662,$03 Call #R$8679.
  $8665,$01 Return.
N $8666 The joystick is only used if its port reads as zero #N$0100 times in a
. row, because random values mean that there isn't one.
@ $8666 label=UseMenuOption_Joystick
  $8666,$05 Return if the joystick is already in use.
  $866B,$01 Set a counter of #N$0100.
N $866C Keep reading the port to make sure that it stays at zero.
@ $866C label=UseMenuOption_Joystick_Loop
  $866C,$02 Read the Kempston joystick port.
  $866E,$02 Return if it isn't zero.
  $8670,$02 Decrease the counter by one and loop back to #R$866C until the port
. has been read #N$0100 times.
  $8672,$05 Start using the joystick.
  $8677,$02 Show that "+JOYSTICK" is selected.

c $8679 Print Menu Items
@ $8679 label=PrintMenuItems
D $8679 Prints the whole menu: the options, the two scores, an arrow next to the
. selected option, and the keys.
  $8679,$03 Stash #REGix and #REGhl on the stack.
  $867C,$03 Call #R$874C.
  $867F,$04 Point #REGix at the print positions at #R$87E0.
  $8683,$04 Point #REGiy at the text at #R$8785.
  $8687,$04 Load #REGe with the current settings, which have one bit for each
. option.
N $868B The settings are shifted along by one bit for each option, so the carry
. flag shows whether it is switched on.
@ $868B label=PrintMenuItems_Loop
  $868B,$04 Jump to #R$8693 if this option is switched on.
  $868F,$02 Use #INK$0D for the text.
  $8691,$02 Jump to #R$8695.
N $8693 Options that are switched on stand out in a different colour.
@ $8693 label=PrintMenuItems_Active
  $8693,$02 Use #INK$0E for the text.
N $8695 Print the text at its place on the screen.
@ $8695 label=PrintMenuItems_Print
  $8695,$08 Load #REGhl with the print position.
  $869D,$02 Move on to the next position.
  $869F,$01 Stash the settings on the stack.
  $86A0,$03 Call #R$DAD5.
  $86A3,$01 Restore the settings from the stack.
  $86A4,$02 Move past the terminator.
  $86A6,$07 Jump to #R$86BB if this is the end of the text (#N$5D).
  $86AD,$04 Jump to #R$868B if this isn't the marker for the arrows (#N$78).
  $86B1,$02 Move past the marker.
  $86B3,$06 Print from the arrows at #R$8753(#N$875D) instead of the ROM font.
  $86B9,$02 Jump to #R$868B.
N $86BB The menu text is finished, so go back to the ROM font for the numbers.
@ $86BB label=PrintTotalHiScoreValues
  $86BB,$03 Call #R$874C.
  $86BE,$03 Point #REGhl at the print position #N$59BB (attribute buffer).
  $86C1,$04 Point #REGiy at the digits of the score at #R$6DE0.
N $86C5 Print the "TOTAL" and "HiSCORE" values.
  $86C5,$02 There are #N$02 values to print.
N $86C7 Print the score first, and then the high score.
@ $86C7 label=PrintTotalHiScoreValues_Loop
  $86C7,$01 Stash the counter on the stack.
  $86C8,$05 Print the digits with attribute #N$47 using #R$DAD5.
  $86CD,$02 Move on to the digits of the high score.
  $86CF,$04 Move down to the next print position.
  $86D3,$01 Restore the counter from the stack.
  $86D4,$02 Decrease the counter by one and loop back to #R$86C7 until both have
. been printed.
N $86D6 Draw an arrow next to the selected option, and blanks next to the
. others.
  $86D6,$06 Print from the arrows at #R$8753(#N$875D) instead of the ROM font.
  $86DC,$04 Point #REGix at the print positions at #R$87E0.
  $86E0,$04 Point #REGiy at #R$85EB.
  $86E4,$02 There are #N$08 options.
N $86E6 The arrow goes two cells to the left of the option.
@ $86E6 label=PrintMenuArrow_Loop
  $86E6,$01 Stash the option counter on the stack.
  $86E7,$08 Load #REGhl with the print position of the option.
  $86EF,$02 Move on to the next position.
  $86F1,$02 Move left by two cells.
  $86F3,$02 Set the high byte of the character to #N$00.
  $86F5,$06 Jump to #R$8701 if this is the selected option. All eight rotations
. put the byte back as it was.
  $86FB,$04 Print a blank (#N$04) with attribute #N$09.
  $86FF,$02 Jump to #R$8704.
N $8701 This is the selected option.
@ $8701 label=PrintMenuArrow_Selected
  $8701,$03 Print an arrow (#N$00) with attribute #N$4F.
N $8704 Print either the arrow or the blank.
@ $8704 label=PrintMenuArrow_Print
  $8704,$03 Write the attribute to #R$6D96.
  $8707,$03 Call #R$DAE9.
  $870A,$01 Restore the option counter from the stack.
  $870B,$02 Decrease the option counter by one and loop back to #R$86E6 until
. all of them have been done.
N $870D Print the keys.
  $870D,$03 Call #R$874C.
  $8710,$04 Point #REGix at the print positions at #R$8753.
  $8714,$04 Point #REGiy at #R$D9B6.
  $8718,$02 There are #N$05 keys.
N $871A Each key is shown next to the control that it is for.
@ $871A label=PrintMenuKeys_Loop
  $871A,$01 Stash the key counter on the stack.
  $871B,$08 Load #REGhl with the print position.
  $8723,$02 Move on to the next position.
  $8725,$08 Load #REGde with the key.
  $872D,$04 Jump to #R$8735 if it isn't a question mark.
  $8731,$02 Use a flashing attribute (#N$F8), because the player has to choose
. this key.
  $8733,$02 Jump to #R$8737.
N $8735 This key has been chosen already.
@ $8735 label=PrintMenuKeys_Chosen
  $8735,$02 Use #INK$0E for the key.
N $8737 Print the key, or the question mark.
@ $8737 label=PrintMenuKeys_Print
  $8737,$03 Write the attribute to #R$6D96.
  $873A,$03 Call #R$DAE9.
  $873D,$01 Restore the key counter from the stack.
  $873E,$02 Decrease the key counter by one and loop back to #R$871A until all
. of them have been printed.
N $8740 #HTML(#AUDIO0(polo-ball-bounce.wav)(#INCLUDE(PoloBallBounce)))
  $8740,$08 Play sound #N$08 using #R$D899 and #R$D956.
  $8748,$03 Restore #REGhl and #REGix from the stack.
  $874B,$01 Return.

c $874C Restore Default Font
@ $874C label=RestoreDefaultFont
D $874C Makes #R$DAE9 use the font in the ROM again.
  $874C,$06 Write #N$3C00 (#SKOOLKID$3D00(CHARSET) minus #N$0100) to
. *#R$DAF1(#N$DAF2).
  $8752,$01 Return.

b $8753 Menu Key Positions
@ $8753 label=MenuKeyPositions
D $8753 Where the keys are printed in the menu, followed by the arrows for the
. menu.
W $8753,$0A,$02 Attribute buffer address.
  $875D,$28,$08 #UDG(#PC)

t $8785 Menu Text
@ $8785 label=MenuText
D $8785 The options in the menu, and the places to print them.
  $8785,$08 "#STR#(#PC),$0C,($b==$24)".
B $878D,$01 Terminator.
  $878E,$05 "#STR#(#PC),$0C,($b==$24)".
B $8793,$01 Terminator.
  $8794,$09 "#STR#(#PC),$0C,($b==$24)".
B $879D,$01 Terminator.
  $879E,$07 "#STR#(#PC),$0C,($b==$24)".
B $87A5,$01 Terminator.
  $87A6,$08 "#STR#(#PC),$0C,($b==$24)".
B $87AE,$01 Terminator.
  $87AF,$08 "#STR#(#PC),$0C,($b==$24)".
B $87B7,$01 Terminator.
  $87B8,$07 "#STR#(#PC),$0C,($b==$24)".
B $87BF,$01 Terminator.
  $87C0,$07 "#STR#(#PC),$0C,($b==$24)".
B $87C7,$01 Terminator.
  $87C8,$05 "#STR#(#PC),$0C,($b==$24)".
B $87CD,$01 Terminator.
  $87CE,$07 "#STR#(#PC),$0C,($b==$24)".
B $87D5,$01 Terminator.
B $87D6,$0A
N $87E0 Where each piece of the menu text is printed: the eight options, the
. "TOTAL" and "HiSCORE" headings, and then the four arrows for the keys.
@ $87E0 label=MenuPrintPositions
W $87E0,$1C,$02 Attribute buffer print positions.
  $87FC,$19

b $8815 Stack Space
@ $8815 label=StackSpace
D $8815 Space for the machine stack, which starts at #R$8815(#N$8829) and
. grows downwards.
  $8815,$16

c $882B Game Start
@ $882B label=GameStart
D $882B Sets up the game, and then runs the main loop. Each time round, this
. moves everything on the current level, draws the room and plays any sound.
E $882B View the equivalent code in;
. #LIST
. { #TRAPDOOR$AAB3 }
. LIST#
  $882B,$03 Read the frame counter at *#SKOOLKID$5C78(FRAMES).
  $882E,$03 Use it to seed the random numbers at *#R$9557.
  $8831,$01 Disable interrupts.
N $8832 Every new game after the first one starts from here.
@ $8832 label=Start_NewGame
  $8832,$03 Reset the stack pointer to #R$8815(#N$8829).
N $8835 Save the starting positions, and set up the first level.
  $8835,$03 Call #R$88DA.
  $8838,$03 Call #R$89A2.
  $883B,$04 Set the border to blue.
  $883F,$03 Call #R$9394.
  $8842,$03 Call #R$93CA.
  $8845,$03 Call #R$8679.
N $8848 This is the start of the main loop. These happen on every level.
@ $8848 label=Main_Loop
  $8848,$03 Call #R$89C0.
  $884B,$03 Call #R$89D3.
  $884E,$03 Call #R$DA24.
  $8851,$03 Call #R$A68E.
  $8854,$03 Call #R$8C47.
  $8857,$07 Jump to #R$8861 if *#R$6D88 is not equal to #N$01.
N $885E Move everything that is only on level #N$01.
  $885E,$03 Call #R$A430.
N $8861 Move everything that is only on level #N$02.
@ $8861 label=Main_Loop_LevelTwo
  $8861,$07 Jump to #R$887D if *#R$6D88 is not equal to #N$02.
  $8868,$03 Call #R$B8B6.
  $886B,$03 Call #R$B571.
  $886E,$03 Call #R$B785.
  $8871,$03 Call #R$B7BD.
  $8874,$03 Call #R$B9EB.
  $8877,$03 Call #R$BA7D.
  $887A,$03 Call #R$9216.
N $887D Move everything that is only on level #N$03.
@ $887D label=Main_Loop_LevelThree
  $887D,$07 Jump to #R$888D if *#R$6D88 is not equal to #N$03.
  $8884,$03 Call #R$C126.
  $8887,$03 Call #R$C98E.
  $888A,$03 Call #R$C427.
N $888D Move everything that is only on level #N$04.
@ $888D label=Main_Loop_LevelFour
  $888D,$07 Jump to #R$88A0 if *#R$6D88 is not equal to #N$04.
  $8894,$03 Call #R$CF69.
  $8897,$03 Call #R$D2B7.
  $889A,$03 Call #R$D6A8.
  $889D,$03 Call #R$D4BE.
N $88A0 Draw the room, copy it to the screen and play any sound.
@ $88A0 label=Main_Loop_DrawRoom
  $88A0,$03 Call #R$9394.
  $88A3,$03 Call #R$9374.
  $88A6,$03 Call #R$9836.
  $88A9,$03 Call #R$94A5.
  $88AC,$03 Call #R$D956.
N $88AF Swap the two display buffers over, so that the next picture can be
. compared with this one.
  $88AF,$03 Point #REGhl at #R$5B00.
  $88B2,$03 Point #REGde at #R$6400.
  $88B5,$03 Fetch the flag for which buffer is the primary one from *#R$6D98.
  $88B8,$02,b$01 Flip bit 0.
  $88BA,$03 Save the flag for next time.
  $88BD,$02 Jump to #R$88C0 if the first buffer is now the primary one.
  $88BF,$01 Use the second buffer instead.
N $88C0 #REGhl holds the address of the buffer to draw into next.
@ $88C0 label=Main_Loop_SetPrimaryBuffer
  $88C0,$03 Write the address of the primary buffer to *#R$6DC6.
  $88C3,$03 Jump to #R$8848.

c $88C6 Pause Game
@ $88C6 label=Pause_Game
D $88C6 Waits for a while, without doing anything else.
R $88C6 B Length of the pause
  $88C6,$01 Stash the length on the stack.
  $88C7,$02 Start a counter with a high byte of #N$80.
N $88C9 This delay runs once for each unit of the length.
@ $88C9 label=Pause_Game_Loop
  $88C9,$01 Decrease the counter by one.
  $88CA,$04 Jump to #R$88C9 until the counter is zero.
  $88CE,$01 Restore the length from the stack.
  $88CF,$02 Decrease the length by one and loop back to #R$88C6 until it is
. zero.
  $88D1,$01 Return.

w $88D2 Table: Complex State Data
@ $88D2 label=Table_ComplexStateData
D $88D2 Address of the complex state data for each level.
  $88D2,$08,$02

c $88DA Save Entities
@ $88DA label=Save_Entities
D $88DA Copies the state data for everything that can change during the game to
. the buffer at #R$E09C, so that a new game can start from the same place.
E $88DA View the equivalent code in;
. #LIST
. { #TRAPDOOR$AFA9 }
. LIST#
  $88DA,$04 Point #REGiy at the addresses at #R$88D2.
  $88DE,$03 Point #REGde at #R$E09C.
  $88E1,$02 There are #N$04 levels.
N $88E3 Work through the entities on each level.
@ $88E3 label=Save_Entities_Level_Loop
  $88E3,$01 Stash the level counter on the stack.
  $88E4,$06 Load #REGhl with the address of the complex entities for the level.
  $88EA,$04 Move on to the next address.
  $88EE,$04 Jump to #R$8912 if there is no address.
  $88F2,$03 Copy the address to #REGix (using the stack).
N $88F5 Only save the entities that have bit #N$07 of their second set of flags
. set.
@ $88F5 label=Save_Entities_Entity_Loop
  $88F5,$07 Jump to #R$8912 if this is the end of the entities (#N$FF).
  $88FC,$03 Load #REGa with the second set of flags.
  $88FF,$02,b$01 Keep only bit 7.
  $8901,$02 Jump to #R$890B if this entity never changes.
  $8903,$08 Copy the #N($000C,$04,$04) bytes for the entity to the buffer.
@ $890B label=Save_Entities_Next
  $890B,$05 Move on to the next entity.
  $8910,$02 Jump to #R$88F5.
@ $8912 label=Save_Entities_NextLevel
  $8912,$01 Restore the level counter from the stack.
  $8913,$02 Decrease the level counter by one and loop back to #R$88E3 until all
. of them have been saved.
  $8915,$01 Return.

c $8916 Reset Game
@ $8916 label=Reset_Game
D $8916 Puts everything back to the way it is at the start of a game.
E $8916 View the equivalent code in;
. #LIST
. { #TRAPDOOR$AB31 }
. LIST#
  $8916,$03 Call #R$8A27.
  $8919,$03 Call #R$92B5.
N $891C Copy the state data back from the buffer that #R$88DA filled.
  $891C,$04 Point #REGiy at the addresses at #R$88D2.
  $8920,$03 Point #REGhl at the buffer at #R$E09C.
  $8923,$02 There are #N$04 levels.
N $8925 Work through the entities on each level, in the same order that they
. were saved.
@ $8925 label=Reset_Game_Level_Loop
  $8925,$01 Stash the level counter on the stack.
  $8926,$06 Load #REGde with the address of the complex entities for the level.
  $892C,$04 Move on to the next address.
  $8930,$04 Jump to #R$8954 if there is no address.
  $8934,$03 Copy the address to #REGix (using the stack).
N $8937 Bit #N$07 of the second set of flags shows which entities were saved.
@ $8937 label=Reset_Game_Entity_Loop
  $8937,$07 Jump to #R$8954 if this is the end of the entities (#N$FF).
  $893E,$03 Load #REGa with the second set of flags.
  $8941,$02,b$01 Keep only bit 7.
  $8943,$02 Jump to #R$894D if this entity never changes.
  $8945,$08 Copy the #N($000C,$04,$04) bytes for the entity from the buffer.
@ $894D label=Reset_Game_Next
  $894D,$05 Move on to the next entity.
  $8952,$02 Jump to #R$8937.
@ $8954 label=Reset_Game_NextLevel
  $8954,$01 Restore the level counter from the stack.
  $8955,$02 Decrease the level counter by one and loop back to #R$8925 until all
. of them have been restored.
N $8957 Clear the variables from #R$6D65 up to #R$6DDD.
  $8957,$0A Find the number of bytes to clear.
  $8961,$03 Point #REGhl at #R$6D65.
N $8964 This clears everything that is only used during a game.
@ $8964 label=Reset_Game_ClearVariables_Loop
  $8964,$01 Clear one byte.
  $8965,$01 Move on to the next byte.
  $8966,$02 Decrease the counter by one and loop back to #R$8964 until all of
. them are clear.
  $8968,$05 Start on level #N$01.
  $896D,$07 Put the autograph book (#N$02) and the matches (#N$01) in the first
. two pockets at #R$6DB9.
  $8974,$05 Use blue ink on blue paper (#N$09) as the current text attribute.
  $8979,$05 Start with #N$06 lives.
  $897E,$06 Set the timer to zero using #R$9279(#N$9284).
  $8984,$03 Point #REGhl at the bounce data pointers at #R$6DB3.
  $8987,$03 Point #REGde at the beginning of the bounce data at #R$D29D.
  $898A,$02 There are #N$03 polo balls.
N $898C Start all three polo balls at the beginning of the bounce data.
@ $898C label=Reset_Game_PoloBalls_Loop
  $898C,$03 Write the bounce data address for this polo ball.
  $898F,$01 Move on to the next polo ball.
  $8990,$02 Decrease the counter by one and loop back to #R$898C until all three
. have been reset.
  $8992,$03 Call #R$7FE7.
  $8995,$06 Switch Diana to the script at #R$D48E.
  $899B,$06 Switch the wig to the script at #R$D63A.
  $89A1,$01 Return.

c $89A2 Set Up Level
@ $89A2 label=SetUp_Level
D $89A2 Copies the #N($0016,$04,$04) bytes of addresses for the current level to
. the variables that start at #R$6D6D.
  $89A2,$03 Start one entry before the table at #R$6DEF.
  $89A5,$03 Each entry uses #N($0016,$04,$04) bytes.
  $89A8,$03 Load #REGa with the level.
N $89AB Find the entry for this level.
@ $89AB label=SetUp_Level_Loop
  $89AB,$01 Move on to the next entry.
  $89AC,$03 Decrease the level by one and loop back to #R$89AB until it is zero.
  $89AF,$05 Copy the entry to #R$6D6D.
N $89B4 Clear the script loops.
  $89B4,$02 There are #N$09 bytes to clear.
  $89B6,$03 Point #REGhl at #R$6DCE.
N $89B9 A script can't still be in a loop from the last level.
@ $89B9 label=SetUp_Level_ClearLoops_Loop
  $89B9,$02 Clear one byte.
  $89BB,$01 Move on to the next byte.
  $89BC,$02 Decrease the counter by one and loop back to #R$89B9 until all of
. them are clear.
  $89BE,$01 Return.

c $89BF Do Nothing
@ $89BF label=Script_DoNothing
D $89BF Script instruction #N$40: returns without changing the layout or the
. script pointer. None of the scripts use this.
  $89BF,$01 Return.

c $89C0 Update Message Timer
@ $89C0 label=Update_MessageTimer
D $89C0 Removes the message from the screen after it has been there for long
. enough.
  $89C0,$05 Return if there is no message at the moment.
  $89C5,$04 Decrease the time left for the message by one.
  $89C9,$01 Return if there is still some time left.
  $89CA,$03 Call #R$DA6D.
  $89CD,$01 Return.

c $89CE Cancel Message Timer
@ $89CE label=Cancel_MessageTimer
D $89CE Forgets about the current message, because the room is about to be drawn
. again.
  $89CE,$04 Write #N$00 to *#R$6D8B.
  $89D2,$01 Return.

c $89D3 Update Timer
@ $89D3 label=Update_Timer
D $89D3 Counts down the time left for a task, once in every six goes.
  $89D3,$06 Return if the timer isn't running.
  $89D9,$08 Jump to #R$8A01 if there is no time left.
  $89E1,$04 Add one to the delay at *#R$6DDB.
  $89E5,$04 Jump to #R$89F1 if it hasn't reached #N$06.
N $89E9 See #POKE(infinite_time_(alt),Infinite Time (alt)).
  $89E9,$04 Decrease the time left by one.
  $89ED,$03 Call #R$9259.
  $89F0,$01 Set the delay back to #N$00.
@ $89F1 label=Update_Timer_SaveDelay
  $89F1,$03 Save the delay.
  $89F4,$01 Return.

c $89F5 Lose Life
@ $89F5 label=Lose_Life
D $89F5 Takes one life away, and ends the game if there are none left.
E $89F5 Continue on to #R$89FD.
N $89F5 See #POKE(infinite_lives,Infinite Lives).
N $89F5 See #POKE(infinite_lives_(alt),Infinite Lives (alt)).
  $89F5,$07 Decrease the number of lives by one.
  $89FC,$01 Return if there are any left.

c $89FD End Game
@ $89FD label=End_Game
D $89FD Prints the last message, and then starts a new game. #R$89FD is for when
. Flunky has run out of lives, and #R$8A01 is for when the time is up.
  $89FD,$02 Use message #N$0A ("A lifeless Flunky").
  $89FF,$02 Jump to #R$8A03.
N $8A01 Flunky has run out of time.
@ $8A01 label=End_Game_TimeUp
  $8A01,$02 Use message #N$02 ("Time up, Flunky").
N $8A03 Wipe the room, and then show the message for a while.
@ $8A03 label=End_Game_Message
  $8A03,$01 Stash the message on the stack.
N $8A04 #HTML(#AUDIO0(room-wipe.wav)(#INCLUDE(RoomWipe)))
  $8A04,$08 Play sound #N$03 using #R$D899 and #R$D956.
  $8A0C,$03 Call #R$8571.
  $8A0F,$01 Restore the message from the stack.
  $8A10,$09 Print the message at #N$5960 (attribute buffer) using #R$DA88.
  $8A19,$03 Call #R$92B5.
  $8A1C,$05 Wait for a while using #R$88C6.
  $8A21,$03 Call #R$8916.
  $8A24,$03 Jump to #R$8832 to start a new game.

c $8A27 Clear Attributes
@ $8A27 label=Clear_Attributes
D $8A27 Fills the screen with blue ink on blue paper, which hides everything.
  $8A27,$0D Write #N$09 to all of the attributes, from #N$5800 (attribute
. buffer) onwards.
  $8A34,$01 Return.

g $8A35 Script Position: Flunky
@ $8A35 label=ScriptPosition_Flunky
D $8A35 The next word of Flunky's script to process.
W $8A35,$02

b $8A37 Script Data: Flunky
@ $8A37 label=ScriptData_Flunky
D $8A37 Flunky's actions, chosen by #R$8C47 from the controls and from whatever
. he is touching. See #R$9C2C for the instructions.
N $8A37 Press the button that selects a menu option.
W $8A37,$02 Set the busy flag.
W $8A39,$02 Show the layout at #R$753E.
W $8A3B,$02 Show the layout at #R$753E.
W $8A3D,$02 Show the layout at #R$753E.
W $8A3F,$02 Carry out the selected menu option.
W $8A41,$02 Show the layout at #R$753E.
W $8A43,$04,$04 Jump to #R$8A7F.
N $8A47 Stand still, facing into the screen.
W $8A47,$02 Show the layout at #R$6ECD.
W $8A49,$04,$04 Jump to #R$8A47.
N $8A4D Turn to face into the screen.
W $8A4D,$02 Set the busy flag.
W $8A4F,$02 Hold any object on the right.
W $8A51,$02 Show the layout at #R$75C1.
W $8A53,$02 Face into the screen.
W $8A55,$02 Hold any object behind.
W $8A57,$02 Clear the busy flag.
W $8A59,$02 Show the layout at #R$6ECD.
N $8A5B Stand facing into the screen for a moment, and then turn around.
W $8A5B,$02 Face into the screen.
W $8A5D,$02 Hold any object behind.
W $8A5F,$02 Set the direction to none.
W $8A61,$02 Clear the busy flag.
W $8A63,$02 Show the layout at #R$6ECD.
W $8A65,$02 Show the layout at #R$6ECD.
W $8A67,$02 Show the layout at #R$6ECD.
W $8A69,$02 Show the layout at #R$6ECD.
W $8A6B,$02 Show the layout at #R$6ECD.
W $8A6D,$02 Show the layout at #R$6ECD.
W $8A6F,$02 Show the layout at #R$6ECD.
W $8A71,$02 Show the layout at #R$6ECD.
N $8A73 Turn to face out of the screen.
W $8A73,$02 Set the busy flag.
W $8A75,$02 Show the layout at #R$6EE5.
W $8A77,$02 Hold any object on the left.
W $8A79,$02 Show the layout at #R$7410.
W $8A7B,$02 Hold any object in front.
W $8A7D,$02 Show the layout at #R$71EA.
N $8A7F Stand still, facing out of the screen.
W $8A7F,$02 Clear the busy flag.
W $8A81,$02 Set the direction to none.
W $8A83,$02 Stop facing into the screen.
W $8A85,$02 Stop ducking.
W $8A87,$02 Hold any object in front.
N $8A89 Keep standing, facing out of the screen.
W $8A89,$02 Show the layout at #R$71B8.
W $8A8B,$04,$04 Jump to #R$8A89.
N $8A8F Walk to the right.
W $8A8F,$02 Set the direction to right.
W $8A91,$02 Stop facing into the screen.
W $8A93,$02 Hold any object on the right.
N $8A95 Keep walking to the right.
W $8A95,$02 Show the layout at #R$7547.
W $8A97,$02 Move right.
W $8A99,$04,$04 Jump to #R$8A95.
N $8A9D Walk to the left.
W $8A9D,$02 Set the direction to left.
W $8A9F,$02 Stop facing into the screen.
W $8AA1,$02 Hold any object on the left.
N $8AA3 Keep walking to the left.
W $8AA3,$02 Show the layout at #R$7396.
W $8AA5,$02 Move left.
W $8AA7,$04,$04 Jump to #R$8AA3.
N $8AAB Open a door at the back of the room and go through it.
W $8AAB,$02 Set the busy flag.
W $8AAD,$02 Set the direction to into the screen.
W $8AAF,$02 Face into the screen.
W $8AB1,$02 Hold any object behind.
W $8AB3,$02 Show the door half open, with a sound.
W $8AB5,$02 Show the layout at #R$6F0B.
W $8AB7,$02 Show the door fully open, with a sound.
W $8AB9,$02 Show the layout at #R$6F17.
W $8ABB,$02 Show the door closed.
W $8ABD,$02 Move one step into the screen.
W $8ABF,$02 Set the busy flag.
W $8AC1,$02 Show the door half open, with a sound.
W $8AC3,$02 Show the layout at #R$6ED9.
W $8AC5,$02 Show the layout at #R$6EE5.
W $8AC7,$02 Show the door closed, with a sound.
W $8AC9,$02 Clear the busy flag.
W $8ACB,$02 Show the layout at #R$6ECD.
N $8ACD Walk into the screen.
W $8ACD,$02 Set the direction to into the screen.
W $8ACF,$02 Face into the screen.
W $8AD1,$02 Hold any object behind.
N $8AD3 Keep walking into the screen.
W $8AD3,$02 Show the layout at #R$6F0B.
W $8AD5,$02 Show the layout at #R$6F17.
W $8AD7,$02 Move one step into the screen.
W $8AD9,$02 Clear the busy flag.
W $8ADB,$02 Show the layout at #R$6ED9.
W $8ADD,$02 Show the layout at #R$6EE5.
W $8ADF,$02 Show the layout at #R$6EF1.
W $8AE1,$02 Move one step into the screen.
W $8AE3,$02 Show the layout at #R$6EFF.
W $8AE5,$04,$04 Jump to #R$8AD3.
N $8AE9 Open a door at the front of the room and go through it.
W $8AE9,$02 Set the busy flag.
W $8AEB,$02 Set the direction to out of the screen.
W $8AED,$02 Stop facing into the screen.
W $8AEF,$02 Hold any object in front.
W $8AF1,$02 Show the door half open, with a sound.
W $8AF3,$02 Show the layout at #R$71EA.
W $8AF5,$02 Show the layout at #R$71F6.
W $8AF7,$02 Show the door closed.
W $8AF9,$02 Move one step out of the screen.
W $8AFB,$02 Set the busy flag.
W $8AFD,$02 Show the door fully open, with a sound.
W $8AFF,$02 Show the layout at #R$7202.
W $8B01,$02 Show the layout at #R$71C4.
W $8B03,$02 Show the door half open, with a sound.
W $8B05,$02 Show the layout at #R$71D0.
W $8B07,$02 Show the door closed, with a sound.
W $8B09,$02 Clear the busy flag.
W $8B0B,$02 Show the layout at #R$71B8.
N $8B0D Walk out of the screen.
W $8B0D,$02 Set the direction to out of the screen.
W $8B0F,$02 Hold any object in front.
N $8B11 Keep walking out of the screen.
W $8B11,$02 Show the layout at #R$71F6.
W $8B13,$02 Move one step out of the screen.
W $8B15,$02 Show the layout at #R$7202.
W $8B17,$02 Show the layout at #R$71C4.
W $8B19,$02 Show the layout at #R$71D0.
W $8B1B,$02 Move one step out of the screen.
W $8B1D,$02 Show the layout at #R$71DC.
W $8B1F,$02 Show the layout at #R$71EA.
W $8B21,$04,$04 Jump to #R$8B11.
N $8B25 Pull the lever that moves to the next menu option.
W $8B25,$02 Set the busy flag.
W $8B27,$02 Set the direction to into the screen.
W $8B29,$02 Show the layout at #R$6F25.
W $8B2B,$02 Show the layout at #R$6F25.
W $8B2D,$02 Pull the lever down to move to the next menu option.
W $8B2F,$02 Show the layout at #R$6F2E.
W $8B31,$02 Show the layout at #R$6F2E.
W $8B33,$02 Return the lever to its upper position.
W $8B35,$02 Clear the busy flag.
W $8B37,$02 Show the layout at #R$6F25.
N $8B39 Pull the lever that raises the portcullis.
W $8B39,$02 Set the busy flag.
W $8B3B,$02 Set the direction to into the screen.
W $8B3D,$02 Show the layout at #R$6F25.
W $8B3F,$02 Show the layout at #R$6F25.
W $8B41,$02 Pull the lever down to raise the portcullis.
W $8B43,$02 Show the layout at #R$6F2E.
W $8B45,$02 Show the layout at #R$6F2E.
W $8B47,$02 Return the lever to its upper position.
W $8B49,$02 Clear the busy flag.
W $8B4B,$02 Show the layout at #R$6F25.
W $8B4D,$04,$04 Jump to #R$8B39.
N $8B51 Pull the skeleton that raises the portcullis.
W $8B51,$02 Set the busy flag.
W $8B53,$02 Set the direction to into the screen.
W $8B55,$02 Show the layout at #R$6F37.
W $8B57,$02 Pull the skeleton down to raise the portcullis.
W $8B59,$02 Show the layout at #R$6F42.
W $8B5B,$02 Let the skeleton spring back up.
W $8B5D,$02 Clear the busy flag.
W $8B5F,$02 Show the layout at #R$6F37.
W $8B61,$04,$04 Jump to #R$8B51.
N $8B65 Pick up an object from the floor, facing out of the screen.
W $8B65,$02 Set the busy flag.
W $8B67,$02 Duck.
W $8B69,$02 Show the layout at #R$7140.
W $8B6B,$02 Show the layout at #R$7140.
W $8B6D,$02 Pick up the object.
W $8B6F,$04,$04 Jump to #R$8A7F.
N $8B73 Pick up an object from higher up, facing out of the screen.
W $8B73,$02 Set the busy flag.
W $8B75,$02 Show the layout at #R$71A6.
W $8B77,$02 Show the layout at #R$7194.
W $8B79,$02 Show the layout at #R$71A6.
W $8B7B,$02 Pick up the object.
W $8B7D,$04,$04 Jump to #R$8A7F.
N $8B81 Pick up an object from the floor, facing into the screen.
W $8B81,$02 Set the busy flag.
W $8B83,$02 Show the layout at #R$6E8E.
W $8B85,$02 Show the layout at #R$6E8E.
W $8B87,$02 Pick up the object.
W $8B89,$04,$04 Jump to #R$8A5B.
N $8B8D Pick up an object from high up, facing into the screen.
W $8B8D,$02 Set the busy flag.
W $8B8F,$02 Show the layout at #R$6F2E.
W $8B91,$02 Show the layout at #R$6F2E.
W $8B93,$02 Show the layout at #R$6F42.
W $8B95,$02 Pick up the object.
W $8B97,$04,$04 Jump to #R$8A5B.
N $8B9B Pick up an object from a surface, facing into the screen.
W $8B9B,$02 Set the busy flag.
W $8B9D,$02 Show the layout at #R$6F2E.
W $8B9F,$02 Show the layout at #R$6F25.
W $8BA1,$02 Show the layout at #R$6F37.
W $8BA3,$02 Show the layout at #R$6F42.
W $8BA5,$02 Pick up the object.
W $8BA7,$04,$04 Jump to #R$8A5B.
N $8BAB Drop a lit bomb into the tin of paint.
W $8BAB,$02 Set the busy flag.
W $8BAD,$02 Set the direction to none.
W $8BAF,$02 Hold any object in front.
W $8BB1,$02 Show the layout at #R$71B8.
W $8BB3,$02 Drop the bomb into the tin of paint.
W $8BB5,$02 Show the layout at #R$7140.
W $8BB7,$02 Show the layout at #R$7140.
W $8BB9,$04,$04 Jump to #R$8A7F.
N $8BBD Put down an object, facing out of the screen.
W $8BBD,$02 Set the busy flag.
W $8BBF,$02 Set the direction to none.
W $8BC1,$02 Hold any object in front.
W $8BC3,$02 Show the layout at #R$71B8.
W $8BC5,$02 Duck.
W $8BC7,$02 Put down the object.
W $8BC9,$02 Show the layout at #R$7140.
W $8BCB,$02 Show the layout at #R$7140.
W $8BCD,$04,$04 Jump to #R$8A7F.
N $8BD1 Put down an object, facing into the screen.
W $8BD1,$02 Set the busy flag.
W $8BD3,$02 Put down the object, further back.
W $8BD5,$02 Show the layout at #R$6E8E.
W $8BD7,$02 Show the layout at #R$6E8E.
W $8BD9,$04,$04 Jump to #R$8A5B.
N $8BDD Put an object on a low surface, facing into the screen.
W $8BDD,$02 Set the busy flag.
W $8BDF,$02 Hold any object behind.
W $8BE1,$02 Show the layout at #R$6ECD.
W $8BE3,$02 Put the object on the surface.
W $8BE5,$02 Show the layout at #R$6ECD.
W $8BE7,$04,$04 Jump to #R$8A5B.
N $8BEB Put an object on a high surface, facing into the screen.
W $8BEB,$02 Set the busy flag.
W $8BED,$02 Hold any object behind.
W $8BEF,$02 Show the layout at #R$6ECD.
W $8BF1,$02 Put the object on the surface.
W $8BF3,$02 Show the layout at #R$6F25.
W $8BF5,$02 Show the layout at #R$6F2E.
W $8BF7,$04,$04 Jump to #R$8A5B.
N $8BFB Put an object on a surface, facing out of the screen.
W $8BFB,$02 Set the busy flag.
W $8BFD,$02 Hold any object in front.
W $8BFF,$02 Show the layout at #R$71B8.
W $8C01,$02 Put the object on the surface.
W $8C03,$02 Show the layout at #R$7194.
W $8C05,$02 Show the layout at #R$71A6.
W $8C07,$04,$04 Jump to #R$8A7F.
N $8C0B Throw an arm up after being hit.
@ $8C0B label=ScriptData_Flunky_Hit
W $8C0B,$02 Set the busy flag.
W $8C0D,$02 Hold any object in front.
W $8C0F,$02 Put down the object.
W $8C11,$02 Set the direction to out of the screen.
W $8C13,$02 Show the layout at #R$6E47.
W $8C15,$04,$04 Jump to #R$8A7F.
N $8C19 Kneel down to light a fire or a bomb.
W $8C19,$02 Set the busy flag.
W $8C1B,$02 Hold any object behind.
W $8C1D,$02 Show the layout at #R$6E8E.
W $8C1F,$02 Show the layout at #R$6E8E.
W $8C21,$02 Show the layout at #R$6E8E.
W $8C23,$02 Light the fire or the bomb.
W $8C25,$02 Show the layout at #R$6E8E.
W $8C27,$04,$04 Jump to #R$8A5B.
N $8C2B Put an object into a pocket, or take one out.
W $8C2B,$02 Set the busy flag.
W $8C2D,$02 Hold any object on the right.
W $8C2F,$02 Show the layout at #R$75C1.
W $8C31,$02 Face into the screen.
W $8C33,$02 Hold any object behind.
W $8C35,$02 Pocket the object, or take one out.
W $8C37,$02 Show the layout at #R$6EE5.
W $8C39,$02 Hold any object on the left.
W $8C3B,$02 Show the layout at #R$7410.
W $8C3D,$02 Hold any object in front.
W $8C3F,$02 Show the layout at #R$71EA.
W $8C41,$04,$04 Jump to #R$8A7F.

g $8C45 Temporary Store
@ $8C45 label=TemporaryStore
D $8C45 Holds Flunky's room and depth in #R$8003, and the address of an entity
. in #R$8C47.
W $8C45,$02

c $8C47 Run Script: Flunky
@ $8C47 label=Run_Script_Flunky
D $8C47 Processes the script up to the next layout, using the position at
. #R$8A35. Unless the entity is busy, this may first switch to a different
. script.
E $8C47 View the equivalent code in;
. #LIST
. { #R$8C47: #TRAPDOOR$B41A }
. { #R$8C5D: #TRAPDOOR$B440 }
. LIST#
  $8C47,$03 Call #R$9394.
  $8C4A,$03 Call #R$8FEA.
  $8C4D,$06 Continue from the position at #R$8A35.
  $8C53,$03 Call #R$8C5D.
  $8C56,$06 Save the new position at #R$8A35.
  $8C5C,$01 Return.
N $8C5D Choose a script, or carry on with the current one.
@ $8C5D label=Choose_FlunkyScript
  $8C5D,$05 Return if the player is flying the helicopter, so Flunky has to
. wait.
  $8C62,$07 Jump to #R$9CCE if Flunky is busy.
  $8C69,$08 Jump to #R$9075 if "right" is being pressed.
  $8C71,$05 Jump to #R$903A if "left" is being pressed.
  $8C76,$03 Call #R$901D.
  $8C79,$08 Jump to #R$8CA8 if "down" is being pressed.
  $8C81,$05 Jump to #R$8DD8 if "up" is being pressed.
  $8C86,$05 Jump to #R$90C2 if "fire" is being pressed.
N $8C8B Flunky has nothing to do, or can't do what the player wants.
@ $8C8B label=Stop_Flunky
  $8C8B,$04 Reset bit 2 of *#REGix+#N($09), so that the gun can be fired again.
  $8C8F,$06 Jump to #R$8CA2 if Flunky is facing out of the screen.
  $8C95,$07 Jump to #R$9CCE if he isn't walking into the screen.
  $8C9C,$06 Switch to the script at #R$8A5B.
N $8CA2 Flunky is already facing the player, so he can just stand still.
@ $8CA2 label=Stop_FacingCloser
  $8CA2,$06 Switch to the script at #R$8A7F.
N $8CA8 "Down" is being pressed: come out of the screen, or use what is in
. front.
@ $8CA8 label=Control_Down
  $8CA8,$06 Jump to #R$8CB4 if Flunky is already facing out of the screen.
  $8CAE,$06 Switch to the script at #R$8A73.
N $8CB4 On the stairs, Flunky has to line up with the middle of them before he
. can walk down.
@ $8CB4 label=Control_Down_Stairs
  $8CB4,$06 Jump to #R$8CC6 if Flunky isn't on the stairs.
  $8CBA,$03 Call #R$9763.
  $8CBD,$03 Jump to #R$8D4D if he is in the middle of the stairs.
  $8CC0,$03 Jump to #R$90B5 if the middle is further to the right.
  $8CC3,$03 Jump to #R$9068 to walk left towards the middle.
N $8CC6 See whether there is anything in front of him to use.
@ $8CC6 label=Control_Down_TestEntity
  $8CC6,$03 Call #R$968A.
  $8CC9,$03 Jump to #R$8D45 if there is nothing in front of him.
N $8CCC What happens next depends on the type of entity. The bomb can only be
. dropped in the tin of paint once it is lit.
@ $8CCC label=Control_Down_UseEntity
  $8CCC,$05 Jump to #R$913E if it is the guard (#N$22).
  $8CD1,$04 Jump to #R$8D27 if it isn't an object that he can carry.
  $8CD5,$04 Jump to #R$8D03 if it isn't the tin of paint (#N$0A).
  $8CD9,$06 Jump to #R$8D0A if his hands are empty.
  $8CDF,$08 Jump to #R$8C8B if he isn't carrying the bomb (#N$09).
  $8CE7,$04 Keep the address of the tin at #R$8C45.
  $8CEB,$0B Jump to #R$8C8B if the bomb isn't lit.
  $8CF6,$04 Restore the address of the tin.
  $8CFA,$03 Call #R$9006.
  $8CFD,$06 Switch to the script at #R$8BAB.
N $8D03 Pick up an object.
@ $8D03 label=Control_Down_PickUp
  $8D03,$07 Jump to #R$8C8B if Flunky is already carrying something.
N $8D0A Line Flunky up with the object, and then pick it up.
@ $8D0A label=Control_Down_PickUpObject
  $8D0A,$03 Call #R$9006.
N $8D0D This is also used to take an object from a surface.
@ $8D0D label=Control_Down_TakeObject
  $8D0D,$04 Write the address of the object to *#R$6D65.
  $8D11,$0A Jump to #R$8D21 if the object is near the height of his feet.
  $8D1B,$06 Switch to the script at #R$8B73.
N $8D21 The object is on the floor, so Flunky has to bend down for it.
@ $8D21 label=Control_Down_PickUpFromFloor
  $8D21,$06 Switch to the script at #R$8B65.
N $8D27 Go through a door at the front of the room.
@ $8D27 label=Control_Down_Door
  $8D27,$04 Jump to #R$8D5A if it isn't a door (#N$80).
  $8D2B,$03 Call #R$9006.
  $8D2E,$03 Call #R$8F8A.
  $8D31,$04 Set the busy flag, which makes the script use the door.
  $8D35,$04 Write the address of the door to *#R$6D65.
  $8D39,$06 Jump to #R$8D4D if the door is an open doorway.
  $8D3F,$06 Switch to the script at #R$8AE9.
N $8D45 Walk out of the screen.
@ $8D45 label=Control_Down_Walk
  $8D45,$08 Jump to #R$8C8B if Flunky is already at the front of the room.
N $8D4D This is also used for the stairs and for open doorways.
@ $8D4D label=Walk_Closer
  $8D4D,$07 Jump to #R$9CCE if he is already walking out of the screen.
  $8D54,$06 Switch to the script at #R$8B0D.
N $8D5A Anything else is either a wide opening or a surface.
@ $8D5A label=Control_Down_Opening
  $8D5A,$04 Jump to #R$8D69 if it isn't an opening (#N$7F).
  $8D5E,$03 Call #R$9006.
  $8D61,$03 Call #R$96EB to look for something else in front of him.
  $8D64,$03 Jump to #R$8CCC if there is something.
  $8D67,$02 Jump to #R$8D4D.
N $8D69 Use a surface, such as a table.
@ $8D69 label=Control_Down_Surface
  $8D69,$07 Jump to #R$8C8B if objects can't be put on it.
  $8D70,$06 Jump to #R$8D96 if Flunky is carrying something.
  $8D76,$07 Jump to #R$8C8B if there is nothing on the surface.
  $8D7D,$04 Keep the address of the surface at #R$8C45.
  $8D81,$03 Call #R$9466 to find the object on it.
  $8D84,$03 Call #R$9006.
  $8D87,$02 Stash the address of the object on the stack.
  $8D89,$08 Show that the surface is now empty.
  $8D91,$02 Restore the address of the object from the stack.
  $8D93,$03 Jump to #R$8D0D.
N $8D96 Put the object that Flunky is carrying on the surface, as long as all of
. it fits.
@ $8D96 label=Control_Down_PutOnSurface
  $8D96,$07 Jump to #R$8C8B if there is already something on the surface.
  $8D9D,$02 Stash the address of Flunky's state data on the stack.
  $8D9F,$04 Point #REGix at the object being carried.
  $8DA3,$08 Jump to #R$8DD3 if the object overhangs the right-hand side of the
. surface.
  $8DAB,$08 Jump to #R$8DD3 if the object overhangs the left-hand side.
  $8DB3,$03 Find out which object it is.
  $8DB6,$02 Restore the address of Flunky's state data from the stack.
  $8DB8,$03 Record which object is on the surface.
  $8DBB,$07 Write the height of the surface to *#R$6D9E.
  $8DC2,$05 Jump to #R$8DCD if the surface is no higher than the top of Flunky's
. head.
  $8DC7,$06 Switch to the script at #R$8BFB.
N $8DCD This does the same thing as the code above.
@ $8DCD label=Control_Down_PutOnLowSurface
  $8DCD,$06 Switch to the script at #R$8BFB.
N $8DD3 The object would hang over the edge, so Flunky keeps hold of it.
@ $8DD3 label=Control_Down_NoRoom
  $8DD3,$02 Restore the address of Flunky's state data from the stack.
  $8DD5,$03 Jump to #R$8C8B.
N $8DD8 "Up" is being pressed: go into the screen, or use what is behind.
@ $8DD8 label=Control_Up
  $8DD8,$07 Jump to #R$8DEE if Flunky is on the stairs.
  $8DDF,$03 Call #R$96F6.
  $8DE2,$02 Jump to #R$8DFE if there is something behind him.
  $8DE4,$0A Jump to #R$8C8B if he is already at the back of the room.
N $8DEE This is also used for the stairs and for openings.
@ $8DEE label=Walk_Away
  $8DEE,$03 Call #R$8F78.
  $8DF1,$07 Jump to #R$9CCE if he is already walking into the screen.
  $8DF8,$06 Switch to the script at #R$8ACD.
N $8DFE What happens next depends on the type of entity.
@ $8DFE label=Control_Up_UseEntity
  $8DFE,$05 Jump to #R$913E if it is the guard (#N$22).
  $8E03,$04 Jump to #R$8E0C if it isn't a staircase (#N$29).
  $8E07,$03 Call #R$9006.
  $8E0A,$02 Jump to #R$8DEE.
N $8E0C A bomb can be lit if it has dried out by the fire.
@ $8E0C label=Control_Up_Bomb
  $8E0C,$04 Jump to #R$8E24 if it isn't the bomb (#N$09).
  $8E10,$06 Jump to #R$8E28 if the bomb is still wet.
  $8E16,$06 Jump to #R$8E28 if the bomb is already lit.
  $8E1C,$03 Call #R$8F62.
  $8E1F,$03 Jump to #R$8F52 if Flunky can light it.
  $8E22,$02 Jump to #R$8E28.
N $8E24 Pick up any object that is behind him.
@ $8E24 label=Control_Up_PickUp
  $8E24,$04 Jump to #R$8E59 if it isn't an object that he can carry.
N $8E28 Flunky needs an empty pair of hands.
@ $8E28 label=Control_Up_PickUpObject
  $8E28,$07 Jump to #R$8C8B if Flunky is already carrying something.
  $8E2F,$03 Call #R$9006.
  $8E32,$03 Call #R$8F78.
N $8E35 The script depends on how high up the object is.
@ $8E35 label=Control_Up_TakeObject
  $8E35,$04 Write the address of the object to *#R$6D65.
  $8E39,$06 Find how far the object is above Flunky's feet.
  $8E3F,$04 Jump to #R$8E53 if it is on the floor.
  $8E43,$04 Jump to #R$8E4D if it is at table height.
  $8E47,$06 Switch to the script at #R$8B8D.
N $8E4D The object is at table height.
@ $8E4D label=Control_Up_PickUpFromSurface
  $8E4D,$06 Switch to the script at #R$8B9B.
N $8E53 The object is on the floor.
@ $8E53 label=Control_Up_PickUpFromFloor
  $8E53,$06 Switch to the script at #R$8B81.
N $8E59 Go through a door at the back of the room.
@ $8E59 label=Control_Up_Door
  $8E59,$05 Jump to #R$8E81 if it isn't a door (#N$81).
  $8E5E,$03 Call #R$9006.
  $8E61,$03 Call #R$8F78.
  $8E64,$03 Call #R$8F8A.
  $8E67,$04 Set the busy flag, which makes the script use the door.
  $8E6B,$04 Write the address of the door to *#R$6D65.
  $8E6F,$06 Jump to #R$8E7B if the door has to be opened first.
  $8E75,$06 Switch to the script at #R$8ACD.
N $8E7B The door is closed, so Flunky opens it before he walks through.
@ $8E7B label=Control_Up_OpenDoor
  $8E7B,$06 Switch to the script at #R$8AAB.
N $8E81 Walk through an opening.
@ $8E81 label=Control_Up_Opening
  $8E81,$04 Jump to #R$8E91 if it isn't an opening (#N$7F).
  $8E85,$03 Call #R$9006.
  $8E88,$03 Call #R$9751 to look for something else behind him.
  $8E8B,$03 Jump to #R$8DFE if there is something.
  $8E8E,$03 Jump to #R$8DEE.
N $8E91 Pull a lever, or the skeleton.
@ $8E91 label=Control_Up_Lever
  $8E91,$05 Jump to #R$8ED3 if it isn't a lever (#N$28).
  $8E96,$07 Jump to #R$8C8B if Flunky is carrying something.
  $8E9D,$03 Call #R$9006.
  $8EA0,$03 Call #R$8F78.
  $8EA3,$04 Write the address of the lever to *#R$6D65.
  $8EA7,$07 Jump to #R$8EBB if he isn't in the room with the skeleton.
  $8EAE,$07 Jump to #R$8C8B if the portcullis is dropping after being fully
. raised.
  $8EB5,$06 Switch to the script at #R$8B51.
N $8EBB The lever in the menu room moves on to the next option.
@ $8EBB label=Control_Up_MenuLever
  $8EBB,$04 Jump to #R$8EC5 if he isn't in the menu room.
  $8EBF,$06 Switch to the script at #R$8B25.
N $8EC5 Any other lever raises the portcullis.
@ $8EC5 label=Control_Up_PortcullisLever
  $8EC5,$08 Jump to #R$8C8B if the lever has raised the portcullis as far as it
. can.
  $8ECD,$06 Switch to the script at #R$8B39.
N $8ED3 Use a surface, such as a table.
@ $8ED3 label=Control_Up_Surface
  $8ED3,$06 Jump to #R$8F47 if objects can't be put on it.
  $8ED9,$03 Call #R$8F78.
  $8EDC,$06 Jump to #R$8F05 if Flunky is carrying something.
  $8EE2,$07 Jump to #R$8C8B if there is nothing on the surface.
  $8EE9,$04 Keep the address of the surface at #R$8C45.
  $8EED,$03 Call #R$9466 to find the object on it.
  $8EF0,$03 Call #R$9006.
  $8EF3,$03 Call #R$8F78.
  $8EF6,$02 Stash the address of the object on the stack.
  $8EF8,$08 Show that the surface is now empty.
  $8F00,$02 Restore the address of the object from the stack.
  $8F02,$03 Jump to #R$8E35.
N $8F05 Put the object that Flunky is carrying on the surface, as long as all of
. it fits.
@ $8F05 label=Control_Up_PutOnSurface
  $8F05,$07 Jump to #R$8C8B if there is already something on the surface.
  $8F0C,$02 Stash the address of Flunky's state data on the stack.
  $8F0E,$04 Point #REGix at the object being carried.
  $8F12,$08 Jump to #R$8F42 if the object overhangs the right-hand side of the
. surface.
  $8F1A,$08 Jump to #R$8F42 if the object overhangs the left-hand side.
  $8F22,$03 Find out which object it is.
  $8F25,$02 Restore the address of Flunky's state data from the stack.
  $8F27,$03 Record which object is on the surface.
  $8F2A,$07 Write the height of the surface to *#R$6D9E.
  $8F31,$05 Jump to #R$8F3C if the surface is no higher than the top of Flunky's
. head.
  $8F36,$06 Switch to the script at #R$8BDD.
N $8F3C The surface isn't above Flunky's head, so he reaches for it differently.
@ $8F3C label=Control_Up_PutOnLowSurface
  $8F3C,$06 Switch to the script at #R$8BEB.
N $8F42 The object would hang over the edge, so Flunky keeps hold of it.
@ $8F42 label=Control_Up_NoRoom
  $8F42,$02 Restore the address of Flunky's state data from the stack.
  $8F44,$03 Jump to #R$8C8B.
N $8F47 Light a fire.
@ $8F47 label=Control_Up_Fire
  $8F47,$05 Jump to #R$8C8B if it isn't an unlit fire (#N$2A).
  $8F4C,$03 Call #R$8F62.
  $8F4F,$03 Jump to #R$8C8B if Flunky can't light it.
N $8F52 Both fires and the bomb are lit in the same way.
@ $8F52 label=Control_Up_LightEntity
  $8F52,$03 Call #R$9006.
  $8F55,$03 Call #R$8F78.
  $8F58,$04 Write the address of the fire or the bomb to *#R$6D65.
  $8F5C,$06 Switch to the script at #R$8C19.

c $8F62 Test Matches
@ $8F62 label=Test_Matches
D $8F62 Checks whether Flunky is holding the matches and has something to light.
R $8F62 IY Address of the state data for the fire or the bomb
R $8F62 O:F Carry flag set if it can be lit
  $8F62,$02 Stash #REGiy on the stack.
  $8F64,$07 Jump to #R$8F74 if Flunky isn't carrying the matches (#N$01).
  $8F6B,$06 Jump to #R$8F74 if the entity isn't in play (its depth is zero).
  $8F71,$01 Set the carry flag to show that it can be lit.
  $8F72,$02 Jump to #R$8F75.
N $8F74 Flunky has no matches, or there is nothing to light.
@ $8F74 label=Test_Matches_Fail
  $8F74,$01 Reset the carry flag to show that it can't be lit.
@ $8F75 label=Test_Matches_Return
  $8F75,$02 Restore #REGiy from the stack.
  $8F77,$01 Return.

c $8F78 Turn Flunky Away
@ $8F78 label=Turn_FlunkyAway
D $8F78 Returns if Flunky is facing into the screen, or walking to either side.
. Otherwise he turns around first, and the rest of the calling routine is
. abandoned.
R $8F78 IX Address of Flunky's state data
  $8F78,$05 Return if Flunky is already facing into the screen.
  $8F7D,$03 Find out which way he is facing.
  $8F80,$02,b$01 Keep only bits 0-1.
  $8F82,$01 Return if he is walking left or right.
  $8F83,$01 Discard the return address.
  $8F84,$06 Switch to the script at #R$8A4D.

c $8F8A Test Guarded Door
@ $8F8A label=Test_GuardedDoor
D $8F8A Returns if Flunky can use the door. If he can't, the rest of the calling
. routine is abandoned and he stops. Doors between levels can't be used while he
. is carrying something, has an object from a level in his pockets, or has left
. a fire unlit.
R $8F8A IY Address of the state data for the door
  $8F8A,$03 Call #R$89CE.
  $8F8D,$05 Return if the door stays on the same level.
  $8F92,$07 Jump to #R$8FBE if the footman hasn't spoken to Flunky yet.
  $8F99,$06 Jump to #R$8FAC if Flunky's hands are empty.
  $8F9F,$0B Jump to #R$8FBE if he is carrying the autograph book (#N$02) or the
. matches (#N$01).
  $8FAA,$02 Jump to #R$8FBB.
N $8FAC Look for anything in the pockets other than the matches and the book.
@ $8FAC label=Test_GuardedDoor_Pockets
  $8FAC,$03 Point #REGde at the pockets at #R$6DB9.
  $8FAF,$02 There are #N$03 pockets to check.
N $8FB1 The types for the matches and the book are the two lowest, so anything
. above them belongs to a level.
@ $8FB1 label=Test_GuardedDoor_Pockets_Loop
  $8FB1,$05 Jump to #R$8FBB if this pocket holds any other object.
  $8FB6,$01 Move on to the next pocket.
  $8FB7,$02 Decrease the pocket counter by one and loop back to #R$8FB1 until
. all of the pockets have been checked.
  $8FB9,$02 Jump to #R$8FC2.
N $8FBB Flunky is trying to take something that he shouldn't, or has left a fire
. unlit.
@ $8FBB label=Test_GuardedDoor_CallGuard
  $8FBB,$03 Call #R$92F7.
N $8FBE Flunky stays where he is.
@ $8FBE label=Test_GuardedDoor_Stop
  $8FBE,$01 Discard the return address.
  $8FBF,$03 Jump to #R$8C8B.
N $8FC2 Doors at the front also need every fire on the level to be lit.
@ $8FC2 label=Test_GuardedDoor_Fires
  $8FC2,$06 Return if this is a door at the back of the room.
  $8FC8,$02 Stash the address of the door on the stack.
  $8FCA,$04 Point #REGiy at the first complex entity.
  $8FCE,$03 Each entity uses #N($000C,$04,$04) bytes.
N $8FD1 Look through every entity on the level for a fire that hasn't been lit.
@ $8FD1 label=Test_GuardedDoor_Fires_Loop
  $8FD1,$07 Jump to #R$8FE7 if every entity has been checked.
  $8FD8,$07 Jump to #R$8FE3 if this isn't an unlit fire (#N$2A).
  $8FDF,$02 Restore the address of the door from the stack.
  $8FE1,$02 Jump to #R$8FBB.
@ $8FE3 label=Test_GuardedDoor_Fires_Next
  $8FE3,$02 Move on to the next entity.
  $8FE5,$02 Jump to #R$8FD1.
N $8FE7 Every fire is lit, so the door can be used.
@ $8FE7 label=Test_GuardedDoor_Pass
  $8FE7,$02 Restore the address of the door from the stack.
  $8FE9,$01 Return.

c $8FEA Protect Final Door
@ $8FEA label=Protect_FinalDoor
D $8FEA Calls the guard if Flunky goes near the fourth door on level #N$01
. before he has enough autographs.
R $8FEA IX Address of Flunky's state data
  $8FEA,$06 Return if this isn't level #N$01.
  $8FF0,$06 Return if Flunky isn't in room #N$04.
  $8FF6,$06 Return if he has four autographs.
  $8FFC,$06 Return if he is still well to the left of the door.
  $9002,$03 Call #R$92F7.
  $9005,$01 Return.

c $9006 Line Up With Entity
@ $9006 label=LineUp_WithEntity
D $9006 Returns if Flunky is standing level with the middle of an entity. If
. not, he walks towards it, and the rest of the calling routine is abandoned.
R $9006 IX Address of Flunky's state data
R $9006 IY Address of the state data for the entity
  $9006,$0C Find the column for Flunky's left edge, just to the left of the
. middle of the entity.
  $9012,$04 Return if he is already there.
  $9016,$01 Discard the return address.
  $9017,$03 Jump to #R$9075 if he has to walk to the right.
  $901A,$03 Jump to #R$903A to walk to the left.

c $901D Bring Flunky Into Room
@ $901D label=Bring_FlunkyIntoRoom
D $901D If Flunky stops while he is off the edge of the room, this moves him
. into the room next to it.
R $901D IX Address of Flunky's state data
  $901D,$09 Jump to #R$9033 if Flunky has passed the right-hand edge of the
. room.
  $9026,$06 Return if he hasn't passed the left-hand edge.
  $902C,$03 Call #R$9818.
  $902F,$03 Call #R$9796.
  $9032,$01 Return.
N $9033 Flunky has gone off the right-hand side.
@ $9033 label=Bring_FlunkyIntoRoom_Right
  $9033,$03 Call #R$97F6.
  $9036,$03 Call #R$9777.
  $9039,$01 Return.

c $903A Walk Left
@ $903A label=Walk_Left
D $903A Walks to the left, unless something is in the way. This carries on into
. the next room if Flunky has left this one.
R $903A IX Address of Flunky's state data
  $903A,$07 Jump to #R$8C8B if Flunky is on the stairs.
  $9041,$03 Call #R$9610.
  $9044,$03 Jump to #R$904F if there is nothing in the way.
  $9047,$05 Jump to #R$913E if the guard is in the way.
  $904C,$03 Jump to #R$8C8B.
N $904F The way is clear, so see whether Flunky is leaving the room.
@ $904F label=Walk_Left_TestEdge
  $904F,$07 Jump to #R$9068 if Flunky is still inside the room.
  $9056,$03 Call #R$9818.
  $9059,$03 Jump to #R$8C8B if there is no room to the left.
  $905C,$03 Call #R$89CE.
  $905F,$03 Call #R$9796.
  $9062,$03 Call #R$9610.
  $9065,$03 Jump to #R$8C8B if something is in the way in the new room.
N $9068 Carry on walking, or start if he isn't already.
@ $9068 label=Walk_Left_SetScript
  $9068,$07 Jump to #R$9CCE if he is already walking left.
  $906F,$06 Switch to the script at #R$8A9D.

c $9075 Walk Right
@ $9075 label=Walk_Right
D $9075 Walks to the right, unless something is in the way. This carries on into
. the next room if Flunky has left this one. In the menu room it can press the
. button instead.
R $9075 IX Address of Flunky's state data
  $9075,$07 Jump to #R$8C8B if Flunky is on the stairs.
  $907C,$03 Call #R$9597.
  $907F,$03 Jump to #R$9099 if there is nothing in the way.
  $9082,$05 Jump to #R$913E if the guard is in the way.
  $9087,$05 Jump to #R$8C8B if it isn't the button for the menu (#N$2F).
  $908C,$07 Jump to #R$8C8B if Flunky is carrying something.
  $9093,$06 Switch to the script at #R$8A37.
N $9099 The way is clear, so see whether Flunky is leaving the room.
@ $9099 label=Walk_Right_TestEdge
  $9099,$0A Jump to #R$90B5 if Flunky is still inside the room.
  $90A3,$03 Call #R$97F6.
  $90A6,$03 Jump to #R$8C8B if there is no room to the right.
  $90A9,$03 Call #R$89CE.
  $90AC,$03 Call #R$9777.
  $90AF,$03 Call #R$9597.
  $90B2,$03 Jump to #R$8C8B if something is in the way in the new room.
N $90B5 Carry on walking, or start if he isn't already.
@ $90B5 label=Walk_Right_SetScript
  $90B5,$07 Jump to #R$9CCE if he is already walking right.
  $90BC,$06 Switch to the script at #R$8A8F.

c $90C2 Use Hands
@ $90C2 label=Use_Hands
D $90C2 Handles the "fire" control. Empty hands take an object out of a pocket.
. An object that has just been picked up goes into a pocket if it fits, and any
. other is put down.
R $90C2 IX Address of Flunky's state data
  $90C2,$06 Jump to #R$90F2 if Flunky's hands are empty.
  $90C8,$07 Jump to #R$9113 if he hasn't moved since he picked the object up.
  $90CF,$05 Reset the flag that shows he has moved.
N $90D4 Put the object down on the side that Flunky is facing.
@ $90D4 label=Use_Hands_PutDown
  $90D4,$06 Jump to #R$90E6 if he is facing into the screen.
  $90DA,$03 Call #R$968A.
  $90DD,$03 Jump to #R$8C8B if there is already something in front of him.
  $90E0,$06 Switch to the script at #R$8BBD.
N $90E6 Flunky is facing into the screen, so the object goes behind him.
@ $90E6 label=Use_Hands_PutDownBehind
  $90E6,$03 Call #R$96F6.
  $90E9,$03 Jump to #R$8C8B if there is already something behind him.
  $90EC,$06 Switch to the script at #R$8BD1.
N $90F2 Take an object out of the first pocket.
@ $90F2 label=Use_Hands_TakeFromPocket
  $90F2,$07 Jump to #R$8C8B if the pocket is empty.
  $90F9,$01 Stash the type of the object on the stack.
  $90FA,$0B Move the contents of the other pockets down by one.
  $9105,$01 Restore the type of the object from the stack.
  $9106,$03 Record which object Flunky is carrying.
  $9109,$03 Call #R$9466 to find it.
  $910C,$04 Write its address to *#R$6DC0.
  $9110,$01 Set #REGa to #N$00 to take the object out.
  $9111,$02 Jump to #R$9135.
N $9113 Put the object into a free pocket.
@ $9113 label=Use_Hands_PutInPocket
  $9113,$07 Point #REGiy at the object being carried, and load #REGa with its
. type.
  $911A,$07 Jump to #R$90D4 if it doesn't fit in a pocket.
  $9121,$01 Store the type of the object in #REGc.
  $9122,$03 Point #REGde at the pockets at #R$6DB9.
  $9125,$02 There are #N$03 pockets to check.
N $9127 Look for the first free pocket.
@ $9127 label=Use_Hands_PutInPocket_Loop
  $9127,$04 Jump to #R$9131 if this pocket is empty.
  $912B,$01 Move on to the next pocket.
  $912C,$02 Decrease the pocket counter by one and loop back to #R$9127 until
. all of the pockets have been checked.
  $912E,$03 Jump to #R$90D4.
@ $9131 label=Use_Hands_PutInPocket_Found
  $9131,$02 Put the object into this pocket.
  $9133,$02 Set #REGa to #N$01 to put the object away.
N $9135 The script uses this flag to tell which way the object is going.
@ $9135 label=Use_Hands_SetPocketFlag
  $9135,$03 Write the flag to *#R$6DAD.
  $9138,$06 Switch to the script at #R$8C2B.

c $913E Walk Into Guard
@ $913E label=Walk_IntoGuard
D $913E Flunky is caught if he touches the guard.
  $913E,$03 Call #R$92FD.
  $9141,$06 Continue from the script position at #R$8A35, which #R$92FD has just
. changed.

c $9147 Use Menu Option
@ $9147 label=Script_UseMenuOption
D $9147 Script instruction #N$49: carries out the selected menu option using
. #R$85EC.
  $9147,$03 Stash the entity address and the script pointer on the stack.
  $914A,$03 Call #R$85EC.
  $914D,$03 Restore the script pointer and the entity address from the stack.
  $9150,$03 Jump to #R$9CCE.

c $9153 Clear Ducking
@ $9153 label=Script_ClearDucking
D $9153 Script instruction #N$22: resets bit 2 of *#R$6D83, so that Flunky is no
. longer ducking.
  $9153,$05 Reset bit 2 of *#R$6D83.
  $9158,$02 Jump to #R$915F.

c $915A Set Ducking
@ $915A label=Script_SetDucking
D $915A Script instruction #N$23: sets bit 2 of *#R$6D83, which shows that
. Flunky is ducking. The cook misses him while this is set.
  $915A,$05 Set bit 2 of *#R$6D83.
N $915F Other script instructions that change these flags finish here too.
@ $915F label=Set_Ducking_Save
  $915F,$03 Save the new flags.
  $9162,$03 Jump to #R$9CCE.

c $9165 Use Pocket
@ $9165 label=Script_UsePocket
D $9165 Script instruction #N$1F: puts the object being carried into a pocket,
. or takes one out, depending on the flag at *#R$6DAD.
  $9165,$04 Point #REGiy at the object.
  $9169,$06 Jump to #R$917D if it is being taken out of a pocket.
  $916F,$04 Show that Flunky's hands are empty.
  $9173,$04 Hide the object, by setting its depth to #N$00.
  $9177,$03 Record that nothing is being carried.
  $917A,$03 Jump to #R$9CCE.
N $917D Take the object out of the pocket.
@ $917D label=Script_UsePocket_TakeOut
  $917D,$03 Call #R$A12D to put the object in Flunky's hands.
  $9180,$03 Jump to #R$9CCE.

c $9183 Raise Lever
@ $9183 label=Script_RaiseLever
D $9183 Script instruction #N$11: shows the lever that the entity is touching in
. its upper position, with a sound.
  $9183,$03 Point #REGbc at the layout for the raised lever, at #R$77A8.
  $9186,$02 Jump to #R$919B.

c $9188 Select Next Menu Option
@ $9188 label=Script_SelectNextMenuOption
D $9188 Script instruction #N$27: moves on to the next option in *#R$85EB, and
. shows the lever in its lower position.
  $9188,$08 Move the bit at *#R$85EB round to the next option.
  $9190,$08 Set bit 3 of *#R$6D83.
  $9198,$03 Point #REGbc at the layout for the lowered lever, at #R$77BD.
N $919B The script instructions for both positions of the lever finish here.
@ $919B label=Set_LeverLayout
  $919B,$0A Change the layout of the lever that Flunky is using.
N $91A5 #HTML(#AUDIO0(lever.wav)(#INCLUDE(Lever)))
  $91A5,$05 Request sound #N$09 using #R$D899.
  $91AA,$03 Jump to #R$9CCE.

c $91AD Drop Bomb In Paint
@ $91AD label=Script_DropBombInPaint
D $91AD Script instruction #N$36: removes the lit bomb that Flunky is carrying,
. and marks it as being inside the tin of paint.
  $91AD,$04 Show that Flunky's hands are empty.
  $91B1,$08 Hide the bomb, by setting its depth to #N$00.
  $91B9,$04 Set bit 1 of the bomb's flags, to show that it is in the paint.
  $91BD,$03 Jump to #R$9CCE.

c $91C0 Raise Portcullis With Lever
@ $91C0 label=Script_RaisePortcullisWithLever
D $91C0 Script instruction #N$28: raises the portcullis by two characters, and
. shows the lever in its lower position.
  $91C0,$08 Increase the height of the portcullis by two.
  $91C8,$03 Call #R$9200.
  $91CB,$03 Point #REGbc at the layout for the lowered lever, at #R$77BD.
  $91CE,$02 Jump to #R$919B.

c $91D0 Raise Skeleton
@ $91D0 label=Script_RaiseSkeleton
D $91D0 Script instruction #N$29: lets the hanging skeleton spring back up by
. one character.
  $91D0,$0A Move the skeleton (#R$B0CC) up by one character.
  $91DA,$03 Jump to #R$9CCE.

c $91DD Pull Skeleton
@ $91DD label=Script_PullSkeleton
D $91DD Script instruction #N$2A: pulls the hanging skeleton down by one
. character, which raises the portcullis by two. Once the portcullis is fully
. open, Flunky lets go.
  $91DD,$08 Jump to #R$91FA if the portcullis is fully open (#N$1A).
  $91E5,$05 Increase the height of the portcullis by two.
  $91EA,$0A Move the skeleton (#R$B0CC) down by one character.
  $91F4,$03 Call #R$9200.
  $91F7,$03 Jump to #R$9CCE.
N $91FA The portcullis can't go any higher, so Flunky lets go and it starts to
. drop.
@ $91FA label=Script_PullSkeleton_Finish
  $91FA,$03 Show that the portcullis was fully raised, at *#R$6D9C.
  $91FD,$03 Jump to #R$8C8B.

c $9200 Raise Portcullis
@ $9200 label=Raise_Portcullis
D $9200 Moves the portcullis at #R$B0B4 up by two characters, with a
. sound.
  $9200,$10 Move the portcullis up by two characters.
N $9210 #HTML(#AUDIO0(lever.wav)(#INCLUDE(Lever)))
  $9210,$05 Request sound #N$09 using #R$D899.
  $9215,$01 Return.

c $9216 Lower Portcullis
@ $9216 label=Lower_Portcullis
D $9216 Lets the portcullis drop by one character when Flunky isn't holding the
. skeleton down. Once it has been fully raised it drops all the way, whatever he
. does.
  $9216,$06 Jump to #R$9236 if the portcullis is dropping after being fully
. raised.
  $921C,$05 Return if it is already closed.
  $9221,$06 Return if Flunky isn't in room #N$0B.
  $9227,$0A Return if he is at the back of the room, under the portcullis.
  $9231,$05 Return if he is facing into the screen.
N $9236 Nothing is holding the portcullis up.
@ $9236 label=Lower_Portcullis_Drop
  $9236,$07 Decrease the height of the portcullis by one.
  $923D,$03 Keep dropping until the height is #N$00.
  $9240,$0A Move the portcullis (#R$B0B4) down by one character.
  $924A,$03 Jump to #R$9253 if it has reached the ground.
N $924D #HTML(#AUDIO0(lever.wav)(#INCLUDE(Lever)))
  $924D,$05 Request sound #N$09 using #R$D899.
  $9252,$01 Return.
N $9253 The portcullis has hit the ground, which makes a different sound.
N $9253 #HTML(#AUDIO0(portcullis-closed.wav)(#INCLUDE(PortcullisClosed)))
@ $9253 label=Lower_Portcullis_Closed
  $9253,$05 Request sound #N$05 using #R$D899.
  $9258,$01 Return.

c $9259 Update Timer Display
@ $9259 label=Update_TimerDisplay
D $9259 Copies the time left into the layout that shows it.
  $9259,$03 Stash the entity address and the script pointer on the stack.
  $925C,$0A Call #R$92CE with the time left, to write its digits to
. #R$6DE0(#N$6DEA).
  $9266,$08 Copy the four digits to every other byte from #R$79CA.
N $926E The layout has an instruction in between the digits, so write to every
. other byte.
@ $926E label=Update_TimerDisplay_Loop
  $926E,$02 Copy one digit into the layout.
  $9270,$03 Move on to the next digit, and the next tile in the layout.
  $9273,$02 Decrease the digit counter by one and loop back to #R$926E until all
. four have been copied.
  $9275,$03 Restore the script pointer and the entity address from the stack.
  $9278,$01 Return.

c $9279 Start Timer
@ $9279 label=Start_Timer
D $9279 Starts the timer for a task, unless it is already running.
R $9279 DE Time allowed for the task
R $9279 O:F Zero flag set if the timer was started
  $9279,$06 Return if the timer is already running.
  $927F,$05 Show that the timer is running, with bit 4 of *#R$6D83.
  $9284,$04 Write the time allowed to *#R$6D84.
  $9288,$03 Call #R$9259.
  $928B,$01 Set the zero flag to show that the timer was started.
  $928C,$01 Return.

c $928D Add Time Bonus
@ $928D label=Add_TimeBonus
D $928D Stops the timer once a task is complete, and adds the time left to the
. score with a bonus of #N$03E8.
  $928D,$03 Stash the entity address and the script pointer on the stack.
  $9290,$0A Add #N$03E8 to the time left.
  $929A,$03 Call #R$9259.
  $929D,$08 Add the result to the score at *#R$6D86.
  $92A5,$07 Call #R$92CE to write the digits of the score to #R$6DE0.
  $92AC,$05 Show that the timer has stopped.
  $92B1,$03 Restore the script pointer and the entity address from the stack.
  $92B4,$01 Return.

c $92B5 Update High Score
@ $92B5 label=Update_HighScore
D $92B5 Replaces the high score if the player has beaten it.
E $92B5 View the equivalent code in;
. #LIST
. { #TRAPDOOR$F6A6 }
. LIST#
  $92B5,$0C Return if the score at *#R$6D86 is no more than the high score at
. *#R$6DDC(#N$6DDE).
  $92C1,$04 Write the score to the high score.
  $92C5,$08 Call #R$92CE to write its digits to #R$6DE0(#N$6DE5).
  $92CD,$01 Return.

c $92CE Convert Number To Digits
@ $92CE label=Convert_NumberToDigits
D $92CE Writes a number as four ASCII digits.
R $92CE HL Number to convert, from zero to 9999
R $92CE IX Where to write the digits
E $92CE View the equivalent code in;
. #LIST
. { #TRAPDOOR$EB20 }
. LIST#
  $92CE,$06 Call #R$92E7 to write the thousands digit.
  $92D4,$06 Call #R$92E7 to write the hundreds digit.
  $92DA,$06 Call #R$92E7 to write the tens digit.
  $92E0,$06 Write the units digit.
  $92E6,$01 Return.
N $92E7 Count how many times #REGde can be subtracted from #REGhl.
@ $92E7 label=Convert_NumberToDigits_Digit
  $92E7,$04 Start with the character before "0".
  $92EB,$01 Reset the carry flag for the subtraction.
N $92EC Each subtraction that works moves on to the next digit character.
@ $92EC label=Convert_NumberToDigits_Loop
  $92EC,$03 Move on to the next digit character.
  $92EF,$04 Jump to #R$92EC if #REGde could be subtracted from #REGhl.
  $92F3,$01 Undo the last subtraction.
  $92F4,$02 Move on to the next digit position.
  $92F6,$01 Return.

c $92F7 Call Guard
@ $92F7 label=Call_Guard
D $92F7 Alerts the guard, who then comes to find Flunky.
  $92F7,$05 Write #N$96 to *#R$6DB0.
  $92FC,$01 Return.

c $92FD Catch Flunky
@ $92FD label=Catch_Flunky
D $92FD Flunky has been shot, or has walked into the guard.
  $92FD,$08 Set bit 1 of the guard's flags, to show that Flunky has been caught.
  $9305,$07 Clear *#R$6DB0 and *#R$6DB1.
N $930C #HTML(#AUDIO0(room-wipe.wav)(#INCLUDE(RoomWipe)))
  $930C,$05 Request sound #N$03 using #R$D899.
  $9311,$0C Set bits 0 and 3 of Flunky's flags, so that he is busy and has been
. hit.
  $931D,$07 Switch Flunky to the script at #R$8C0B.
  $9324,$03 Call #R$901D.
  $9327,$01 Return.

c $9328 Start Room Again
@ $9328 label=StartRoom_Again
D $9328 Takes a life away, and puts Flunky back at the start of the level.
N $9328 See #POKE(immunity,Immunity).
  $9328,$03 Call #R$89F5.
  $932B,$03 Call #R$8571.
  $932E,$03 Call #R$942B.
  $9331,$03 Call #R$9394.
  $9334,$03 Call #R$93CA.
  $9337,$01 Return.

c $9338 Flash Room White
@ $9338 label=Flash_RoomWhite
D $9338 Turns the whole room white for a moment, when the bomb explodes in
. Flunky's hands.
  $9338,$05 Make the instruction at #R$934D write white ink on white paper
. (#N$3F).
  $933D,$03 Point #REGhl at the primary display buffer.
  $9340,$03 There are #N$0300 cells.
  $9343,$03 Each cell uses #N($0003,$04,$04) bytes.
N $9346 Only change the attributes of cells that are inside the room.
@ $9346 label=Flash_RoomWhite_Loop
  $9346,$05 Jump to #R$9353 if this cell is outside the room (#N$FF).
  $934B,$02 Skip the graphic set and the tile.
  $934D,$02 Write the attribute.
  $934F,$01 Move on to the next cell.
  $9350,$03 Jump to #R$9354.
@ $9353 label=Flash_RoomWhite_Skip
  $9353,$01 Move on to the next cell.
@ $9354 label=Flash_RoomWhite_Next
  $9354,$01 Decrease the cell counter by one.
  $9355,$05 Jump to #R$9346 until all of the cells have been done.
  $935A,$03 Call #R$94A5.
N $935D #HTML(#AUDIO0(explosion.wav)(#INCLUDE(Explosion)))
  $935D,$08 Play sound #N$01 using #R$D899 and #R$D956.
  $9365,$01 Return.

c $9366 Clear Display Buffers
@ $9366 label=Clear_DisplayBuffers
D $9366 Clears both of the display buffers.
E $9366 View the equivalent code in;
. #LIST
. { #TRAPDOOR$EA3C }
. LIST#
  $9366,$0D Fill the #N$1200 bytes from #R$5B00 onwards with #N$00.
  $9373,$01 Return.

c $9374 Clear Room
@ $9374 label=Clear_Room
D $9374 Clears the cells of the primary display buffer that are inside the room,
. ready for it to be drawn again.
E $9374 View the equivalent code in;
. #LIST
. { #TRAPDOOR$EA44 }
. LIST#
  $9374,$03 Point #REGhl at the primary display buffer.
  $9377,$03 There are #N$0300 cells.
  $937A,$03 Each cell uses #N($0003,$04,$04) bytes.
N $937D Leave the cells outside the room alone, because they have to stay
. marked.
@ $937D label=Clear_Room_Loop
  $937D,$05 Jump to #R$938C if this cell is outside the room (#N$FF).
  $9382,$07 Clear all three bytes of the cell, and move on to the next one.
  $9389,$03 Jump to #R$938D.
@ $938C label=Clear_Room_Skip
  $938C,$01 Move on to the next cell.
@ $938D label=Clear_Room_Next
  $938D,$01 Decrease the cell counter by one.
  $938E,$05 Jump to #R$937D until all of the cells have been done.
  $9393,$01 Return.

c $9394 Get Current Room
@ $9394 label=Get_CurrentRoom
D $9394 Finds out which room the current character is in, and fetches its
. dimensions. #R$93A4 does this for any other entity.
R $9394 IX Address of the state data for the entity (only for #R$93A4)
  $9394,$04 Point #REGix at the current character.
  $9398,$06 Write its room to *#R$6D8A.
  $939E,$06 Write its flags to *#R$6DDC.
N $93A4 This entry point finds the room for the entity at #REGix.
@ $93A4 label=Get_RoomOfEntity
  $93A4,$0A Multiply the room number by five, because each room has five bytes
. of data.
  $93AE,$04 Point #REGhl at the data for the room.
  $93B2,$03 Write this address to *#R$6DC8.
  $93B5,$07 Copy the five bytes to #R$6D9F.
  $93BC,$0A Find the right-hand edge of the room, as a position for entities.
  $93C6,$03 Write this to *#R$6DA4.
  $93C9,$01 Return.

c $93CA Set Up Room Display
@ $93CA label=SetUp_RoomDisplay
D $93CA Clears both display buffers, and marks every cell that is outside the
. room so that nothing is drawn there.
  $93CA,$02 Stash #REGix on the stack.
  $93CC,$03 Call #R$9366.
  $93CF,$01 Switch to the shadow registers.
  $93D0,$06 Point #REGhl' at the first display buffer (#R$5B00), and #REGde' at
. the second one.
  $93D6,$01 Switch back to the normal registers.
  $93D7,$03 Fetch the left and right edges of the room.
  $93DA,$04 Fetch the top and bottom edges of the room.
  $93DE,$04 Point #REGix at #N$5800 (attribute buffer).
  $93E2,$02 Start from row #N$00.
N $93E4 Rows above or below the room are hidden completely.
@ $93E4 label=SetUp_RoomDisplay_Row_Loop
  $93E4,$04 Jump to #R$9406 if this row is above the room.
  $93E8,$04 Jump to #R$9406 if this row is below the room.
  $93EC,$02 Start from column #N$00.
N $93EE The other rows are only hidden on either side of the room.
@ $93EE label=SetUp_RoomDisplay_Column_Loop
  $93EE,$04 Jump to #R$93FC if this column is to the left of the room.
  $93F2,$04 Jump to #R$93FC if this column is to the right of the room.
  $93F6,$01 Switch to the shadow registers.
  $93F7,$03 Leave this cell alone, and move on to the next one using #R$9421.
  $93FA,$02 Jump to #R$93FF.
N $93FC This cell is outside the room, so hide it.
@ $93FC label=SetUp_RoomDisplay_Outside
  $93FC,$03 Call #R$9418.
@ $93FF label=SetUp_RoomDisplay_NextColumn
  $93FF,$01 Move on to the next column.
  $9400,$04 Jump to #R$93EE until all #N$20 columns have been done.
  $9404,$02 Jump to #R$940F.
N $9406 Hide the whole row.
@ $9406 label=SetUp_RoomDisplay_OutsideRow
  $9406,$01 Stash the row and the column on the stack.
  $9407,$02 There are #N$20 cells in the row.
@ $9409 label=SetUp_RoomDisplay_OutsideRow_Loop
  $9409,$03 Call #R$9418.
  $940C,$02 Decrease the cell counter by one and loop back to #R$9409 until the
. whole row has been marked.
  $940E,$01 Restore the column and the row from the stack.
@ $940F label=SetUp_RoomDisplay_NextRow
  $940F,$01 Move on to the next row.
  $9410,$05 Jump to #R$93E4 until all #N$18 rows have been done.
  $9415,$02 Restore #REGix from the stack.
  $9417,$01 Return.

c $9418 Mark Cell Outside Room
@ $9418 label=Mark_CellOutsideRoom
D $9418 Marks one cell in both display buffers, and hides it on the screen.
. #R$9421 only moves on to the next cell.
R $9418 IX Attribute buffer address of the cell
R $9418 HL' Address of the cell in the first display buffer
R $9418 DE' Address of the cell in the second display buffer
  $9418,$04 Set the attribute to blue ink on blue paper (#N$09).
  $941C,$01 Switch to the shadow registers.
  $941D,$04 Write #N$FF to the cell in both display buffers.
N $9421 This entry point skips a cell that is inside the room.
@ $9421 label=Mark_CellOutsideRoom_Next
  $9421,$06 Move on to the next cell in both display buffers.
  $9427,$01 Switch back to the normal registers.
  $9428,$02 Move on to the next attribute.
  $942A,$01 Return.

c $942B Return Flunky To Start
@ $942B label=Return_FlunkyToStart
D $942B Puts Flunky back where he was at the start of the level. The saved
. entities hold one copy of him for each level.
  $942B,$04 Point #REGiy at the saved entities at #R$E09C.
  $942F,$04 Use the level as a counter.
  $9433,$02 Look for Flunky (#N$1F).
  $9435,$03 Each entity uses #N($000C,$04,$04) bytes.
N $9438 The copies of Flunky were saved in order of level, so count along to the
. right one.
@ $9438 label=Return_FlunkyToStart_Loop
  $9438,$02 Move on from the last entity that was found.
  $943A,$03 Find the next copy of Flunky using #R$946A.
  $943D,$02 Decrease the level by one and loop back to #R$9438 until the copy
. for this level has been found.
  $943F,$04 Point #REGix at Flunky.
  $9443,$02 Jump to #R$9453.

c $9445 Return Entity To Start
@ $9445 label=Return_EntityToStart
D $9445 Puts an entity back the way it was at the start of the game.
R $9445 A Type of the entity
R $9445 O:IX Address of the state data for the entity
  $9445,$03 Call #R$9466.
  $9448,$04 Copy its address to #REGix (using the stack).
  $944C,$07 Find its saved copy in #R$E09C using #R$946A.
N $9453 Copy the entity from #REGiy over the one at #REGix.
@ $9453 label=Copy_SavedEntity
  $9453,$02 Stash the address of the entity on the stack.
  $9455,$02 There are #N$0C bytes to copy.
@ $9457 label=Copy_SavedEntity_Loop
  $9457,$06 Copy one byte.
  $945D,$04 Move on to the next byte.
  $9461,$02 Decrease the byte counter by one and loop back to #R$9457 until all
. of them have been copied.
  $9463,$02 Restore the address of the entity from the stack.
  $9465,$01 Return.

c $9466 Find Entity By Type
@ $9466 label=Find_EntityByType
D $9466 Looks for an entity of a given type on the current level. #R$946A starts
. from any other address. There is no check for the end of the entities, so it
. has to exist.
R $9466 A Type of the entity
R $9466 IY Address to start from (only for #R$946A)
R $9466 O:IY Address of the state data for the entity
  $9466,$04 Point #REGiy at the first complex entity.
N $946A This entry point starts looking from the entity at #REGiy.
@ $946A label=Find_EntityByType_Start
  $946A,$03 Each entity uses #N($000C,$04,$04) bytes.
N $946D Check the type of each entity in turn.
@ $946D label=Find_EntityByType_Loop
  $946D,$04 Return if this is the right type.
  $9471,$02 Move on to the next entity.
  $9473,$02 Jump to #R$946D.

w $9475 Table: Display Buffer Rows
@ $9475 label=Table_DisplayBufferRows
D $9475 Offset of each of the #N$18 rows in a display buffer, where a row uses
. #N$60 bytes.
E $9475 View the equivalent code in;
. #LIST
. { #TRAPDOOR$E967 }
. LIST#
  $9475,$30,$02

c $94A5 Draw Display Buffer
@ $94A5 label=Draw_DisplayBuffer
D $94A5 Copies the primary display buffer to the screen. Each cell has three
. bytes, for the graphic set, the tile and the attribute. Cells that are the
. same as they were last time are skipped, by comparing them with the other
. buffer.
E $94A5 View the equivalent code in;
. #LIST
. { #TRAPDOOR$E991 }
. LIST#
  $94A5,$04 Point #REGix at #N$5800 (attribute buffer).
  $94A9,$06 Point #REGhl at the first display buffer (#R$5B00), and #REGde at
. the second one.
  $94AF,$07 Jump to #R$94B7 if the first buffer is the primary one.
  $94B6,$01 Swap the two buffers over.
N $94B7 From here, #REGhl is the primary buffer and #REGiy is the other one.
@ $94B7 label=Draw_DisplayBuffer_Start
  $94B7,$03 Copy the address of the other buffer to #REGiy (using the stack).
N $94BA Compare the cell with the one that was drawn last time.
@ $94BA label=Draw_DisplayBuffer_Loop
  $94BA,$01 Fetch the graphic set.
  $94BB,$01 Move on to the tile.
  $94BC,$04 Jump to #R$94FE if the cell is empty.
  $94C0,$05 Jump to #R$9508 if the cell is outside the room (#N$FF).
  $94C5,$01 Store the graphic set in #REGb.
  $94C6,$02 Start counting the bytes that haven't changed.
  $94C8,$06 Jump to #R$94CF if the graphic set has changed.
  $94CE,$01 Count this byte as the same.
N $94CF The tile comes next.
@ $94CF label=Draw_DisplayBuffer_Tile
  $94CF,$01 Fetch the tile.
  $94D0,$04 Jump to #R$94FE if there is no tile.
  $94D4,$01 Store the tile in #REGc.
  $94D5,$06 Jump to #R$94DC if the tile has changed.
  $94DB,$01 Count this byte as the same.
N $94DC The attribute comes last. The cell can only be skipped if all three
. bytes are the same.
@ $94DC label=Draw_DisplayBuffer_Attribute
  $94DC,$01 Move on to the attribute.
  $94DD,$07 Jump to #R$94E9 if the attribute has changed.
  $94E4,$05 Jump to #R$94EE if the other two bytes are the same as well.
N $94E9 Something has changed, so draw the cell again.
@ $94E9 label=Draw_DisplayBuffer_DrawTile
  $94E9,$01 Stash the buffer address on the stack.
  $94EA,$03 Call #R$950C.
  $94ED,$01 Restore the buffer address from the stack.
@ $94EE label=Draw_DisplayBuffer_Next
  $94EE,$03 Move on to the next cell.
  $94F1,$05 Return if this is the end of the screen.
  $94F6,$05 Move on to the next cell of the other buffer.
  $94FB,$03 Jump to #R$94BA.
N $94FE An empty cell only needs its attribute.
@ $94FE label=Draw_DisplayBuffer_Empty
  $94FE,$01 Move on to the attribute.
  $94FF,$06 Write the attribute to the screen, with bit 6 set to make it bright.
  $9505,$03 Jump to #R$94EE.
N $9508 Leave cells alone when they are outside the room.
@ $9508 label=Draw_DisplayBuffer_Outside
  $9508,$01 Move on to the attribute.
  $9509,$03 Jump to #R$94EE.

c $950C Draw Tile
@ $950C label=Draw_Tile
D $950C Draws one tile on the screen. Bit 7 of the attribute is set for a tile
. that has to be mirrored.
R $950C A Attribute
R $950C B Graphic set
R $950C C Tile
R $950C IX Attribute buffer address of the cell
E $950C View the equivalent code in;
. #LIST
. { #TRAPDOOR$E9EF }
. LIST#
  $950C,$05 Write the attribute to the screen, with bit 6 set to make it bright.
  $9511,$0B Find the address of the graphic set in the table at #R$E546.
  $951C,$06 Add eight times the tile number, to find the tile.
  $9522,$01 Swap the addresses, so that #REGde holds the address of the tile.
  $9523,$03 Copy the attribute buffer address to #REGhl (using the stack).
  $9526,$04 Multiply the high byte by eight.
  $952A,$02,b$01 Keep only bits 0-1, 3-4 and 6, to get the high byte of the
. screen buffer address.
  $952C,$01 Store the result in #REGh.
  $952D,$01 Swap the addresses, so that #REGde holds the screen address and
. #REGhl the tile.
  $952E,$07 Jump to #R$953E if the tile has to be mirrored.
  $9535,$02 There are #N$08 rows of pixels.
N $9537 The tile can be copied as it is.
@ $9537 label=Draw_Tile_Loop
  $9537,$02 Copy one row of pixels to the screen.
  $9539,$02 Move on to the next row.
  $953B,$02 Decrease the row counter by one and loop back to #R$9537 until the
. tile is complete.
  $953D,$01 Return.
N $953E The tile has to be mirrored, so each row of pixels is reversed.
@ $953E label=Draw_Tile_Mirrored
  $953E,$04 Clear bit 7 of the attribute, so that the cell doesn't flash.
  $9542,$02 There are #N$08 rows of pixels.
@ $9544 label=Draw_Tile_Mirrored_Loop
  $9544,$01 Stash the row counter on the stack.
  $9545,$01 Fetch one row of pixels.
  $9546,$01 Stash the tile address on the stack.
  $9547,$08 Look up the mirrored version of the row in the table at #R$E562.
  $954F,$01 Restore the tile address from the stack.
  $9550,$01 Write the mirrored row to the screen.
  $9551,$02 Move on to the next row.
  $9553,$01 Restore the row counter from the stack.
  $9554,$02 Decrease the row counter by one and loop back to #R$9544 until the
. tile is complete.
  $9556,$01 Return.

g $9557 Random Number
@ $9557 label=RandomNumber
D $9557 The last random number, and the number of values to choose from.
W $9557,$02
B $9559,$01

c $955A Get Random Number
@ $955A label=Get_RandomNumber
D $955A Generates a random number.
R $955A A Number of possible values, where anything less than #N$02 counts as #N$02
R $955A O:A Random number, from zero up to one less than the number of values
E $955A View the equivalent code in;
. #LIST
. { #TRAPDOOR$EAE5 }
. LIST#
  $955A,$05 Jump to #R$9561 if there are at least #N$02 possible values.
  $955F,$02 Use #N$02 instead.
N $9561 The number of values is at least #N$02 by now.
@ $9561 label=Get_RandomNumber_Start
  $9561,$03 Write the number of values to *#R$9559.
  $9564,$03 Stash #REGhl, #REGde and #REGbc on the stack.
N $9567 Multiply the last random number by #N($FD), and find the remainder after
. dividing by #N$10001.
  $9567,$04 Fetch the last random number.
  $956B,$04 Set #REGa and #REGhl to #N$0100 times the number, plus #N$FD.
  $956F,$09 Subtract the number three times.
  $9578,$05 Subtract the top byte of the result from the rest of it.
  $957D,$03 Jump to #R$9581 if the result isn't negative.
  $9580,$01 Add one to correct it.
@ $9581 label=Get_RandomNumber_Save
  $9581,$03 Save the new random number.
N $9584 Scale it by the number of values, by counting how often it overflows
. when it is added to itself.
  $9584,$02 Copy the random number to #REGde (using the stack).
  $9586,$05 Set a counter of one less than the number of values.
  $958B,$01 Start from #N$00.
N $958C Each overflow adds one to the result, which starts at zero.
@ $958C label=Get_RandomNumber_Loop
  $958C,$01 Add the random number to the total.
  $958D,$03 Jump to #R$9591 if the total hasn't overflowed.
  $9590,$01 Count the overflow.
@ $9591 label=Get_RandomNumber_Next
  $9591,$02 Decrease the counter by one and loop back to #R$958C until it is
. zero.
  $9593,$03 Restore #REGbc, #REGde and #REGhl from the stack.
  $9596,$01 Return.

c $9597 Find Obstacle On Right
@ $9597 label=Find_ObstacleOnRight
D $9597 Looks for an entity that stops the one at #REGix from moving to the
. right.
R $9597 IX Address of the state data for the entity that is moving
R $9597 O:F Carry flag set if there is nothing in the way
R $9597 O:A Type of the obstacle
R $9597 O:IY Address of the state data for the obstacle
E $9597 View the equivalent code in;
. #LIST
. { #TRAPDOOR$F38D }
. LIST#
  $9597,$03 Each entity uses #N($000C,$04,$04) bytes.
  $959A,$04 Point #REGiy at the first complex entity.
N $959E Check every complex entity in turn.
@ $959E label=Find_ObstacleOnRight_Loop
  $959E,$07 Jump to #R$95A7 if there are more entities to check.
  $95A5,$01 Set the carry flag to show that nothing was found.
  $95A6,$01 Return.
N $95A7 Rule out any entity that can't be in the way.
@ $95A7 label=Find_ObstacleOnRight_Test
  $95A7,$08 Jump to #R$960C if it is in a different room.
  $95AF,$03 Load #REGa with the second set of flags.
  $95B2,$02,b$01 Keep only bits 3-4.
  $95B4,$03 Jump to #R$960C if it is being carried, or is on a surface.
  $95B7,$03 Load #REGa with the contact flags.
  $95BA,$02,b$01 Keep only bit 5.
  $95BC,$03 Jump to #R$960C if it can't be touched from this side.
  $95BF,$09 Jump to #R$960C if its left edge isn't right next to the moving
. entity.
  $95C8,$08 Jump to #R$960C if it is the moving entity itself.
  $95D0,$04 Jump to #R$95EB if it isn't part of the scenery (#N$32).
N $95D4 Scenery covers a range of depths.
  $95D4,$06 Jump to #R$95E1 if it has no maximum depth.
  $95DA,$05 Jump to #R$960C if the moving entity is further back than that.
  $95DF,$02 Jump to #R$95F3.
N $95E1 Scenery with no maximum depth blocks anything that is level with it or
. further back.
@ $95E1 label=Find_ObstacleOnRight_NoMaximum
  $95E1,$08 Jump to #R$960C if the moving entity is closer than the scenery.
  $95E9,$02 Jump to #R$95F3.
N $95EB Any other entity has to be at exactly the same depth.
@ $95EB label=Find_ObstacleOnRight_Depth
  $95EB,$08 Jump to #R$960C if the two depths are different.
N $95F3 The depths match, so see whether the heights overlap.
@ $95F3 label=Find_ObstacleOnRight_Height
  $95F3,$08 Jump to #R$960C if it is completely below the moving entity.
  $95FB,$08 Jump to #R$960C if it is completely above the moving entity.
  $9603,$01 Reset the carry flag to show that something was found.
  $9604,$04 Write the address of the obstacle to *#R$6DBE.
  $9608,$03 Return with its type in #REGa.
  $960B,$01 Return.
@ $960C label=Find_ObstacleOnRight_Next
  $960C,$02 Move on to the next entity.
  $960E,$02 Jump to #R$959E.

c $9610 Find Obstacle On Left
@ $9610 label=Find_ObstacleOnLeft
D $9610 Looks for an entity that stops the one at #REGix from moving to the
. left.
R $9610 IX Address of the state data for the entity that is moving
R $9610 O:F Carry flag set if there is nothing in the way
R $9610 O:A Type of the obstacle
R $9610 O:IY Address of the state data for the obstacle
E $9610 View the equivalent code in;
. #LIST
. { #TRAPDOOR$F32A }
. LIST#
  $9610,$03 Each entity uses #N($000C,$04,$04) bytes.
  $9613,$04 Point #REGiy at the first complex entity.
N $9617 Check every complex entity in turn.
@ $9617 label=Find_ObstacleOnLeft_Loop
  $9617,$07 Jump to #R$9620 if there are more entities to check.
  $961E,$01 Set the carry flag to show that nothing was found.
  $961F,$01 Return.
N $9620 Rule out any entity that can't be in the way.
@ $9620 label=Find_ObstacleOnLeft_Test
  $9620,$08 Jump to #R$9686 if it is in a different room.
  $9628,$09 Jump to #R$9686 if its right edge isn't right next to the moving
. entity.
  $9631,$03 Load #REGa with the second set of flags.
  $9634,$02,b$01 Keep only bits 3-4.
  $9636,$03 Jump to #R$9686 if it is being carried, or is on a surface.
  $9639,$03 Load #REGa with the contact flags.
  $963C,$02,b$01 Keep only bit 4.
  $963E,$03 Jump to #R$9686 if it can't be touched from this side.
  $9641,$09 Jump to #R$9686 if it is the moving entity itself.
  $964A,$04 Jump to #R$9665 if it isn't part of the scenery (#N$32).
N $964E Scenery covers a range of depths.
  $964E,$06 Jump to #R$965B if it has no maximum depth.
  $9654,$05 Jump to #R$9686 if the moving entity is further back than that.
  $9659,$02 Jump to #R$966D.
N $965B Scenery with no maximum depth blocks anything that is level with it or
. further back.
@ $965B label=Find_ObstacleOnLeft_NoMaximum
  $965B,$08 Jump to #R$9686 if the moving entity is closer than the scenery.
  $9663,$02 Jump to #R$966D.
N $9665 Any other entity has to be at exactly the same depth.
@ $9665 label=Find_ObstacleOnLeft_Depth
  $9665,$08 Jump to #R$9686 if the two depths are different.
N $966D The depths match, so see whether the heights overlap.
@ $966D label=Find_ObstacleOnLeft_Height
  $966D,$08 Jump to #R$9686 if it is completely below the moving entity.
  $9675,$08 Jump to #R$9686 if it is completely above the moving entity.
  $967D,$01 Reset the carry flag to show that something was found.
  $967E,$04 Write the address of the obstacle to *#R$6DBE.
  $9682,$03 Return with its type in #REGa.
  $9685,$01 Return.
@ $9686 label=Find_ObstacleOnLeft_Next
  $9686,$02 Move on to the next entity.
  $9688,$02 Jump to #R$9617.

c $968A Find Entity In Front
@ $968A label=Find_EntityInFront
D $968A Looks for an entity that overlaps the one at #REGix at the same depth.
. To carry on looking after finding one, #R$96EB starts from the next entity.
R $968A IX Address of the state data for the entity that is looking
R $968A O:F Carry flag set if there is nothing there
R $968A O:A Type of the entity that was found
R $968A O:IY Address of the state data for the entity that was found
E $968A View the equivalent code in;
. #LIST
. { #TRAPDOOR$F2C2 }
. LIST#
  $968A,$04 Point #REGiy at the first complex entity.
  $968E,$03 Each entity uses #N($000C,$04,$04) bytes.
N $9691 Check every complex entity in turn.
@ $9691 label=Find_EntityInFront_Loop
  $9691,$07 Jump to #R$969A if there are more entities to check.
  $9698,$01 Set the carry flag to show that nothing was found.
  $9699,$01 Return.
N $969A Rule out any entity that can't be used, or that doesn't overlap.
@ $969A label=Find_EntityInFront_Test
  $969A,$08 Jump to #R$96EE if it is in a different room.
  $96A2,$08 Jump to #R$96EE if it is at a different depth.
  $96AA,$08 Jump to #R$96EE if it is the entity that is looking.
  $96B2,$03 Load #REGa with the second set of flags.
  $96B5,$02,b$01 Keep only bits 3-4.
  $96B7,$03 Jump to #R$96EE if it is being carried, or is on a surface.
  $96BA,$03 Load #REGa with the contact flags.
  $96BD,$02,b$01 Keep only bit 6.
  $96BF,$03 Jump to #R$96EE if it can't be used from behind.
  $96C2,$08 Jump to #R$96EE if it is completely below.
  $96CA,$08 Jump to #R$96EE if it is completely above.
  $96D2,$08 Jump to #R$96EE if it is completely to the right.
  $96DA,$08 Jump to #R$96EE if it is completely to the left.
  $96E2,$01 Reset the carry flag to show that something was found.
  $96E3,$04 Write the address of the entity to *#R$6DBE.
  $96E7,$03 Return with its type in #REGa.
  $96EA,$01 Return.
N $96EB This entry point carries on from the entity at #REGiy.
@ $96EB label=Find_EntityInFront_Continue
  $96EB,$03 Each entity uses #N($000C,$04,$04) bytes.
@ $96EE label=Find_EntityInFront_Next
  $96EE,$02 Move on to the next entity.
  $96F0,$02 Jump to #R$9691.

c $96F2 Find Entity Behind
@ $96F2 label=Find_EntityBehind
D $96F2 Looks for an entity that overlaps the one at #REGix and can be used from
. in front. #R$96F2 looks at the same depth, and #R$96F6 looks one step further
. back. To carry on looking after finding one, #R$9751 starts from the next
. entity.
R $96F2 IX Address of the state data for the entity that is looking
R $96F2 O:F Carry flag set if there is nothing there
R $96F2 O:A Type of the entity that was found
R $96F2 O:IY Address of the state data for the entity that was found
E $96F2 View the equivalent code in;
. #LIST
. { #R$96F2: #TRAPDOOR$F25F }
. { #R$96F6: #TRAPDOOR$F25B }
. LIST#
  $96F2,$02 Look at the same depth.
  $96F4,$02 Jump to #R$96F8.
N $96F6 This entry point looks one step further back.
@ $96F6 label=Find_EntityOneStepBehind
  $96F6,$02 Look one step further back.
N $96F8 Start from the last entity.
@ $96F8 label=Find_EntityBehind_Start
  $96F8,$03 Work backwards through the entities, which use #N($000C,$04,$04)
. bytes each.
  $96FB,$04 Point #REGiy at the last complex entity.
N $96FF Rule out any entity that can't be used, or that doesn't overlap.
@ $96FF label=Find_EntityBehind_Loop
  $96FF,$08 Jump to #R$9754 if it is in a different room.
  $9707,$09 Jump to #R$9754 if it isn't at the right depth.
  $9710,$08 Jump to #R$9754 if it is the entity that is looking.
  $9718,$03 Load #REGa with the second set of flags.
  $971B,$02,b$01 Keep only bits 3-4.
  $971D,$03 Jump to #R$9754 if it is being carried, or is on a surface.
  $9720,$03 Load #REGa with the contact flags.
  $9723,$02,b$01 Keep only bit 7.
  $9725,$03 Jump to #R$9754 if it can't be used from in front.
  $9728,$08 Jump to #R$9754 if it is completely below.
  $9730,$08 Jump to #R$9754 if it is completely above.
  $9738,$08 Jump to #R$9754 if it is completely to the right.
  $9740,$08 Jump to #R$9754 if it is completely to the left.
  $9748,$01 Reset the carry flag to show that something was found.
  $9749,$04 Write the address of the entity to *#R$6DBE.
  $974D,$03 Return with its type in #REGa.
  $9750,$01 Return.
N $9751 This entry point carries on from the entity at #REGiy.
@ $9751 label=Find_EntityBehind_Continue
  $9751,$03 Work backwards through the entities.
@ $9754 label=Find_EntityBehind_Next
  $9754,$08 Jump to #R$9761 if this was the first entity (the byte before it is
. #N$FE).
  $975C,$02 Move back to the previous entity.
  $975E,$03 Jump to #R$96FF.
N $9761 There are no more entities to check.
@ $9761 label=Find_EntityBehind_Fail
  $9761,$01 Set the carry flag to show that nothing was found.
  $9762,$01 Return.

c $9763 Compare With Middle Of Entity
@ $9763 label=Compare_WithMiddleOfEntity
D $9763 Compares the position of the entity at #REGix with the middle of the
. last one that it touched.
R $9763 IX Address of the state data for the entity
R $9763 O:F Zero flag set if they line up, carry flag set if the middle is to the left
  $9763,$04 Point #REGiy at the entity that was touched.
  $9767,$0C Find the column just to the left of its middle.
  $9773,$03 Compare this with the left edge of the entity at #REGix.
  $9776,$01 Return.

c $9777 Enter Room On Right
@ $9777 label=Enter_RoomOnRight
D $9777 Moves an entity into the room on the right, with any object that it is
. carrying.
R $9777 B Room to enter
R $9777 IX Address of the state data for the entity
  $9777,$03 Call #R$9781.
  $977A,$03 Call #R$97B6.
  $977D,$03 Call #R$A076.
  $9780,$01 Return.
N $9781 Change the room, and the horizontal position.
@ $9781 label=Enter_RoomOnRight_SetPosition
  $9781,$07 Find how far the entity is from the right-hand edge of this room.
  $9788,$03 Call #R$97DD.
  $978B,$0A Place the entity the same distance outside the left-hand edge of the
. new room.
  $9795,$01 Return.

c $9796 Enter Room On Left
@ $9796 label=Enter_RoomOnLeft
D $9796 Moves an entity into the room on the left, with any object that it is
. carrying.
R $9796 B Room to enter
R $9796 IX Address of the state data for the entity
  $9796,$03 Call #R$97A0.
  $9799,$03 Call #R$97B6.
  $979C,$03 Call #R$A084.
  $979F,$01 Return.
N $97A0 Change the room, and the horizontal position.
@ $97A0 label=Enter_RoomOnLeft_SetPosition
  $97A0,$06 Find how far the entity is from the left-hand edge of this room.
  $97A6,$03 Call #R$97DD.
  $97A9,$0C Place the entity the same distance outside the right-hand edge of
. the new room.
  $97B5,$01 Return.

c $97B6 Set Entity On Floor
@ $97B6 label=Set_EntityOnFloor
D $97B6 Works out the height of an entity from its depth and the floor of its
. new room. If it is Flunky, this also sets up the display for the room.
R $97B6 IX Address of the state data for the entity
  $97B6,$07 Store the height of the entity in #REGe.
  $97BD,$0D Find the row for the feet, from the height of the room and the depth
. of the entity.
  $97CA,$07 Write the new positions of the bottom and the top of the entity.
  $97D1,$06 Return if it isn't Flunky.
  $97D7,$01 Stash the script pointer on the stack.
  $97D8,$03 Call #R$93CA.
  $97DB,$01 Restore the script pointer from the stack.
  $97DC,$01 Return.

c $97DD Change Room Of Entity
@ $97DD label=Change_RoomOfEntity
D $97DD Moves an entity into another room, and fetches the dimensions of that
. room.
R $97DD B Room to enter
R $97DD IX Address of the state data for the entity
R $97DD O:E Width of the entity
  $97DD,$04 Write the new room to *#REGix+#N$00.
  $97E1,$02 Stash #REGhl and #REGde on the stack.
  $97E3,$03 Call #R$93A4.
  $97E6,$02 Restore #REGde and #REGhl from the stack.
  $97E8,$07 Store the width of the entity in #REGe.
  $97EF,$01 Return.

c $97F0 Find Room On Right
@ $97F0 label=Find_RoomOnRight
D $97F0 Looks for the room that is to the right of another. #R$97F0 uses the
. list at *#R$6D7D, and #R$97F6 uses the one at *#R$6D7B.
R $97F0 D Room to start from (only for #R$97F0)
R $97F0 IX Address of the state data for the entity (only for #R$97F6)
R $97F0 O:B Room on the right
R $97F0 O:F Zero flag set if there isn't one
  $97F0,$04 Point #REGiy at the list of connected rooms.
  $97F4,$02 Jump to #R$97FD.
N $97F6 This entry point looks for the room that joins the side of this one.
@ $97F6 label=Find_RoomOnRight_OfEntity
  $97F6,$03 Start from the room that the entity is in.
  $97F9,$04 Point #REGiy at the list of connected rooms.
N $97FD Each pair holds a left-hand room and then a right-hand room.
@ $97FD label=Find_RoomOnRight_Loop
  $97FD,$06 Return if this is the end of the list.
  $9803,$03 Jump to #R$980C if the left-hand room of this pair isn't the one to
. start from.
  $9806,$03 Return with the right-hand room of the pair in #REGb.
  $9809,$02 Reset the zero flag to show that there is a room.
  $980B,$01 Return.
@ $980C label=Find_RoomOnRight_Next
  $980C,$04 Move on to the next pair of rooms.
  $9810,$02 Jump to #R$97FD.

c $9812 Find Room On Left
@ $9812 label=Find_RoomOnLeft
D $9812 Looks for the room that is to the left of another. #R$9812 uses the list
. at *#R$6D7D, and #R$9818 uses the one at *#R$6D7B.
R $9812 D Room to start from (only for #R$9812)
R $9812 IX Address of the state data for the entity (only for #R$9818)
R $9812 O:B Room on the left
R $9812 O:F Zero flag set if there isn't one
  $9812,$04 Point #REGiy at the list of connected rooms.
  $9816,$02 Jump to #R$981F.
N $9818 This entry point looks for the room that joins the side of this one.
@ $9818 label=Find_RoomOnLeft_OfEntity
  $9818,$03 Start from the room that the entity is in.
  $981B,$04 Point #REGiy at the list of connected rooms.
N $981F Compare the right-hand rooms this time, because this is looking for the
. left-hand one.
@ $981F label=Find_RoomOnLeft_Start
  $981F,$02 Move to the right-hand room of the first pair.
@ $9821 label=Find_RoomOnLeft_Loop
  $9821,$06 Return if this is the end of the list.
  $9827,$03 Jump to #R$9830 if the right-hand room of this pair isn't the one to
. start from.
  $982A,$03 Return with the left-hand room of the pair in #REGb.
  $982D,$02 Reset the zero flag to show that there is a room.
  $982F,$01 Return.
@ $9830 label=Find_RoomOnLeft_Next
  $9830,$04 Move on to the next pair of rooms.
  $9834,$02 Jump to #R$9821.

c $9836 Draw Entities
@ $9836 label=PopulatePrimaryDisplay_LayoutData
D $9836 Draws every entity in the current room into the primary display buffer.
. It starts with those at the back of the room, so that the closer ones cover
. them.
E $9836 View the equivalent code in;
. #LIST
. { #TRAPDOOR$E6DB }
. LIST#
  $9836,$06 #HTML(Self-modifying code; alter the value for the
. <code>LD HL</code> instruction at #R$98C8 with the address at #R$6DC6.)
  $983C,$04 Start from the depth of the room at *#R$6D9F, which is the furthest
. back.
  $9840,$04 Fetch the current room from *#R$6D8A.
  $9844,$02 Set the high byte of the entry length to #N$00.
N $9846 Start drawing simple entities.
@ $9846 label=DrawSimpleEntities
  $9846,$04 Point #REGix at the simple entities at *#R$6D6F.
  $984A,$02 Each simple entity uses #N$06 bytes.
N $984C The simple entities are followed by the complex ones, with a marker
. after each group.
@ $984C label=DrawSimpleEntities_Loop
  $984C,$03 Fetch the room of this entity, or a marker.
  $984F,$04 Jump to #R$9874 if this is the end of the complex entities (#N$FF).
  $9853,$04 Jump to #R$985E if this isn't the end of the simple entities
. (#N$FE).
N $9857 Switch to the complex entities, which are twice as long.
  $9857,$02 Double the length of an entry, to #N$0C bytes.
  $9859,$02 Move past the marker to the first complex entity.
  $985B,$03 Fetch the room of this entity.
N $985E Only draw the entity if it is in this room, and at the depth being
. drawn.
  $985E,$03 Jump to #R$9870 if it is in a different room.
  $9861,$06 Jump to #R$9870 if it is at a different depth.
  $9867,$01 Switch to the shadow registers.
  $9868,$02 Stash #REGix on the stack.
  $986A,$03 Call #R$9878.
  $986D,$02 Restore #REGix from the stack.
  $986F,$01 Switch back to the normal registers.
@ $9870 label=PrimaryDisplay_NextData
  $9870,$02 Move on to the next entity.
  $9872,$02 Jump to #R$984C.
N $9874 Everything at this depth has been drawn, so move closer to the front.
@ $9874 label=DecreaseDepth
  $9874,$01 Decrease the depth by one.
  $9875,$02 Jump to #R$9846 until every depth has been drawn.
  $9877,$01 Return.

c $9878 Draw Entity
@ $9878 label=Draw_Entity
D $9878 Draws one entity into the primary display buffer.
R $9878 IX Address of complex state data for an entity
E $9878 View the equivalent code in;
. #LIST
. { #TRAPDOOR$E71D }
. LIST#
  $9878,$06 Fetch the address of the layout for the entity.
  $987E,$09 Work out the starting row from the top of the room at *#R$6DA2 and
. the top edge of the entity.
  $9887,$09 Work out the starting column from the left of the room at *#R$6DA0
. and the left edge of the entity.
  $9890,$03 Write the base position to *#R$6DCA and *#R$6DCB.
  $9893,$03 Copy the layout address to #REGix (using the stack).
  $9896,$02 The display buffer address hasn't been worked out yet.
  $9898,$02 Jump to #R$989E to draw the layout.

c $989A Process Layout
@ $989A label=Process_Layout
D $989A Works through the graphic layout data for an entity. Each entry is
. either an instruction, or a tile with an attribute and a movement. #R$989A
. moves past two bytes first, and #R$989C moves past one.
R $989A B #N$01 if the display buffer address in #REGde is still right, or #N$00 if it has to be worked out again
R $989A H Column
R $989A IX Address of the graphic layout data
R $989A L Row
E $989A View the equivalent code in;
. #LIST
. { #R$989A: #TRAPDOOR$E73B }
. { #R$989E: #TRAPDOOR$E73F }
. LIST#
  $989A,$02 Move past one byte.
N $989C This entry point moves past a single byte.
@ $989C label=Process_Layout_SkipByte
  $989C,$02 Move past one byte.
N $989E This entry point starts from the current byte.
@ $989E label=Process_Layout_Next
  $989E,$08 Jump to #R$9945 if this is an instruction (#N$E6 or more).
N $98A6 Only draw the tile if it is on the screen.
  $98A6,$06 Jump to #R$9932 if the column is outside the screen.
  $98AC,$06 Jump to #R$9932 if the row is outside the screen.
  $98B2,$01 Stash the column and the row on the stack.
  $98B3,$04 Jump to #R$98CE if the display buffer address is still right.
  $98B7,$04 Multiply the column by three, because each cell uses three bytes.
  $98BB,$0D Find the offset of the row in the table at #R$9475.
N $98C8 The address in this instruction is set by #R$9836.
@ $98C8 label=Process_Layout_BufferAddress
  $98C8,$06 Add both offsets to the address of the primary display buffer, and
. store the result in #REGde.
N $98CE The display buffer address in #REGde is right by now.
@ $98CE label=Process_Layout_Cell
  $98CE,$05 Jump to #R$9931 if this cell is outside the room (#N$FF).
  $98D3,$05 Write the current graphic set to the display buffer.
  $98D8,$05 Write the tile to the display buffer.
  $98DD,$06 Jump to #R$98E8 if there is a current attribute.
  $98E3,$05 Otherwise, load the attribute from the layout data.
N $98E8 A tile without its own paper colour is drawn over whatever is behind it.
@ $98E8 label=Process_Layout_Attribute
  $98E8,$07 Jump to #R$990A if the tile is to be mirrored, which keeps the
. attribute as it is.
  $98EF,$01 Store the attribute in #REGl.
  $98F0,$02,b$01 Keep only bits 3-5.
  $98F2,$01 Restore the attribute.
  $98F3,$03 Jump to #R$990A if it has its own paper colour.
N $98F6 Take the paper colour from whatever has already been drawn in this cell.
  $98F6,$02,b$01 Keep only bits 6-7.
  $98F8,$01 Store these in #REGb.
  $98F9,$01 Restore the attribute.
  $98FA,$02,b$01 Keep only bits 0-5.
  $98FC,$01 Store these in #REGc.
  $98FD,$06 Jump to #R$9906 if the tile that is there already isn't solid ink.
  $9903,$03 Move its ink colour to the position of the paper colour.
N $9906 Use the paper colour of the tile that is already there.
@ $9906 label=Process_Layout_Paper
  $9906,$02,b$01 Keep only bits 3-5.
  $9908,$02 Merge this with the rest of the attribute.
N $990A The attribute is ready, so finish the cell.
@ $990A label=Process_Layout_WriteAttribute
  $990A,$01 Write the attribute to the display buffer.
  $990B,$01 Restore the column and the row from the stack.
N $990C The last byte holds the movement to the next tile.
  $990C,$08 Jump to #R$9AF0 if the layout is complete (#N$FF).
  $9914,$02,b$01 Keep only bits 0-6.
  $9916,$02 Work out the movement from the byte.
  $9918,$03 Jump to #R$9927 if it is one column to the right.
N $991B A movement of less than #N$21 goes down to the next row.
@ $991B label=Process_Layout_Move
  $991B,$03 Jump to #R$991F if the next tile is on the same row.
  $991E,$01 Move down by one row.
N $991F The next tile could be anywhere, so forget the display buffer address.
@ $991F label=Process_Layout_MoveColumn
  $991F,$03 Add the movement to the column.
  $9922,$02 The display buffer address has to be worked out again.
  $9924,$03 Jump to #R$989A.
N $9927 The next tile is in the next cell along, so there is no need to work out
. its address.
@ $9927 label=Process_Layout_MoveRight
  $9927,$01 Move on to the next cell in the display buffer.
  $9928,$01 Move right by one column.
  $9929,$03 Jump to #R$9922 if the column has reached zero.
  $992C,$02 The display buffer address is still right.
  $992E,$03 Jump to #R$989A.
N $9931 Nothing is drawn in a cell that is outside the room.
@ $9931 label=Process_Layout_SkipCell
  $9931,$01 Restore the column and the row from the stack.
N $9932 This tile isn't drawn, but its movement still counts.
@ $9932 label=Process_Layout_SkipTile
  $9932,$07 Jump to #R$993B if there is a current attribute.
  $9939,$02 Move past the attribute in the layout data.
N $993B Work out where the next tile goes.
@ $993B label=Process_Layout_SkipMovement
  $993B,$03 Fetch the movement.
  $993E,$02,b$01 Keep only bits 0-6.
  $9940,$02 Work out the movement from the byte.
  $9942,$03 Jump to #R$991B.

c $9945 Jump Graphic Layout Routine
@ $9945 label=Jump_GraphicLayoutRoutine
D $9945 Runs an instruction from the graphic layout data, using the table at
. #R$995F.
R $9945 A Index of graphic layout data instruction
R $9945 IX Address of current graphic layout data instruction
E $9945 View the equivalent code in;
. #LIST
. { #TRAPDOOR$E7BB }
. LIST#
  $9945,$02 Move on to the first parameter.
  $9947,$02 Instructions are numbered from #N$E6.
  $9949,$04 Double the number, because each address uses two bytes.
  $994D,$01 Stash the column and the row on the stack.
  $994E,$03 Point #REGhl at #R$995F.
  $9951,$01 Find the entry for this instruction.
  $9952,$09 #HTML(Copy its address into the <code>JP</code> instruction at
. #R$995C.)
  $995B,$01 Restore the column and the row from the stack.
N $995C The operand of the instruction at #R$995C represents the addresses of
. the required graphic layout data handling routine.
. This is modified by the instructions at #R$9953 and #R$9958.
  $995C,$03 Jump to the routine for this instruction.

w $995F Table: Graphic Layout Instructions
@ $995F label=Table_GraphicLayoutInstructions
D $995F Routines for the instructions from #N$E6 to #N$FF in the graphic layout
. data.
E $995F View the equivalent code in;
. #LIST
. { #TRAPDOOR$E7D5 }
. LIST#
  $995F,$02 #N((#PC-$995F)/$02+$E6): #D(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
L $995F,$02,$1A

c $9993 Shoot Left
@ $9993 label=Layout_ShootLeft
D $9993 Layout instruction #N$E7: as #R$9997, but with the gun pointing to the
. left.
  $9993,$02 Set #REGd to #N($00), for left.
  $9995,$02 Jump to #R$9999.

c $9997 Shoot Right
@ $9997 label=Layout_ShootRight
D $9997 Layout instruction #N$E6: fires Flunky's gun to the right, if Diana has
. asked for her wig. The shot goes up at an angle. It knocks the wig down if it
. hits it, and makes it slide away if it only just misses.
  $9997,$02 Set #REGd to #N($01), for right.
N $9999 Both directions carry on from here.
@ $9999 label=Layout_Shoot
  $9999,$08 Jump to #R$9AF0 if Diana hasn't asked for her wig yet.
  $99A1,$02 Stash the layout address on the stack.
  $99A3,$0A Jump to #R$99B2 if Flunky hasn't fired since he last stopped.
  $99AD,$02 Restore the layout address from the stack.
  $99AF,$03 Jump to #R$9AF0.
N $99B2 Flunky has to stop before he can fire again.
@ $99B2 label=Layout_Shoot_Fire
  $99B2,$08 Set the shots in the layouts at #R$7981 and #R$7994 to their full
. length.
  $99BA,$04 Show that Flunky has fired.
  $99BE,$08 Jump to #R$9A30 if he isn't at the front of the room.
  $99C6,$04 Point #REGiy at #R$CE3D.
  $99CA,$07 Jump to #R$99D6 if this isn't Diana's room (#N$06).
  $99D1,$05 Call #R$92F7, keeping the room on the stack.
N $99D6 The shot can only hit the wig if it is in the same room.
@ $99D6 label=Layout_Shoot_TestWig
  $99D6,$05 Jump to #R$9A30 if the wig isn't in this room.
  $99DB,$01 Stash the column and the row on the stack.
  $99DC,$07 Point #REGhl at the second set of flags in #R$CE3D, and
. #REGix at #R$CEA9.
  $99E3,$08 Store the distance from the gun up to the wig in #REGe.
  $99EB,$04 Jump to #R$9A06 if the gun is pointing to the left.
N $99EF Compare the distance to the right with the distance upwards.
  $99EF,$09 Jump to #R$9A1B if the shot passes just to the left of the wig.
  $99F8,$04 Jump to #R$9A23 if it hits the wig.
  $99FC,$04 Jump to #R$9A23 if it hits the wig one column further on.
  $9A00,$04 Jump to #R$9A1F if it passes just to the right of the wig.
  $9A04,$02 Jump to #R$9A2D.
N $9A06 Compare the distance to the left with the distance upwards.
@ $9A06 label=Layout_Shoot_TestLeft
  $9A06,$09 Jump to #R$9A1F if the shot passes just to the right of the wig.
  $9A0F,$04 Jump to #R$9A23 if it hits the wig.
  $9A13,$04 Jump to #R$9A23 if it hits the wig one column further on.
  $9A17,$04 Jump to #R$9A2D if it doesn't pass just to the left of the wig.
N $9A1B The shot passed the left-hand side of the wig.
@ $9A1B label=Layout_Shoot_SlideRight
  $9A1B,$02 Make the wig slide to the right.
  $9A1D,$02 Jump to #R$9A2D.
N $9A1F The shot passed the right-hand side of the wig.
@ $9A1F label=Layout_Shoot_SlideLeft
  $9A1F,$02 Make the wig slide to the left.
  $9A21,$02 Jump to #R$9A2D.
N $9A23 The shot hit the wig.
@ $9A23 label=Layout_Shoot_Hit
  $9A23,$08 Cut both shots short, so that they stop at the wig.
  $9A2B,$02 Make the wig fall.
N $9A2D #R$D6C5 uses these flags to choose how the wig reacts.
@ $9A2D label=Layout_Shoot_WakeWig
  $9A2D,$02 Show that the wig has been shot at.
  $9A2F,$01 Restore the column and the row from the stack.
N $9A30 Every shot makes a sound, even if it misses.
@ $9A30 label=Layout_Shoot_Finish
  $9A30,$02 Restore the layout address from the stack.
N $9A32 #HTML(#AUDIO0(flunky-shot.wav)(#INCLUDE(FlunkyShot)))
  $9A32,$05 Request sound #N$04 using #R$D899.
  $9A37,$03 Jump to #R$989E.

c $9A3A Jump If Flunky Hit
@ $9A3A label=Layout_JumpIfFlunkyHit
D $9A3A Layout instruction #N$EB: moves to the address in the next word if
. Flunky has been hit.
  $9A3A,$0B Jump to #R$9B2F if Flunky has been hit.
  $9A45,$02 The display buffer address has to be worked out again.
  $9A47,$03 Jump to #R$989A to move past the address.

c $9A4A Jump If Flunky Carrying
@ $9A4A label=Layout_JumpIfFlunkyCarrying
D $9A4A Layout instruction #N$FC: moves to the address in the next word if
. Flunky is carrying something.
E $9A4A View the equivalent code in;
. #LIST
. { #TRAPDOOR$E959 }
. LIST#
  $9A4A,$0B Jump to #R$9B2F if Flunky is carrying something.
  $9A55,$02 The display buffer address has to be worked out again.
  $9A57,$03 Jump to #R$989A to move past the address.

c $9A5A Skip Random Entries
@ $9A5A label=Layout_SkipRandomEntries
D $9A5A Layout instruction #N$EA: carries on from a random place in the list of
. two-byte entries that follows. The next byte is the number of places to choose
. from.
E $9A5A View the equivalent code in;
. #LIST
. { #TRAPDOOR$E819 }
. LIST#
  $9A5A,$06 Pick a random number using #R$955A.
  $9A60,$07 Move past the number of places, and twice this many bytes.
  $9A67,$03 Jump to #R$989E.

c $9A6A Set Sound
@ $9A6A label=Layout_SetSound
D $9A6A Layout instruction #N$ED: requests the sound in the next byte.
R $9A6A IX Address of first parameter in current graphic layout data instruction
R $9A6A O:B Do-not-recalculate-display-buffer-address flag (#N$00)
E $9A6A View the equivalent code in;
. #LIST
. { #TRAPDOOR$E82C }
. LIST#
  $9A6A,$03 Fetch the sound.
  $9A6D,$03 Request it using #R$D899.
  $9A70,$02 The display buffer address has to be worked out again.
  $9A72,$03 Jump to #R$989C to move past the sound.

c $9A75 Set Attribute
@ $9A75 label=Layout_SetAttribute
D $9A75 Layout instruction #N$F2: makes the next byte the current attribute,
. which is used for every tile until it is changed. If it is zero, each tile has
. its own attribute.
R $9A75 IX Address of first parameter in current graphic layout data instruction
R $9A75 O:B Do-not-recalculate-display-buffer-address flag (#N$00)
E $9A75 View the equivalent code in;
. #LIST
. { #TRAPDOOR$E835 }
. LIST#
  $9A75,$06 Write the attribute to *#R$6D97.
  $9A7B,$02 The display buffer address has to be worked out again.
  $9A7D,$03 Jump to #R$989C to move past the attribute.

c $9A80 Set Graphic Set
@ $9A80 label=Layout_SetGraphicSet
D $9A80 Layout instruction #N$F4: makes the next byte the current graphic set.
R $9A80 IX Address of first parameter in current graphic layout data instruction
R $9A80 O:B Do-not-recalculate-display-buffer-address flag (#N$00)
E $9A80 View the equivalent code in;
. #LIST
. { #TRAPDOOR$E83E }
. LIST#
  $9A80,$06 Write the graphic set to *#R$6D95.
  $9A86,$02 The display buffer address has to be worked out again.
  $9A88,$03 Jump to #R$989C to move past the graphic set.

c $9A8B Set Random Tile
@ $9A8B label=Layout_SetRandomTile
D $9A8B Layout instruction #N$EC: picks a value at random from the list that
. follows, and writes it over the first byte of the next entry, which is its
. tile. The next byte is the length of the list.
R $9A8B IX Address of first parameter in current graphic layout data instruction
R $9A8B O:B Do-not-recalculate-display-buffer-address flag (#N$00)
R $9A8B O:IX Address of next graphic layout data instruction to process
E $9A8B View the equivalent code in;
. #LIST
. { #TRAPDOOR$E847 }
. LIST#
  $9A8B,$02 Stash the layout address on the stack.
  $9A8D,$04 Fetch the number of values, and keep a copy in #REGe.
  $9A91,$07 Pick a position in the list at random using #R$955A.
  $9A98,$05 Fetch the value at that position.
  $9A9D,$02 Restore the layout address from the stack.
  $9A9F,$04 Move past the list to the next entry.
  $9AA3,$03 Write the value over the tile of that entry.
  $9AA6,$03 Jump to #R$989E.

c $9AA9 Change Tile After Delay
@ $9AA9 label=Layout_ChangeTileAfterDelay
D $9AA9 Layout instruction #N$F5: when the timer in the next byte runs out, this
. picks a value at random from a list and writes it over the tile of the next
. entry. The other two bytes are the starting value for the timer and the length
. of the list.
R $9AA9 IX Address of first parameter in current graphic layout data instruction
R $9AA9 O:B Do-not-recalculate-display-buffer-address flag (#N$00)
R $9AA9 O:IX Address of next graphic layout data instruction to process
E $9AA9 View the equivalent code in;
. #LIST
. { #TRAPDOOR$E909 }
. LIST#
  $9AA9,$02 The display buffer address has to be worked out again.
  $9AAB,$03 Decrease the timer by one.
  $9AAE,$02 Jump to #R$9AC0 if there is still some time left.
  $9AB0,$06 Restart the timer using #R$9ACF, and write the value that it picked
. over the tile of the next entry.
  $9AB6,$03 Jump to #R$989E.

c $9AB9 Change Attribute After Delay
@ $9AB9 label=Layout_ChangeAttributeAfterDelay
D $9AB9 Layout instruction #N$F6: as #R$9AA9, but this changes the attribute of
. the next entry instead of its tile.
R $9AB9 IX Address of first parameter in current graphic layout data instruction
R $9AB9 O:B Do-not-recalculate-display-buffer-address flag (#N$00)
R $9AB9 O:IX Address of next graphic layout data instruction to process
  $9AB9,$02 The display buffer address has to be worked out again.
  $9ABB,$03 Decrease the timer by one.
  $9ABE,$02 Jump to #R$9AC6 if the time has run out.
  $9AC0,$06 Move past the list using #R$9AE7, and jump to #R$989E.
  $9AC6,$06 Restart the timer using #R$9ACF, and write the value that it picked
. over the attribute of the next entry.
  $9ACC,$03 Jump to #R$989E.

c $9ACF Restart Layout Timer
@ $9ACF label=Restart_LayoutTimer
D $9ACF Sets the timer for #R$9AA9 or #R$9AB9 back to its starting value, and
. picks a value at random from the list. #R$9AE7 only moves past the list.
R $9ACF B Always zero
R $9ACF IX Current address in graphic layout data
  $9ACF,$06 Set the timer back to its starting value.
  $9AD5,$03 Fetch the number of values.
  $9AD8,$06 Pick a position in the list at random using #R$955A. The list starts
. after three other bytes.
  $9ADE,$02 Stash the layout address on the stack.
  $9AE0,$02 Move to that position.
  $9AE2,$03 Store the value in #REGe.
  $9AE5,$02 Restore the layout address from the stack.
  $9AE7,$08 Move past the timer and the list to the next entry.
  $9AEF,$01 Return.

c $9AF0 End Layout
@ $9AF0 label=Layout_End
D $9AF0 Layout instruction #N$FF: ends the layout, or goes back to the one that
. called it. The current attribute is cleared, and drawing carries on from the
. last base position at #R$6DCA.
R $9AF0 O:B Do-not-recalculate-display-buffer-address flag (#N$00)
R $9AF0 O:H Current x-coordinate
R $9AF0 O:L Current y-coordinate
E $9AF0 View the equivalent code in;
. #LIST
. { #TRAPDOOR$E866 }
. LIST#
  $9AF0,$04 Clear the current attribute at *#R$6D97.
  $9AF4,$03 Restore the base position from *#R$6DCA.
  $9AF7,$01 The display buffer address has to be worked out again.
  $9AF8,$01 Return.

c $9AF9 Move Position
@ $9AF9 label=Layout_MovePosition
D $9AF9 Layout instruction #N$FA: adds the next byte to the row, and the one
. after it to the column.
E $9AF9 View the equivalent code in;
. #LIST
. { #TRAPDOOR$E86E }
. LIST#
  $9AF9,$05 Add the first byte to the row.
  $9AFE,$05 Add the second byte to the column.
  $9B03,$02 The display buffer address has to be worked out again.
  $9B05,$03 Jump to #R$989A.

c $9B08 Move Base Position
@ $9B08 label=Layout_MoveBasePosition
D $9B08 Layout instruction #N$FE: as #R$9AF9, but the result also becomes the
. base position.
E $9B08 View the equivalent code in;
. #LIST
. { #TRAPDOOR$E87B }
. LIST#
  $9B08,$05 Add the first byte to the row.
  $9B0D,$05 Add the second byte to the column.
  $9B12,$03 Write the position to *#R$6DCA.
  $9B15,$02 The display buffer address has to be worked out again.
  $9B17,$03 Jump to #R$989A.

c $9B1A Call Layout
@ $9B1A label=Layout_CallLayout
D $9B1A Layout instruction #N$FB: draws the layout at the address in the next
. word, and then carries on with this one.
E $9B1A View the equivalent code in;
. #LIST
. { #TRAPDOOR$E88B }
. LIST#
  $9B1A,$06 Fetch the address of the other layout.
  $9B20,$02 Stash the layout address on the stack.
  $9B22,$03 Copy the address of the other layout to #REGix (using the stack).
  $9B25,$03 Call #R$989E.
  $9B28,$02 Restore the layout address from the stack.
  $9B2A,$02 The display buffer address has to be worked out again.
  $9B2C,$03 Jump to #R$989A to move past the address.

c $9B2F Jump To Layout
@ $9B2F label=Layout_JumpToLayout
D $9B2F Layout instruction #N$F8: carries on from the address in the next word.
R $9B2F IX Address of first parameter in current graphic layout data instruction
R $9B2F O:B Do-not-recalculate-display-buffer-address flag (#N$00)
R $9B2F O:IX Address of next graphic layout data instruction to process
E $9B2F View the equivalent code in;
. #LIST
. { #TRAPDOOR$E89E }
. LIST#
  $9B2F,$09 Carry on from the address in this word.
  $9B38,$02 The display buffer address has to be worked out again.
  $9B3A,$03 Jump to #R$989E.

c $9B3D Jump To Random Layout After Delay
@ $9B3D label=Layout_JumpToRandomLayoutAfterDelay
D $9B3D Layout instruction #N$F9: draws one layout from a list for a while, and
. then picks another at random. The next two bytes are the length of the list
. and the current choice. Each entry in the list has a timer, the longest time
. for it, and the address of its layout.
E $9B3D View the equivalent code in;
. #LIST
. { #TRAPDOOR$E8AA }
. LIST#
  $9B3D,$02 Stash the layout address on the stack.
  $9B3F,$0C Point #REGix at the current entry in the list.
  $9B4B,$05 Jump to #R$9B6E if there is still some time left for it.
N $9B50 Pick another entry.
  $9B50,$02 Restore the layout address from the stack.
  $9B52,$09 Pick an entry at random using #R$955A, and make it the current one.
  $9B5B,$07 Point #REGix at this entry.
  $9B62,$0A Pick a time at random using #R$955A, up to the longest one for this
. entry.
  $9B6C,$02 Jump to #R$9B6F.
N $9B6E Keep the current entry, because its timer is still running.
@ $9B6E label=Layout_JumpToRandomLayoutAfterDelay_Same
  $9B6E,$01 Discard the layout address from the stack.
N $9B6F Carry on with the layout for the chosen entry.
@ $9B6F label=Layout_JumpToRandomLayoutAfterDelay_Jump
  $9B6F,$09 Point #REGix at the layout for this entry.
  $9B78,$02 The display buffer address has to be worked out again.
  $9B7A,$03 Jump to #R$989E.

c $9B7D Jump To Next Layout
@ $9B7D label=Layout_JumpToNextLayout
D $9B7D Layout instruction #N$F3: carries on from the next address in a list,
. going back to the first one at the end. The next two bytes are the current
. choice and the length of the list.
R $9B7D IX Address of first parameter in current graphic layout data instruction
R $9B7D O:A Number of bytes in graphic layout data to skip over
E $9B7D View the equivalent code in;
. #LIST
. { #TRAPDOOR$E8E8 }
. LIST#
  $9B7D,$03 Fetch the current choice.
  $9B80,$01 Move on to the next one.
  $9B81,$05 Jump to #R$9B87 if this isn't past the end of the list.
  $9B86,$01 Go back to the first one.
  $9B87,$03 Save the new choice.
  $9B8A,$03 Double the choice, because each address uses two bytes, and skip the
. first two bytes.
N $9B8D Carry on from the address in that position of the list.
  $9B8D,$02 Jump to #R$9B98.

c $9B8F Jump To Random Layout
@ $9B8F label=Layout_JumpToRandomLayout
D $9B8F Layout instruction #N$F7: carries on from an address picked at random
. from a list. The next byte is the length of the list. #R$9B97 and #R$9B98 use
. a choice that has already been made.
R $9B8F A (Entry at #R$9B97) Number of words in graphic layout data to skip over
R $9B8F A (Entry at #R$9B98) Number of bytes in graphic layout data to skip over
R $9B8F IX Address of first parameter in current graphic layout data instruction
R $9B8F O:IX Address of next graphic layout data instruction to process
E $9B8F View the equivalent code in;
. #LIST
. { #TRAPDOOR$E943 }
. LIST#
  $9B8F,$03 Fetch the length of the list.
  $9B92,$02 Move on to the list.
  $9B94,$03 Pick an address at random using #R$955A.
  $9B97,$01 Double the choice, because each address uses two bytes.
  $9B98,$03 Copy this to #REGbc.
  $9B9B,$02 Move to the chosen address.
  $9B9D,$03 Jump to #R$9B2F to carry on from there.

c $9BA0 Jump By Width Of Object
@ $9BA0 label=Layout_JumpByWidthOfObject
D $9BA0 Layout instruction #N$FD: carries on from an address in a list, chosen
. by the width of the last object that Flunky picked up.
E $9BA0 View the equivalent code in;
. #LIST
. { #TRAPDOOR$E954 }
. LIST#
  $9BA0,$03 Fetch the width at *#R$6D9A.
  $9BA3,$02 Jump to #R$9B97.

c $9BA5 Start First Layout Loop
@ $9BA5 label=Layout_StartFirstLoop
D $9BA5 Layout instruction #N$EE: starts a loop, with the number of passes in
. the next byte. The end of the loop is marked by the instruction at #R$9BB6.
R $9BA5 IX Address of first parameter in current graphic layout data instruction
R $9BA5 O:B Do-not-recalculate-display-buffer-address flag (#N$00)
R $9BA5 O:IX Address of next graphic layout data instruction to process
E $9BA5 View the equivalent code in;
. #LIST
. { #TRAPDOOR$E7F9 }
. LIST#
  $9BA5,$06 Write the number of passes to *#R$6D93.
  $9BAB,$06 Write the address of the start of the loop to *#R$6DD7.
  $9BB1,$02 The display buffer address has to be worked out again.
  $9BB3,$03 Jump to #R$989E.

c $9BB6 End First Layout Loop
@ $9BB6 label=Layout_EndFirstLoop
D $9BB6 Layout instruction #N$EF: goes back to the start of the loop set by
. #R$9BA5 until all of the passes are complete.
R $9BB6 O:B Do-not-recalculate-display-buffer-address flag (#N$00)
R $9BB6 O:IX Address of next graphic layout data instruction to process
E $9BB6 View the equivalent code in;
. #LIST
. { #TRAPDOOR$E808 }
. LIST#
  $9BB6,$07 Decrease the number of passes by one.
  $9BBD,$02 The display buffer address has to be worked out again.
  $9BBF,$0A Jump to #R$989E, going back to the start of the loop at *#R$6DD7 if
. there are any passes left.

c $9BC9 Start Second Layout Loop
@ $9BC9 label=Layout_StartSecondLoop
D $9BC9 Layout instruction #N$F0: starts a loop, with the number of passes in
. the next byte. The end of the loop is marked by the instruction at #R$9BDA.
R $9BC9 IX Address of first parameter in current graphic layout data instruction
R $9BC9 O:B Do-not-recalculate-display-buffer-address flag (#N$00)
R $9BC9 O:IX Address of next graphic layout data instruction to process
E $9BC9 View the equivalent code in;
. #LIST
. { #TRAPDOOR$E7F9 }
. LIST#
  $9BC9,$06 Write the number of passes to *#R$6D94.
  $9BCF,$06 Write the address of the start of the loop to *#R$6DD9.
  $9BD5,$02 The display buffer address has to be worked out again.
  $9BD7,$03 Jump to #R$989E.

c $9BDA End Second Layout Loop
@ $9BDA label=Layout_EndSecondLoop
D $9BDA Layout instruction #N$F1: goes back to the start of the loop set by
. #R$9BC9 until all of the passes are complete.
R $9BDA O:B Do-not-recalculate-display-buffer-address flag (#N$00)
R $9BDA O:IX Address of next graphic layout data instruction to process
E $9BDA View the equivalent code in;
. #LIST
. { #TRAPDOOR$E808 }
. LIST#
  $9BDA,$07 Decrease the number of passes by one.
  $9BE1,$02 The display buffer address has to be worked out again.
  $9BE3,$03 Jump to #R$989E if all of the passes are complete.
  $9BE6,$07 Jump to #R$989E, going back to the start of the loop at *#R$6DD9.

c $9BED Skip Lost Lives
@ $9BED label=Layout_SkipLostLives
D $9BED Layout instruction #N$E9: moves past six bytes of layout data for each
. life that Flunky has lost, so that only the remaining ones are drawn.
  $9BED,$07 Jump to #R$9AF0 if there are no lives left.
  $9BF4,$04 Find the number of lives that have been lost.
  $9BF8,$04 Multiply this by six.
  $9BFC,$05 Move past this many bytes.
  $9C01,$03 Jump to #R$989E.

c $9C04 Jump By Position Of Wig
@ $9C04 label=Layout_JumpByPositionOfWig
D $9C04 Layout instruction #N$E8: carries on from one of three addresses. They
. are for when the wig is level with Flunky, to the right of him, and to the
. left of him.
  $9C04,$02 Stash the layout address on the stack.
  $9C06,$08 Point #REGix at #R$CE3D, and #REGiy at Flunky.
  $9C0E,$08 Jump to #R$9C21 if the wig is to the left of Flunky.
  $9C16,$08 Jump to #R$9C25 if the wig is to the right of Flunky.
  $9C1E,$01 Use the first address.
  $9C1F,$02 Jump to #R$9C27.
N $9C21 The wig is to the left of Flunky.
@ $9C21 label=Layout_JumpByPositionOfWig_Left
  $9C21,$02 Use the third address.
  $9C23,$02 Jump to #R$9C27.
N $9C25 The wig is to the right of Flunky.
@ $9C25 label=Layout_JumpByPositionOfWig_Right
  $9C25,$02 Use the second address.
@ $9C27 label=Layout_JumpByPositionOfWig_Jump
  $9C27,$02 Restore the layout address from the stack.
  $9C29,$03 Jump to #R$9B98.

w $9C2C Table of addresses of script handling routines
@ $9C2C label=TableScriptHandlers
D $9C2C #TABLE(default,centre,centre)
. { =h Opcode | =h Meaning }
. { #N$00 | Unused }
. #FOR$01,$50(n,{ #Nn |
. #LET(addr=$9C2C+n*$02)#D(#PEEK({addr})+#PEEK({addr}+$01)*$0100). })
. TABLE#
E $9C2C View the equivalent code in;
. #LIST
. { #TRAPDOOR$EB8C }
. LIST#
  $9C2C,$02 #N((#PC-$9C2C)/$02).
L $9C2C,$02,$51

c $9CCE Advance Script Instruction
@ $9CCE label=AdvanceScriptInstruction
D $9CCE Moves on to the next word of a script and processes it. A word of
. #N$0100 or more is the address of a layout, which is shown until the next go.
. Anything smaller is an instruction from the table at #R$9C2C. #R$9CD0
. processes the current word.
R $9CCE IX Address of complex state data for an entity
R $9CCE O:HL Current position in script data
E $9CCE View the equivalent code in;
. #LIST
. { #TRAPDOOR$EC2E }
. LIST#
  $9CCE,$02 Move on to the next word of the script.
N $9CD0 This entry point processes the current word.
@ $9CD0 label=ScriptInstruction
  $9CD0,$01 Look at the high byte of the word.
  $9CD1,$01 Fetch the high byte.
  $9CD2,$01 Move back to the low byte.
  $9CD3,$03 Jump to #R$9CE3 if the high byte is zero, because this is an
. instruction.
N $9CD6 The word is the address of a layout, so show it until the next go.
  $9CD6,$03 Write the script pointer to *#R$6DC4.
  $9CD9,$09 Write the address of the layout to the entity's state data.
  $9CE2,$01 Return.
N $9CE3 The word is an instruction, so run it.
@ $9CE3 label=ExecuteScript
  $9CE3,$01 Fetch the instruction.
  $9CE4,$01 Stash the script pointer on the stack.
  $9CE5,$03 Point #REGhl at #R$9C2C.
  $9CE8,$05 Find the entry for the instruction, which uses two bytes.
  $9CED,$03 Fetch the address of its routine.
  $9CF0,$01 Restore the script pointer from the stack.
  $9CF1,$02 Jump to the routine (using the stack).

c $9CF3 Light Fire Or Bomb
@ $9CF3 label=Script_LightFireOrBomb
D $9CF3 Script instruction #N$1E: lights whatever Flunky is touching with his
. matches. A bomb gets a burning fuse, and a fireplace moves on to its lit
. layout.
N $9CF3 #HTML(#AUDIO0(light-match.wav)(#INCLUDE(LightMatch)))
  $9CF3,$05 Request sound #N$0C using #R$D899.
  $9CF8,$04 Point #REGiy at whatever Flunky is touching.
  $9CFC,$07 Jump to #R$9D1C if it is the bomb (#N$09).
  $9D03,$04 Turn the unlit fire into a lit one (#N$2B).
  $9D07,$01 Stash the script pointer on the stack.
  $9D08,$10 Move its layout on by #N($0009,$04,$04) bytes, to the one with the
. flames.
  $9D18,$01 Restore the script pointer from the stack.
  $9D19,$03 Jump to #R$9CCE.
N $9D1C Flunky is lighting the bomb.
@ $9D1C label=Script_LightBomb
  $9D1C,$04 Show that the bomb is lit.
  $9D20,$04 Stop the bomb from fitting in a pocket.
  $9D24,$09 Change the layout to the one with a burning fuse, at #R$B32F.
  $9D2D,$03 Jump to #R$9CCE.

c $9D30 Pick Up Object
@ $9D30 label=Script_PickUpObject
D $9D30 Script instructions #N$12 and #N$13: makes the object that Flunky is
. touching the one that he is carrying.
E $9D30 View the equivalent code in;
. #LIST
. { #TRAPDOOR$F0E3 }
. LIST#
  $9D30,$08 Show that Flunky hasn't moved since he picked up the object.
  $9D38,$03 Call #R$A11D.
  $9D3B,$03 Jump to #R$9CCE.

c $9D3E Put Object On Surface
@ $9D3E label=Script_PutObjectOnSurface
D $9D3E Script instruction #N$1D: leaves the object being carried on top of a
. surface, such as a table, at the height in *#R$6D9D(#N$6D9E).
  $9D3E,$04 Point #REGiy at the object being carried.
  $9D42,$04 Show that the object isn't being carried any more.
  $9D46,$04 Show that the object is on a surface.
  $9D4A,$04 Show that Flunky's hands are empty.
  $9D4E,$07 Store the height of the object in #REGe.
  $9D55,$06 Place the bottom of the object on the surface.
  $9D5B,$04 Set the position of its top to match.
  $9D5F,$03 Jump to #R$9CCE.

c $9D62 Half Open Door
@ $9D62 label=Script_HalfOpenDoor
D $9D62 Script instruction #N$24: as #R$9D66, but with a sound.
N $9D62 #HTML(#AUDIO0(half-open-door.wav)(#INCLUDE(HalfOpenDoor)))
  $9D62,$02 Use sound #N$10.
  $9D64,$02 Jump to #R$9D67.

c $9D66 Half Open Door Quietly
@ $9D66 label=Script_HalfOpenDoorQuietly
D $9D66 Script instruction #N$1A: shows the door that the entity is using half
. open.
  $9D66,$01 Use no sound.
N $9D67 Both versions of this instruction carry on from here.
@ $9D67 label=Script_HalfOpenDoor_SetLayout
  $9D67,$03 Call #R$9D9E.
  $9D6A,$02 Jump to #R$9D71 if this is a door at the front of the room.
  $9D6C,$03 Use the layout at #R$7D2C.
  $9D6F,$02 Jump to #R$9D95.
N $9D71 A door at the front of the room has its own layout.
@ $9D71 label=Script_HalfOpenDoor_Front
  $9D71,$03 Use the layout at #R$7D32.
  $9D74,$02 Jump to #R$9D95.

c $9D76 Open Door
@ $9D76 label=Script_OpenDoor
D $9D76 Script instruction #N$25: as #R$9D7A, but with a sound.
N $9D76 #HTML(#AUDIO0(open-door.wav)(#INCLUDE(OpenDoor)))
  $9D76,$02 Use sound #N$11.
  $9D78,$02 Jump to #R$9D7B.

c $9D7A Open Door Quietly
@ $9D7A label=Script_OpenDoorQuietly
D $9D7A Script instruction #N$1B: shows the door that the entity is using fully
. open.
  $9D7A,$01 Use no sound.
N $9D7B Both versions of this instruction carry on from here.
@ $9D7B label=Script_OpenDoor_SetLayout
  $9D7B,$03 Call #R$9D9E.
  $9D7E,$02 Jump to #R$9D85 if this is a door at the front of the room.
  $9D80,$03 Use the layout at #R$7D41.
  $9D83,$02 Jump to #R$9D95.
N $9D85 A door at the front of the room has its own layout.
@ $9D85 label=Script_OpenDoor_Front
  $9D85,$03 Use the layout at #R$7D47.
  $9D88,$02 Jump to #R$9D95.

c $9D8A Close Door
@ $9D8A label=Script_CloseDoor
D $9D8A Script instruction #N$26: as #R$9D8E, but with a sound.
N $9D8A #HTML(#AUDIO0(close-door.wav)(#INCLUDE(CloseDoor)))
  $9D8A,$02 Use sound #N$0F.
  $9D8C,$02 Jump to #R$9D8F.

c $9D8E Close Door Quietly
@ $9D8E label=Script_CloseDoorQuietly
D $9D8E Script instruction #N$1C: shows the door that the entity is using
. closed.
  $9D8E,$01 Use no sound.
N $9D8F Both versions of this instruction carry on from here.
@ $9D8F label=Script_CloseDoor_SetLayout
  $9D8F,$03 Call #R$9D9E.
  $9D92,$03 Use the layout at #R$7CFF.
N $9D95 Every change to a door finishes here.
@ $9D95 label=Set_DoorLayout
  $9D95,$06 Write the address of the layout to the door's state data.
  $9D9B,$03 Jump to #R$9CCE.

c $9D9E Prepare Door
@ $9D9E label=Prepare_Door
D $9D9E Makes the sound for a door, and finds which door the entity is using.
R $9D9E A Sound to make, or zero for none
R $9D9E IX Address of the state data for the entity using the door
R $9D9E O:IY Address of the state data for the door
R $9D9E O:F Zero flag set if the door is at the front of the room
  $9D9E,$03 Request the sound using #R$D899.
  $9DA1,$03 Call #R$9FE9.
  $9DA4,$05 Compare the type of the door with #N$80.
  $9DA9,$01 Return.

c $9DAA Put Down Object
@ $9DAA label=Script_PutDownObject
D $9DAA Script instruction #N$14: leaves the object being carried on the floor,
. level with the feet of the entity.
  $9DAA,$02 Place the object level with the entity's feet.
  $9DAC,$03 Call #R$9DBA.
  $9DAF,$03 Jump to #R$9CCE.

c $9DB2 Put Down Object Further Back
@ $9DB2 label=Script_PutDownObjectFurtherBack
D $9DB2 Script instruction #N$15: leaves the object being carried on the floor,
. one character higher than the feet of the entity.
E $9DB2 View the equivalent code in;
. #LIST
. { #TRAPDOOR$F13E }
. LIST#
  $9DB2,$02 Place the object one character higher than the entity's feet.
  $9DB4,$03 Call #R$9DBA.
  $9DB7,$03 Jump to #R$9CCE.

c $9DBA Release Object
@ $9DBA label=Release_Object
D $9DBA Leaves the object that is being carried on the floor.
R $9DBA D Amount to add to the position of the entity's feet
R $9DBA IX Address of the state data for the entity
E $9DBA View the equivalent code in;
. #LIST
. { #TRAPDOOR$F13E }
. LIST#
  $9DBA,$05 Return if the entity isn't carrying anything.
  $9DBF,$04 Show that the entity's hands are empty.
  $9DC3,$04 Record that nothing is being carried.
  $9DC7,$08 Show that the object isn't being carried.
  $9DCF,$07 Store the height of the object in #REGe.
  $9DD6,$07 Place the bottom of the object on the floor.
  $9DDD,$04 Set the position of its top to match.
N $9DE1 In some of the rooms on level #N$02 the floor is higher at the front.
  $9DE1,$06 Return if this isn't level #N$02.
  $9DE7,$06 Return if this room is before room #N$0A.
  $9DED,$03 Return if this room is after room #N$0D.
  $9DF0,$06 Return if the object is near the back of the room.
  $9DF6,$06 Move the object up by one character.
  $9DFC,$01 Return.

c $9DFD Set Direction None
@ $9DFD label=Script_SetDirectionNone
D $9DFD Script instruction #N$0A: clears the direction of movement in the low
. four bits of *#REGix+#N$0B.
E $9DFD View the equivalent code in;
. #LIST
. { #TRAPDOOR$EF54 }
. LIST#
  $9DFD,$02 Use direction #N$00.
  $9DFF,$02 Jump to #R$9E1E.

c $9E01 Set Direction Right
@ $9E01 label=Script_SetDirectionRight
D $9E01 Script instruction #N$0C: sets the direction of movement to right (bit 0
. of *#REGix+#N$0B).
E $9E01 View the equivalent code in;
. #LIST
. { #TRAPDOOR$EF62 }
. LIST#
  $9E01,$02 Use direction #N$01.
  $9E03,$02 Jump to #R$9E0F.

c $9E05 Set Direction Left
@ $9E05 label=Script_SetDirectionLeft
D $9E05 Script instruction #N$0B: sets the direction of movement to left (bit 1
. of *#REGix+#N$0B).
E $9E05 View the equivalent code in;
. #LIST
. { #TRAPDOOR$EF5B }
. LIST#
  $9E05,$02 Use direction #N$02.
  $9E07,$02 Jump to #R$9E0F.

c $9E09 Set Direction Closer
@ $9E09 label=Script_SetDirectionCloser
D $9E09 Script instruction #N$0E: sets the direction of movement to out of the
. screen (bit 2 of *#REGix+#N$0B).
E $9E09 View the equivalent code in;
. #LIST
. { #TRAPDOOR$EF70 }
. LIST#
  $9E09,$02 Use direction #N$04.
  $9E0B,$02 Jump to #R$9E0F.

c $9E0D Set Direction Away
@ $9E0D label=Script_SetDirectionAway
D $9E0D Script instruction #N$0D: sets the direction of movement to into the
. screen (bit 3 of *#REGix+#N$0B).
E $9E0D View the equivalent code in;
. #LIST
. { #TRAPDOOR$EF69 }
. LIST#
  $9E0D,$02 Use direction #N$08.
N $9E0F The instructions for the other directions carry on from here.
@ $9E0F label=Set_Direction
  $9E0F,$07 Jump to #R$9E1E if the entity isn't Flunky (#N$1F).
  $9E16,$08 Show that Flunky has moved, with bit 1 of *#R$6D83.
N $9E1E The direction shares its byte with the sides that the entity can be
. touched from, so only replace the low bits.
@ $9E1E label=Set_Direction_Write
  $9E1E,$03 Fetch the byte that holds the direction.
  $9E21,$02,b$01 Keep only bits 4-7.
  $9E23,$04 Merge in the new direction, and write it back.
  $9E27,$03 Jump to #R$9CCE.

c $9E2A Set Facing Away
@ $9E2A label=Script_SetFacingAway
D $9E2A Script instruction #N$06: sets bit 1 of the flags at *#REGix+#N($09),
. which shows that the entity faces into the screen.
E $9E2A View the equivalent code in;
. #LIST
. { #TRAPDOOR$F0C7 }
. LIST#
  $9E2A,$04 Set bit 1 of *#REGix+#N$09.
  $9E2E,$03 Jump to #R$9CCE.

c $9E31 Clear Facing Away
@ $9E31 label=Script_ClearFacingAway
D $9E31 Script instruction #N$07: resets bit 1 of the flags at *#REGix+#N($09),
. so the entity no longer faces into the screen.
E $9E31 View the equivalent code in;
. #LIST
. { #TRAPDOOR$F0CE }
. LIST#
  $9E31,$04 Reset bit 1 of *#REGix+#N$09.
  $9E35,$03 Jump to #R$9CCE.

c $9E38 Clear Busy
@ $9E38 label=Script_ClearBusy
D $9E38 Script instruction #N$09: resets bit 0 of the flags at *#REGix+#N($09),
. so that the entity can make decisions again. For Flunky this also resets bit
. 3.
E $9E38 View the equivalent code in;
. #LIST
. { #TRAPDOOR$F0D5 }
. LIST#
  $9E38,$07 Jump to #R$9E43 if the entity isn't Flunky (#N$1F).
  $9E3F,$04 Reset the flag that shows he has been hit.
N $9E43 This is the same for every entity.
@ $9E43 label=Script_ClearBusy_Reset
  $9E43,$04 Reset bit 0 of *#REGix+#N$09.
  $9E47,$03 Jump to #R$9CCE.

c $9E4A Set Busy
@ $9E4A label=Script_SetBusy
D $9E4A Script instruction #N$08: sets bit 0 of the flags at *#REGix+#N$09.
. While it is set the script runs on without the entity making any new
. decisions.
E $9E4A View the equivalent code in;
. #LIST
. { #TRAPDOOR$F0DC }
. LIST#
  $9E4A,$04 Set bit 0 of *#REGix+#N$09.
  $9E4E,$03 Jump to #R$9CCE.

c $9E51 Jump To Script
@ $9E51 label=Script_Jump
D $9E51 Script instruction #N$01: moves the script pointer to the address in the
. next word.
R $9E51 HL Current address in script data
R $9E51 O:HL New address in script data
E $9E51 View the equivalent code in;
. #LIST
. { #TRAPDOOR$EF82 }
. LIST#
  $9E51,$02 Move on to the next word.
  $9E53,$05 Use this word as the new script pointer.
  $9E58,$03 Jump to #R$9CD0.

c $9E5B Read Script Parameter
@ $9E5B label=Read_ScriptParameter
D $9E5B Fetches the word that follows a script instruction. Only its low byte is
. used.
R $9E5B HL Address of the instruction
R $9E5B O:A The parameter
R $9E5B O:HL Address of the next instruction
  $9E5B,$02 Move past the instruction.
  $9E5D,$01 Fetch the parameter.
  $9E5E,$02 Move past the parameter.
  $9E60,$01 Return.

c $9E61 Start First Loop
@ $9E61 label=Script_StartFirstLoop
D $9E61 Script instruction #N$0F: starts a loop, with the number of repeats in
. the next word. The end of the loop is marked by the instruction at #R$9E6D.
E $9E61 View the equivalent code in;
. #LIST
. { #TRAPDOOR$EC53 }
. LIST#
  $9E61,$03 Call #R$9E5B.
  $9E64,$03 Write the number of repeats to *#R$6DCE.
  $9E67,$03 Write the address of the start of the loop to *#R$6DCF.
  $9E6A,$03 Jump to #R$9CD0.

c $9E6D End First Loop
@ $9E6D label=Script_EndFirstLoop
D $9E6D Script instruction #N$10: returns to the start of the loop set by
. #R$9E61 until there are no repeats left.
E $9E6D View the equivalent code in;
. #LIST
. { #TRAPDOOR$EC61 }
. LIST#
  $9E6D,$07 Jump to #R$9CCE if there are no repeats left.
  $9E74,$04 Decrease the number of repeats by one.
  $9E78,$06 Jump to #R$9CD0 to go back to the start of the loop.

c $9E7E Start Second Loop
@ $9E7E label=Script_StartSecondLoop
D $9E7E Script instruction #N$20: starts a loop, with the number of repeats in
. the next word. The end of the loop is marked by the instruction at #R$9E8A.
E $9E7E View the equivalent code in;
. #LIST
. { #TRAPDOOR$EC53 }
. LIST#
  $9E7E,$03 Call #R$9E5B.
  $9E81,$03 Write the number of repeats to *#R$6DD1.
  $9E84,$03 Write the address of the start of the loop to *#R$6DD2.
  $9E87,$03 Jump to #R$9CD0.

c $9E8A End Second Loop
@ $9E8A label=Script_EndSecondLoop
D $9E8A Script instruction #N$21: returns to the start of the loop set by
. #R$9E7E until there are no repeats left.
E $9E8A View the equivalent code in;
. #LIST
. { #TRAPDOOR$EC61 }
. LIST#
  $9E8A,$07 Jump to #R$9CCE if there are no repeats left.
  $9E91,$04 Decrease the number of repeats by one.
  $9E95,$06 Jump to #R$9CD0 to go back to the start of the loop.

c $9E9B Start Third Loop
@ $9E9B label=Script_StartThirdLoop
D $9E9B Script instruction #N$4F: starts a loop, with the number of repeats in
. the next word. The end of the loop is marked by the instruction at #R$9EA7.
E $9E9B View the equivalent code in;
. #LIST
. { #TRAPDOOR$EC53 }
. LIST#
  $9E9B,$03 Call #R$9E5B.
  $9E9E,$03 Write the number of repeats to *#R$6DD4.
  $9EA1,$03 Write the address of the start of the loop to *#R$6DD5.
  $9EA4,$03 Jump to #R$9CD0.

c $9EA7 End Third Loop
@ $9EA7 label=Script_EndThirdLoop
D $9EA7 Script instruction #N$50: returns to the start of the loop set by
. #R$9E9B until there are no repeats left.
E $9EA7 View the equivalent code in;
. #LIST
. { #TRAPDOOR$EC61 }
. LIST#
  $9EA7,$07 Jump to #R$9CCE if there are no repeats left.
  $9EAE,$04 Decrease the number of repeats by one.
  $9EB2,$06 Jump to #R$9CD0 to go back to the start of the loop.

c $9EB8 Move Left
@ $9EB8 label=Script_MoveLeft
D $9EB8 Script instruction #N$02: moves the entity one character to the left,
. with any object that it is carrying.
R $9EB8 IX Address of complex state data for an entity
E $9EB8 View the equivalent code in;
. #LIST
. { #TRAPDOOR$EF8C }
. LIST#
  $9EB8,$06 Move the entity left by one character.
  $9EBE,$07 Jump to #R$9CCE if it isn't carrying anything.
  $9EC5,$0A Move the object at *#R$6DC0 left by one character.
  $9ECF,$03 Jump to #R$9CCE.

c $9ED2 Move Right
@ $9ED2 label=Script_MoveRight
D $9ED2 Script instruction #N$03: moves the entity one character to the right,
. with any object that it is carrying.
R $9ED2 IX Address of complex state data for an entity
E $9ED2 View the equivalent code in;
. #LIST
. { #TRAPDOOR$EFB1 }
. LIST#
  $9ED2,$06 Move the entity right by one character.
  $9ED8,$07 Jump to #R$9CCE if it isn't carrying anything.
  $9EDF,$0A Move the object at *#R$6DC0 right by one character.
  $9EE9,$03 Jump to #R$9CCE.

c $9EEC Move Closer
@ $9EEC label=Script_MoveCloser
D $9EEC Script instruction #N$05: moves the entity one step out of the screen,
. with any object that it is carrying. On stairs only the height changes. If the
. entity is busy it goes through the door that it is touching instead.
E $9EEC View the equivalent code in;
. #LIST
. { #TRAPDOOR$F069 }
. LIST#
  $9EEC,$06 Jump to #R$9F53 if the entity is busy, because it is using a door.
  $9EF2,$03 Call #R$A167.
  $9EF5,$02 Jump to #R$9EFA if the entity is on the stairs.
  $9EF7,$03 Decrease the depth of the entity by one.
N $9EFA Coming closer also moves the entity down the screen.
@ $9EFA label=Script_MoveCloser_Height
  $9EFA,$06 Move the entity down by one character.
  $9F00,$07 Jump to #R$9CCE if it isn't carrying anything.
  $9F07,$04 Point #REGiy at the object being carried.
  $9F0B,$06 Jump to #R$9F14 if the entity is on the stairs.
  $9F11,$03 Decrease the depth of the object by one.
N $9F14 The object has to follow the entity.
@ $9F14 label=Script_MoveCloser_Object
  $9F14,$06 Move the object down by one character.
  $9F1A,$03 Jump to #R$9CCE.

c $9F1D Move Away
@ $9F1D label=Script_MoveAway
D $9F1D Script instruction #N$04: moves the entity one step into the screen,
. with any object that it is carrying. On stairs only the height changes. If the
. entity is busy it goes through the door that it is touching instead.
E $9F1D View the equivalent code in;
. #LIST
. { #TRAPDOOR$F014 }
. LIST#
  $9F1D,$07 Jump to #R$9F79 if the entity is busy, because it is using a door.
  $9F24,$07 Jump to #R$9F3E if it isn't carrying anything.
  $9F2B,$04 Point #REGiy at the object being carried.
  $9F2F,$06 Jump to #R$9F38 if the entity is on the stairs.
  $9F35,$03 Increase the depth of the object by one.
N $9F38 The object has to follow the entity.
@ $9F38 label=Script_MoveAway_Object
  $9F38,$06 Move the object up by one character.
N $9F3E Now move the entity itself.
@ $9F3E label=Script_MoveAway_Entity
  $9F3E,$06 Jump to #R$9F47 if the entity is on the stairs.
  $9F44,$03 Increase the depth of the entity by one.
N $9F47 Moving away also moves the entity up the screen.
@ $9F47 label=Script_MoveAway_Height
  $9F47,$06 Move the entity up by one character.
  $9F4D,$03 Call #R$A16C.
  $9F50,$03 Jump to #R$9CCE.

c $9F53 Go Through Front Door
@ $9F53 label=GoThrough_FrontDoor
D $9F53 Takes an entity through a door at the front of the room, and brings it
. out of the matching door at the back of another room.
R $9F53 IX Address of the state data for the entity
  $9F53,$04 Reset the busy flag.
  $9F57,$03 Call #R$9FE9.
  $9F5A,$07 Jump to #R$9F66 if the door stays on the same level.
  $9F61,$03 Call #R$A021.
  $9F64,$02 Jump to #R$9F69.
N $9F66 The door leads to another room on this level.
@ $9F66 label=GoThrough_FrontDoor_SameLevel
  $9F66,$03 Call #R$9FB8.
N $9F69 The entity comes out of a door at the back of the new room.
@ $9F69 label=GoThrough_FrontDoor_Place
  $9F69,$07 Place the entity one step in front of the new door.
  $9F70,$05 Call #R$A0CF, with the feet one character lower than the door.
  $9F75,$02 Any object is at the same depth as the entity.
  $9F77,$02 Jump to #R$9F9A.

c $9F79 Go Through Back Door
@ $9F79 label=GoThrough_BackDoor
D $9F79 Takes an entity through a door at the back of the room, and brings it
. out of the matching door at the front of another room.
R $9F79 IX Address of the state data for the entity
  $9F79,$04 Reset the busy flag.
  $9F7D,$03 Call #R$9FE9.
  $9F80,$07 Jump to #R$9F8C if the door stays on the same level.
  $9F87,$03 Call #R$A016.
  $9F8A,$02 Jump to #R$9F8F.
N $9F8C The door leads to another room on this level.
@ $9F8C label=GoThrough_BackDoor_SameLevel
  $9F8C,$03 Call #R$9FB8.
N $9F8F The entity comes out of a door at the front of the new room.
@ $9F8F label=GoThrough_BackDoor_Place
  $9F8F,$04 Place the entity at the front of the room.
  $9F93,$05 Call #R$A0CF, with the feet level with the bottom of the door.
  $9F98,$02 Any object is one step behind the entity.
N $9F9A Bring any object that the entity is carrying.
@ $9F9A label=GoThrough_Door_Object
  $9F9A,$07 Jump to #R$9CCE if the entity isn't carrying anything.
  $9FA1,$0A Put the object in the same room as the entity.
  $9FAB,$07 Set the depth of the object.
  $9FB2,$03 Call #R$A12D.
  $9FB5,$03 Jump to #R$9CCE.

c $9FB8 Find Matching Door
@ $9FB8 label=Find_MatchingDoor
D $9FB8 Moves an entity into the room that a door leads to, and finds the door
. that it comes out of. A door at the back (#N$81) always leads to one at the
. front (#N$80), and the other way round.
R $9FB8 IX Address of the state data for the entity
R $9FB8 IY Address of the state data for the door
R $9FB8 O:IY Address of the state data for the matching door
  $9FB8,$03 Fetch the room that the door leads to.
  $9FBB,$03 Fetch the type of the door.
  $9FBE,$02,b$01 Flip bit 0 to get the type of the matching door.
  $9FC0,$01 Store this in #REGb.
N $9FC1 This entry point looks for a door of type #REGb in room #REGc.
@ $9FC1 label=Find_MatchingDoor_Start
  $9FC1,$04 Point #REGiy at the first complex entity.
  $9FC5,$03 Each entity uses #N($000C,$04,$04) bytes.
N $9FC8 Check every complex entity in turn.
@ $9FC8 label=Find_MatchingDoor_Loop
  $9FC8,$07 Jump to #R$9FE8 if every entity has been checked.
  $9FCF,$03 Jump to #R$9FD8 if this one isn't in the new room.
  $9FD2,$06 Jump to #R$9FDC if it is the type of door to look for.
@ $9FD8 label=Find_MatchingDoor_Next
  $9FD8,$02 Move on to the next entity.
  $9FDA,$02 Jump to #R$9FC8.
N $9FDC This is the matching door, so the entity comes out here.
@ $9FDC label=Find_MatchingDoor_Found
  $9FDC,$03 Move the entity into the new room.
  $9FDF,$01 Stash the script pointer on the stack.
  $9FE0,$03 Call #R$A002.
  $9FE3,$03 Call #R$93A4.
  $9FE6,$01 Restore the script pointer from the stack.
  $9FE7,$01 Return.
@ $9FE8 label=Find_MatchingDoor_Fail
  $9FE8,$01 Return.

c $9FE9 Get Door In Use
@ $9FE9 label=Get_DoorInUse
D $9FE9 Each character that can use doors has an entry in the table at #R$6D65.
R $9FE9 IX Address of the state data for the character
R $9FE9 O:IY Address of the state data for the door that it is using
  $9FE9,$06 Find the offset of the character's entry, which starts from type
. #N$1F.
  $9FEF,$09 Point #REGiy at the entry for this character.
  $9FF8,$09 Copy the address held there into #REGiy (using the stack).
  $A001,$01 Return.

c $A002 Set Door In Use
@ $A002 label=Set_DoorInUse
D $A002 Records which door a character is using, in the table at #R$6D65.
R $A002 IX Address of the state data for the character
R $A002 IY Address of the state data for the door
  $A002,$03 Copy the address of the door to #REGde (using the stack).
  $A005,$06 Find the offset of the character's entry, which starts from type
. #N$1F.
  $A00B,$07 Point #REGhl at the entry for this character.
  $A012,$03 Write the address of the door to the entry.
  $A015,$01 Return.

c $A016 Enter Level
@ $A016 label=Enter_Level
D $A016 Takes Flunky through a door between levels. #R$A016 goes from level
. #N$01 to one of the others, and #R$A021 goes back again.
R $A016 A Value from the door, where bits 0-6 are the level to enter (for #R$A016) or the room to enter (for #R$A021)
R $A016 O:IY Address of the state data for the door that Flunky comes out of
  $A016,$02,b$01 Keep only bits 0-6.
  $A018,$03 Write the new level to *#R$6D88.
  $A01B,$02 Come out in room #N$01.
  $A01D,$02 Look for a door at the front of the room (#N$80).
  $A01F,$02 Jump to #R$A02E.
N $A021 This entry point goes back to level #N$01.
@ $A021 label=Enter_Level_Return
  $A021,$02,b$01 Keep only bits 0-6.
  $A023,$01 Come out in the room given by the door.
  $A024,$02 Look for a door at the back of the room (#N$81).
  $A026,$04 Clear *#R$6DB0, so that the guard isn't alerted.
  $A02A,$04 Return to level #N$01.
N $A02E Switch to the new level, keeping Flunky's flags.
@ $A02E label=Enter_Level_Set
  $A02E,$06 Fetch Flunky's flags and direction.
  $A034,$03 Stash the flags, the script pointer and the door details on the
. stack.
  $A037,$03 Call #R$89A2.
  $A03A,$03 Restore the door details, the script pointer and the flags from the
. stack.
  $A03D,$04 Point #REGix at the state data for Flunky on the new level.
  $A041,$06 Copy the flags and the direction to it.
  $A047,$03 Call #R$9FC1.
  $A04A,$01 Return.

c $A04B Hold Object Behind
@ $A04B label=Script_HoldObjectBehind
D $A04B Script instruction #N$19: places the object being carried behind the
. entity, for when it faces into the screen.
E $A04B View the equivalent code in;
. #LIST
. { #TRAPDOOR$F173 }
. LIST#
  $A04B,$03 Call #R$A068.
  $A04E,$03 Jump to #R$9CCE.

c $A051 Hold Object In Front
@ $A051 label=Script_HoldObjectInFront
D $A051 Script instruction #N$18: places the object being carried in front of
. the entity.
E $A051 View the equivalent code in;
. #LIST
. { #TRAPDOOR$F166 }
. LIST#
  $A051,$03 Call #R$A063.
  $A054,$03 Jump to #R$9CCE.

c $A057 Hold Object On Left
@ $A057 label=Script_HoldObjectOnLeft
D $A057 Script instruction #N$16: places the object being carried at the
. left-hand side of the entity.
E $A057 View the equivalent code in;
. #LIST
. { #TRAPDOOR$F1A1 }
. LIST#
  $A057,$03 Call #R$A084.
  $A05A,$03 Jump to #R$9CCE.

c $A05D Hold Object On Right
@ $A05D label=Script_HoldObjectOnRight
D $A05D Script instruction #N$17: places the object being carried at the
. right-hand side of the entity.
E $A05D View the equivalent code in;
. #LIST
. { #TRAPDOOR$F1B7 }
. LIST#
  $A05D,$03 Call #R$A076.
  $A060,$03 Jump to #R$9CCE.

c $A063 Hold Object At Same Depth
@ $A063 label=Hold_ObjectAtSameDepth
D $A063 Places the object being carried in the middle of the entity, at the same
. depth.
R $A063 IX Address of the state data for the entity
  $A063,$03 Call #R$A0AD.
  $A066,$02 Jump to #R$A06C.

c $A068 Hold Object One Step Back
@ $A068 label=Hold_ObjectOneStepBack
D $A068 Places the object being carried in the middle of the entity, but one
. step further into the screen.
R $A068 IX Address of the state data for the entity
  $A068,$03 Call #R$A0AD.
  $A06B,$01 Place the object one step further back.
  $A06C,$02,b$01 Flip bit 0.
  $A06E,$03 Add the position of the entity's left edge.
  $A071,$03 Use the layout at #R$7978 for the gun.
  $A074,$02 Jump to #R$A092.

c $A076 Place Object On Right
@ $A076 label=Place_ObjectOnRight
D $A076 Places the object being carried at the right-hand side of the entity,
. one step further back.
R $A076 IX Address of the state data for the entity
  $A076,$03 Call #R$A0AD.
  $A079,$05 Find the column that is half the width of the object to the left of
. the entity's right edge.
  $A07E,$01 Place the object one step further back.
  $A07F,$03 Use the layout at #R$7981 for the gun.
  $A082,$02 Jump to #R$A092.

c $A084 Place Object On Left
@ $A084 label=Place_ObjectOnLeft
D $A084 Places the object being carried at the left-hand side of the entity, one
. step further back.
R $A084 IX Address of the state data for the entity
  $A084,$03 Call #R$A0AD.
  $A087,$07 Find the column that is the width of the object to the left of the
. entity.
  $A08E,$01 Place the object one step further back.
  $A08F,$03 Use the layout at #R$7994 for the gun.
N $A092 Write the position of the object.
@ $A092 label=Place_Object
  $A092,$07 Write the positions of its left and right edges.
  $A099,$03 Write its depth.
  $A09C,$06 Return if the object isn't the gun (#N$10).
  $A0A2,$0A Write the new layout to the state data for the gun.
  $A0AC,$01 Return.

c $A0AD Prepare Object Position
@ $A0AD label=Prepare_ObjectPosition
D $A0AD Brings the object being carried into the same room as the entity, at the
. right height. If nothing is being carried, the rest of the calling routine is
. abandoned.
R $A0AD IX Address of the state data for the entity
R $A0AD O:A Half of the width of the object
R $A0AD O:D Depth of the entity
R $A0AD O:E Width of the object
R $A0AD O:IY Address of the state data for the object
  $A0AD,$06 Jump to #R$A0B5 if the entity is carrying something.
  $A0B3,$01 Discard the return address.
  $A0B4,$01 Return.
N $A0B5 Match the object to the entity.
@ $A0B5 label=Prepare_ObjectPosition_Carrying
  $A0B5,$0A Put the object in the same room as the entity.
  $A0BF,$03 Call #R$A14F.
  $A0C2,$09 Store the width of the object in #REGe, and half of it in #REGa.
  $A0CB,$03 Fetch the depth of the entity.
  $A0CE,$01 Return.

c $A0CF Place Entity At Door
@ $A0CF label=Place_EntityAtDoor
D $A0CF Places an entity in the middle of the door that it is coming out of.
R $A0CF B Amount to add to the position of the bottom of the door
R $A0CF IX Address of the state data for the entity
R $A0CF IY Address of the state data for the door
  $A0CF,$12 Place the feet of the entity at the bottom of the door, and move its
. top to match.
  $A0E1,$0A Store the width of the entity in #REGb, and half of it in #REGc.
  $A0EB,$13 Place the middle of the entity in the middle of the door.
  $A0FE,$06 Return if the entity isn't Flunky (#N$1F).
  $A104,$01 Stash the script pointer on the stack.
  $A105,$03 Call #R$93CA.
  $A108,$01 Restore the script pointer from the stack.
  $A109,$05 Return if this isn't level #N$01.
  $A10E,$06 Return if this isn't room #N$05.
  $A114,$08 Set bit 3 of *#R$6D83.
  $A11C,$01 Return.

c $A11D Take Object
@ $A11D label=Take_Object
D $A11D Puts the object that an entity is touching into its hands. #R$A12D does
. this for an object that it already has, and #R$A14F only sets the height.
R $A11D IX Address of the state data for the entity
E $A11D View the equivalent code in;
. #LIST
. { #TRAPDOOR$F0E3 }
. LIST#
  $A11D,$08 Record the address of the object at *#R$6DC0.
  $A125,$04 Show that the object isn't on a surface.
  $A129,$04 Show that the object is being carried.
N $A12D This entry point is for an object that has already been picked up.
@ $A12D label=Take_Object_SetPosition
  $A12D,$04 Show that the entity is carrying something.
  $A131,$06 Write the type of the object to *#R$6D92.
  $A137,$09 Write its width to *#R$6D9A.
  $A140,$03 Halve the width.
  $A143,$02,b$01 Flip bit 0.
  $A145,$0A Place the object in the middle of the entity.
N $A14F Set the height of the object.
@ $A14F label=Take_Object_SetHeight
  $A14F,$0A Store the height of the object in #REGe, and half of it in #REGd.
  $A159,$0D Place the middle of the object #N$05 characters below the top of the
. entity.
  $A166,$01 Return.

c $A167 Test Stairs
@ $A167 label=Test_Stairs
D $A167 Checks whether an entity is on a staircase, and sets or resets bit 5 of
. its flags to match. #R$A167 is for moving out of the screen, and #R$A16C is
. for moving into it.
R $A167 IX Address of the state data for the entity
R $A167 O:F Zero flag set if the entity is on the stairs
  $A167,$03 Allow for the entity being about to move down by one character.
  $A16A,$02 Jump to #R$A16F.
N $A16C This entry point is for moving into the screen.
@ $A16C label=Test_Stairs_MovingAway
  $A16C,$03 Use the exact positions.
N $A16F Both entry points carry on from here.
@ $A16F label=Test_Stairs_Start
  $A16F,$04 Point #REGiy at the first staircase.
  $A173,$03 Each entity uses #N($000C,$04,$04) bytes.
N $A176 The staircases are all together, so anything else means that there are
. no more.
@ $A176 label=Test_Stairs_Loop
  $A176,$07 Jump to #R$A182 if this is a staircase (#N$29).
  $A17D,$04 Show that the entity isn't on the stairs.
  $A181,$01 Return.
N $A182 See whether the entity is standing on this staircase.
@ $A182 label=Test_Stairs_Compare
  $A182,$08 Jump to #R$A1BE if it is in a different room.
  $A18A,$08 Jump to #R$A1BE if it is at a different depth.
  $A192,$08 Jump to #R$A1BE if it is completely to the right.
  $A19A,$08 Jump to #R$A1BE if it is completely to the left.
  $A1A2,$09 Jump to #R$A1BE if the entity's feet are above the top of it.
  $A1AB,$09 Jump to #R$A1BE if the entity's feet are below the bottom of it.
  $A1B4,$04 Show that the entity is on the stairs.
  $A1B8,$04 Write the address of the staircase to *#R$6DBE.
  $A1BC,$01 Set the zero flag to show that the entity is on the stairs.
  $A1BD,$01 Return.
@ $A1BE label=Test_Stairs_Next
  $A1BE,$02 Move on to the next entity.
  $A1C0,$02 Jump to #R$A176.

c $A1C2 Find Entity Type In Room
@ $A1C2 label=Find_EntityTypeInRoom
D $A1C2 Looks for an entity of a given type in the same room as another.
R $A1C2 B Type to look for
R $A1C2 IX Address of the state data for the entity that is looking
R $A1C2 O:F Zero flag set if one was found
R $A1C2 O:IY Address of the state data for the entity that was found
  $A1C2,$04 Point #REGiy at the first complex entity.
  $A1C6,$03 Each entity uses #N($000C,$04,$04) bytes.
N $A1C9 Check every complex entity in turn.
@ $A1C9 label=Find_EntityTypeInRoom_Loop
  $A1C9,$07 Jump to #R$A1DE if every entity has been checked.
  $A1D0,$05 Jump to #R$A1DA if this one is in a different room.
  $A1D5,$05 Return if it is the type to look for.
@ $A1DA label=Find_EntityTypeInRoom_Next
  $A1DA,$02 Move on to the next entity.
  $A1DC,$02 Jump to #R$A1C9.
@ $A1DE label=Find_EntityTypeInRoom_Fail
  $A1DE,$01 Reset the zero flag to show that nothing was found.
  $A1DF,$01 Return.

b $A1E0 Route Buffer
@ $A1E0 label=RouteBuffer
D $A1E0 The rooms that have been reached by the search at #R$A221.
  $A1E0,$41

c $A221 Find Route To Room
@ $A221 label=Find_RouteToRoom
D $A221 Searches outwards from the room that an entity is in, until it reaches
. the one that it wants. Rooms that have been reached are kept in the buffer at
. #R$A1E0, each with the first direction to take to get there.
R $A221 A Room to find
R $A221 IX Address of the state data for the entity
R $A221 O:A Direction to take: 1 for right, 2 for left, 4 for a door at the front, 8 for a door at the back, or $FF if there is no route
  $A221,$03 Stash the script pointer and the entity address on the stack.
  $A224,$01 Store the room to find in #REGe.
  $A225,$04 Store the room that the entity is in, in #REGd.
  $A229,$08 Mark the start of the buffer with two #N$FF bytes.
  $A231,$03 Write the starting room as the first one reached.
N $A234 Look at the rooms that can be reached directly.
  $A234,$03 Find the room on the left using #R$981B.
  $A237,$02 Jump to #R$A243 if there isn't one.
  $A239,$07 Jump to #R$A2F6 with "left" if it is the room to find.
  $A240,$03 Call #R$A2DB.
N $A243 Try the room on the right.
@ $A243 label=Find_RouteToRoom_Right
  $A243,$03 Find the room on the right using #R$97F9.
  $A246,$02 Jump to #R$A252 if there isn't one.
  $A248,$07 Jump to #R$A2F6 with "right" if it is the room to find.
  $A24F,$03 Call #R$A2DB.
N $A252 Try a door at the back.
@ $A252 label=Find_RouteToRoom_BackDoor
  $A252,$03 Find the room through a door at the back using #R$97F0.
  $A255,$02 Jump to #R$A261 if there isn't one.
  $A257,$07 Jump to #R$A2F6 with "back door" if it is the room to find.
  $A25E,$03 Call #R$A2DB.
N $A261 Try a door at the front.
@ $A261 label=Find_RouteToRoom_FrontDoor
  $A261,$03 Find the room through a door at the front using #R$9812.
  $A264,$02 Jump to #R$A270 if there isn't one.
  $A266,$07 Jump to #R$A2F6 with "front door" if it is the room to find.
  $A26D,$03 Call #R$A2DB.
N $A270 Now look at the neighbours of each room in the buffer. They keep the
. direction of the room that led to them.
@ $A270 label=Find_RouteToRoom_Search
  $A270,$04 Point #REGix at the first direction in the buffer.
N $A274 Search from this room, trying each way out of it.
@ $A274 label=Find_RouteToRoom_Search_Loop
  $A274,$03 Fetch the next room to search from.
  $A277,$03 Find the room on the left using #R$981B.
  $A27A,$02 Jump to #R$A28C if there isn't one.
  $A27C,$05 Jump to #R$A2F3 if it is the room to find.
  $A281,$03 Call #R$A2E3.
  $A284,$02 Jump to #R$A28C if it has been reached already.
  $A286,$06 Add it to the buffer using #R$A2DB.
N $A28C Try the room on the right.
@ $A28C label=Find_RouteToRoom_Search_Right
  $A28C,$03 Find the room on the right using #R$97F9.
  $A28F,$02 Jump to #R$A2A1 if there isn't one.
  $A291,$05 Jump to #R$A2F3 if it is the room to find.
  $A296,$03 Call #R$A2E3.
  $A299,$02 Jump to #R$A2A1 if it has been reached already.
  $A29B,$06 Add it to the buffer using #R$A2DB.
N $A2A1 Try a door at the back.
@ $A2A1 label=Find_RouteToRoom_Search_BackDoor
  $A2A1,$03 Find the room through a door at the back using #R$97F0.
  $A2A4,$02 Jump to #R$A2B6 if there isn't one.
  $A2A6,$05 Jump to #R$A2F3 if it is the room to find.
  $A2AB,$03 Call #R$A2E3.
  $A2AE,$02 Jump to #R$A2B6 if it has been reached already.
  $A2B0,$06 Add it to the buffer using #R$A2DB.
N $A2B6 Try a door at the front.
@ $A2B6 label=Find_RouteToRoom_Search_FrontDoor
  $A2B6,$03 Find the room through a door at the front using #R$9812.
  $A2B9,$02 Jump to #R$A2CB if there isn't one.
  $A2BB,$05 Jump to #R$A2F3 if it is the room to find.
  $A2C0,$03 Call #R$A2E3.
  $A2C3,$02 Jump to #R$A2CB if it has been reached already.
  $A2C5,$06 Add it to the buffer using #R$A2DB.
N $A2CB None of the ways out led to the right room.
@ $A2CB label=Find_RouteToRoom_Search_Next
  $A2CB,$04 Move on to the next room in the buffer.
  $A2CF,$08 Jump to #R$A274 unless this is the end of the buffer.
  $A2D7,$03 Restore the entity address and the script pointer from the stack.
  $A2DA,$01 Return.

c $A2DB Add Room To Route
@ $A2DB label=Add_RoomToRoute
D $A2DB Adds a room to the end of the buffer used by #R$A221.
R $A2DB A Direction that led to the room
R $A2DB B Room to add
R $A2DB HL Address of the end of the buffer
  $A2DB,$02 Write the direction.
  $A2DD,$03 Write the room.
  $A2E0,$02 Mark the new end of the buffer.
  $A2E2,$01 Return.

c $A2E3 Test Room On Route
@ $A2E3 label=Test_RoomOnRoute
D $A2E3 Checks whether a room is already in the buffer used by #R$A221.
R $A2E3 B Room to look for
R $A2E3 HL Address of the end of the buffer
R $A2E3 O:F Zero flag set if the room has been reached already
  $A2E3,$01 Stash the end of the buffer on the stack.
N $A2E4 Work backwards from the end of the buffer.
@ $A2E4 label=Test_RoomOnRoute_Loop
  $A2E4,$06 Jump to #R$A2F0 if this is the start of the buffer.
  $A2EA,$01 Skip the direction.
  $A2EB,$03 Jump to #R$A2E4 if this isn't the room.
  $A2EE,$01 Restore the end of the buffer from the stack.
  $A2EF,$01 Return.
N $A2F0 The whole buffer has been checked.
@ $A2F0 label=Test_RoomOnRoute_Fail
  $A2F0,$01 Restore the end of the buffer from the stack.
  $A2F1,$01 Reset the zero flag to show that the room is new.
  $A2F2,$01 Return.

c $A2F3 Return Route
@ $A2F3 label=Return_Route
D $A2F3 Ends the search at #R$A221, now that it has reached the right room.
  $A2F3,$03 Return with the first direction to take in #REGa.
N $A2F6 This entry point is for when the direction is already in #REGa.
@ $A2F6 label=Return_Route_Restore
  $A2F6,$03 Restore the entity address and the script pointer from the stack.
  $A2F9,$01 Return.

b $A2FA Simple State Data: Level 1
@ $A2FA label=SimpleStateData_LevelOne
D $A2FA Six bytes for each entity: the room, the depth, the address of the
. graphic layout, and the y- and x-coordinates.
  $A2FA,$42,$06
  $A33C,$01 Terminator.

b $A33D Complex State Data: Level 1
@ $A33D label=ComplexStateData_LevelOne
D $A33D Twelve bytes for each entity: the room, the depth, the address of the
. graphic layout, the positions of the top, left, bottom and right edges, the
. type, two sets of flags, and then one byte for the direction (bits 0-3) and
. the sides that it can be touched from (bits 4-7). For a door, the first set of
. flags is the room that it leads to.
  $A33D,$0C Door at the back to room #N($05), in room #N$01 using the layout at
. #R$7D53.
  $A349,$0C Button for the menu in room #N($05), using the layout at #R$79B9.
  $A355,$0C Lever in room #N($05), using the layout at #R$77A8.
  $A361,$0C Door at the back to level #N($02), in room #N$02 using the layout at
. #R$7CFF.
  $A36D,$0C Door at the back to level #N($04), in room #N$03 using the layout at
. #R$7CFF.
  $A379,$0C Door at the back to level #N($03), in room #N$04 using the layout at
. #R$7CFF.
  $A385,$0C Scenery in room #N($01), using the layout at #R$7949.
  $A391,$0C Scenery in room #N($01), using the layout at #R$7F46.
  $A39D,$0C Guard in room #N($04), using the layout at #R$A9E8.
  $A3A9,$0C Footman in room #N($01), using the layout at #R$A49D.
  $A3B5,$0C Flunky in room #N($05), using the layout at #R$71B8.
  $A3C1,$0C Matches, using the layout at #R$79DC.
  $A3CD,$0C Autograph book, using the layout at #R$79D3.
  $A3D9,$0C Door at the front to room #N($01), in room #N$05 using the layout at
. #R$7D53.
  $A3E5,$01 Terminator.

b $A3E6 Room Data: Level 1
@ $A3E6 label=RoomData_Level1
D $A3E6 Five bytes for each room, copied to #R$6D9F by #R$9394: the
. number of depth levels, then the left, right, top and bottom edges of
. the room in character cells. Each picture is drawn by the game's own
. routines: #R$89A2, #R$9394, #R$93CA, #R$9374, #R$9836 and #R$94A5.
  $A3E6,$05 Room #N$00 (no dimensions on this level).
N $A3EB #UDGTABLE { #ROOM$01,$01(level-1-room-01) } UDGTABLE#
  $A3EB,$05 Room #N$01.
N $A3F0 #UDGTABLE { #ROOM$01,$02(level-1-room-02) } UDGTABLE#
  $A3F0,$05 Room #N$02.
N $A3F5 #UDGTABLE { #ROOM$01,$03(level-1-room-03) } UDGTABLE#
  $A3F5,$05 Room #N$03.
N $A3FA #UDGTABLE { #ROOM$01,$04(level-1-room-04) } UDGTABLE#
  $A3FA,$05 Room #N$04.
N $A3FF #UDGTABLE { #ROOM$01,$05(level-1-room-05) } UDGTABLE#
  $A3FF,$05 Room #N$05.

b $A404 Connected Rooms: Level 1
@ $A404 label=ConnectedRooms_LevelOne
D $A404 Pairs of rooms that are next to each other, and then pairs that are
. joined by a door.
  $A404,$08,$02 Rooms on the left and the right.
  $A40C,$02 Rooms with the door at the back and the front.

b $A40E Script Data: Footman
@ $A40E label=ScriptData_Footman
D $A40E The footman on level #N$01. See #R$9C2C for the instructions.
N $A40E Wait in silence.
W $A40E,$02 Clear the busy flag.
W $A410,$02 Show the layout at #R$A49D.
W $A412,$04,$04 Jump to #R$A40E.
N $A416 Greet Flunky and point the way.
W $A416,$02 Set the busy flag.
W $A418,$02 Tell Flunky to light the fires.
W $A41A,$04,$04 Start a loop with #N$06 repeats.
W $A41E,$02 Show the layout at #R$A4AF.
W $A420,$02 End the loop.
W $A422,$04,$04 Start a loop with #N$1E repeats.
W $A426,$02 Show the layout at #R$A4A6.
W $A428,$02 End the loop.
W $A42A,$04,$04 Jump to #R$A40E.

g $A42E Script Position: Footman
@ $A42E label=ScriptPosition_Footman
D $A42E The next word of the footman's script to process.
W $A42E,$02

c $A430 Run Script: Footman
@ $A430 label=Run_Script_Footman
D $A430 Processes the script up to the next layout, using the position at
. #R$A42E.
  $A430,$04 Point #REGix at #R$A3A9.
  $A434,$05 Return if bit 0 of *#REGix+#N$0A is set.
  $A439,$06 Write *#R$A42E to *#R$6DC4.
  $A43F,$03 Call #R$A449.
  $A442,$06 Write *#R$6DC4 to *#R$A42E.
  $A448,$01 Return.

c $A449 Update Footman
@ $A449 label=Update_Footman
D $A449 Makes the footman greet Flunky the first time they are in the same room.
. He leaves for good once Flunky has moved on.
R $A449 IX Address of the footman's state data
  $A449,$07 Jump to #R$9CCE if the footman is busy.
  $A450,$07 Jump to #R$A464 if this isn't level #N$01.
  $A457,$08 Jump to #R$A46D if Flunky is in the same room.
  $A45F,$05 Return if the footman hasn't spoken yet.
N $A464 The footman isn't needed any more.
@ $A464 label=Update_Footman_Leave
  $A464,$04 Show that the footman has finished.
  $A468,$04 Hide him, by setting his depth to #N$00.
  $A46C,$01 Return.
N $A46D Flunky and the footman are in the same room.
@ $A46D label=Update_Footman_Greet
  $A46D,$05 Return if the footman has already spoken.
  $A472,$04 Show that he has spoken, which lets Flunky leave the level.
N $A476 The score starts from here.
  $A476,$02 Stash the address of the footman's state data on the stack.
  $A478,$06 Set the score at *#R$6D86 to zero.
  $A47E,$07 Write its digits using #R$92CE.
  $A485,$02 Restore the address of the footman's state data from the stack.
  $A487,$06 Switch to the script at #R$A416.

c $A48D Make Footman Speak
@ $A48D label=Script_MakeFootmanSpeak
D $A48D Script instruction #N$3F: prints message #N($07), which tells Flunky to
. light all of the fires.
  $A48D,$01 Stash the script pointer on the stack.
  $A48E,$0B Print message #N$07 at #N$5820 (attribute buffer) using #R$DA88.
  $A499,$01 Restore the script pointer from the stack.
  $A49A,$03 Jump to #R$9CCE.

b $A49D Graphic Layout: Footman
@ $A49D label=GraphicLayout_Footman
D $A49D The long-faced footman with a staff on level #N($01), with his pointing
. arm and his two expressions.
N $A49D #UDGTABLE
. { #LAYOUT$9D,$A4,$05,$0F,$0C,$07,$08(layout-a49d) }
. UDGTABLE#
  $A49D,$03 Process the nested layout at #R$A515, then return to the base
. coordinates.
  $A4A0,$03 Process the nested layout at #R$A4B8, then return to the base
. coordinates.
  $A4A3,$03 Jump to the layout at #R$A4DB.
N $A4A6 #UDGTABLE
. { #LAYOUT$A6,$A4,$05,$0F,$0C,$0C,$08(layout-a4a6) }
. UDGTABLE#
  $A4A6,$03 Process the nested layout at #R$A515, then return to the base
. coordinates.
  $A4A9,$03 Process the nested layout at #R$A4C5, then return to the base
. coordinates.
  $A4AC,$03 Jump to the layout at #R$A4F1.
N $A4AF #UDGTABLE
. { #LAYOUT$AF,$A4,$04,$0F,$0C,$07,$08(layout-a4af) }
. UDGTABLE#
  $A4AF,$03 Process the nested layout at #R$A515, then return to the base
. coordinates.
  $A4B2,$03 Process the nested layout at #R$A4B8, then return to the base
. coordinates.
  $A4B5,$03 Jump to the layout at #R$A4F1.
N $A4B8 #UDGTABLE
. { #LAYOUT$B8,$A4,$04,$12,$11,$01,$03(layout-a4b8) }
. UDGTABLE#
  $A4B8,$03 Move the cursor right by #N$02 and down by #N$05.
  $A4BB,$03 Draw tile #N$4E in bright magenta ink on black paper, mirrored
. (#N$C3), then move down by #N($01), taking the paper from the background.
  $A4BE,$03 Draw tile #N$00 in magenta ink on magenta paper (#N$1B), then move
. down by #N$01.
  $A4C1,$03 Draw tile #N$51 in bright magenta ink on black paper (#N$43), then
. move right by #N($01), taking the paper from the background.
  $A4C4,$01 Load the stored coordinates and return.
N $A4C5 #UDGTABLE
. { #LAYOUT$C5,$A4,$04,$12,$11,$06,$02(layout-a4c5) }
. UDGTABLE#
  $A4C5,$03 Move the cursor right by #N$02 and down by #N$05.
  $A4C8,$02 Start a loop of count #N$03.
  $A4CA,$03 Draw tile #N$00 in magenta ink on magenta paper (#N$1B), then move
. right by #N$01.
  $A4CD,$01 End the current loop.
  $A4CE,$03 Draw tile #N$42 in bright magenta ink on white paper (#N$7B), then
. move right by #N$01.
  $A4D1,$03 Draw tile #N$57 in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $A4D4,$03 Draw tile #N$58 in yellow ink on black paper (#N$06), then move left
. by #N$05 and down by #N($01), taking the paper from the background.
  $A4D7,$03 Draw tile #N$50 in bright magenta ink on black paper (#N$43), then
. move right by #N($01), taking the paper from the background.
  $A4DA,$01 Load the stored coordinates and return.
N $A4DB #UDGTABLE
. { #LAYOUT$DB,$A4,$04,$10,$0E,$02,$03(layout-a4db) }
. UDGTABLE#
  $A4DB,$03 Move the cursor down by #N$02.
  $A4DE,$03 Draw tile #N$47 in blue ink on yellow paper (#N$31), then move right
. by #N$01.
  $A4E1,$03 Draw tile #N$47 in blue ink on yellow paper, mirrored (#N$B1), then
. move left by #N$01 and down by #N$01.
  $A4E4,$03 Draw tile #N$49 in blue ink on yellow paper (#N$31), then move right
. by #N$01.
  $A4E7,$03 Draw tile #N$49 in blue ink on yellow paper, mirrored (#N$B1), then
. move left by #N$01 and down by #N$01.
  $A4EA,$03 Draw tile #N$4B in blue ink on yellow paper (#N$31), then move right
. by #N$01.
  $A4ED,$03 Draw tile #N$4B in blue ink on yellow paper, mirrored (#N$B1), then
. move right by #N$01.
  $A4F0,$01 Load the stored coordinates and return.
N $A4F1 #UDGTABLE
. { #LAYOUT$F1,$A4,$04,$10,$0E,$02,$03(layout-a4f1) }
. UDGTABLE#
  $A4F1,$03 Move the cursor down by #N$02.
  $A4F4,$03 Draw tile #N$48 in blue ink on yellow paper (#N$31), then move right
. by #N$01.
  $A4F7,$03 Draw tile #N$48 in blue ink on yellow paper, mirrored (#N$B1), then
. move left by #N$01 and down by #N$01.
  $A4FA,$03 Draw tile #N$49 in blue ink on yellow paper (#N$31), then move right
. by #N$01.
  $A4FD,$03 Draw tile #N$49 in blue ink on yellow paper, mirrored (#N$B1), then
. move left by #N$01 and down by #N$01.
  $A500,$07 Every #N$02 passes, set the next graphic index from a random list.
  $A507,$03 Draw a random tile from the list at #R$A500 in blue ink on yellow
. paper (#N$31), then move right by #N$01.
  $A50A,$07 Every #N$02 passes, set the next graphic index from a random list.
  $A511,$03 Draw a random tile from the list at #R$A50A in blue ink on yellow
. paper, mirrored (#N$B1), then move right by #N$01.
  $A514,$01 Load the stored coordinates and return.
N $A515 #UDGTABLE
. { #LAYOUT$15,$A5,$05,$0F,$0C,$07,$08(layout-a515) }
. UDGTABLE#
  $A515,$03 Move the cursor right by #N$03 and store it as the base coordinates.
  $A518,$02 Set the graphic set to #R$EA9D(#N$04).
  $A51A,$03 Draw tile #N$43 in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $A51D,$03 Draw tile #N$43 in blue ink on black paper, mirrored (#N$81), then
. move left by #N$05 and down by #N($01), taking the paper from the background.
  $A520,$03 Draw tile #N$52 in yellow ink on black paper (#N$06), then move
. right by #N($03), taking the paper from the background.
  $A523,$03 Draw tile #N$44 in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $A526,$03 Draw tile #N$45 in bright blue ink on yellow paper (#N$71), then
. move right by #N$01.
  $A529,$03 Draw tile #N$45 in bright blue ink on yellow paper, mirrored
. (#N$F1), then move right by #N$01.
  $A52C,$03 Draw tile #N$44 in blue ink on black paper, mirrored (#N$81), then
. move left by #N$06 and down by #N($01), taking the paper from the background.
  $A52F,$03 Draw tile #N$53 in yellow ink on black paper (#N$06), then move
. right by #N($03), taking the paper from the background.
  $A532,$03 Draw tile #N$46 in blue ink on black paper (#N$01), then move right
. by #N($03), taking the paper from the background.
  $A535,$03 Draw tile #N$46 in blue ink on black paper, mirrored (#N$81), then
. move left by #N$06 and down by #N($01), taking the paper from the background.
  $A538,$03 Draw tile #N$54 in yellow ink on black paper (#N$06), then move
. right by #N($03), taking the paper from the background.
  $A53B,$03 Draw tile #N$46 in blue ink on black paper (#N$01), then move right
. by #N($03), taking the paper from the background.
  $A53E,$03 Draw tile #N$46 in blue ink on black paper, mirrored (#N$81), then
. move left by #N$06 and down by #N($01), taking the paper from the background.
  $A541,$03 Draw tile #N$54 in yellow ink on black paper (#N$06), then move
. right by #N($03), taking the paper from the background.
  $A544,$03 Draw tile #N$56 in magenta ink on black paper (#N$03), then move
. right by #N($03), taking the paper from the background.
  $A547,$03 Draw tile #N$56 in magenta ink on black paper, mirrored (#N$83),
. then move left by #N$06 and down by #N($01), taking the paper from the
. background.
  $A54A,$03 Draw tile #N$54 in yellow ink on black paper (#N$06), then move
. right by #N($03), taking the paper from the background.
  $A54D,$03 Draw tile #N$4E in bright magenta ink on black paper (#N$43), then
. move right by #N($01), taking the paper from the background.
  $A550,$03 Draw tile #N$55 in magenta ink on yellow paper (#N$33), then move
. right by #N$01.
  $A553,$03 Draw tile #N$55 in magenta ink on yellow paper, mirrored (#N$B3),
. then move left by #N$05 and down by #N$01.
  $A556,$03 Draw tile #N$41 in bright yellow ink on black paper (#N$46), then
. move right by #N($01), taking the paper from the background.
  $A559,$03 Draw tile #N$42 in bright magenta ink on white paper (#N$7B), then
. move right by #N$01.
  $A55C,$03 Draw tile #N$00 in magenta ink on magenta paper (#N$1B), then move
. right by #N$01.
  $A55F,$03 Draw tile #N$4D in bright magenta ink on black paper (#N$43), then
. move right by #N($01), taking the paper from the background.
  $A562,$03 Draw tile #N$00 in magenta ink on magenta paper (#N$1B), then move
. right by #N$01.
  $A565,$03 Draw tile #N$4F in bright magenta ink on black paper (#N$43), then
. move left by #N$05 and down by #N($01), keeping black paper.
  $A568,$03 Draw tile #N$54 in yellow ink on black paper (#N$06), then move
. right by #N($04), taking the paper from the background.
  $A56B,$03 Draw tile #N$00 in magenta ink on magenta paper (#N$1B), then move
. right by #N$01.
  $A56E,$03 Draw tile #N$4F in bright magenta ink on black paper (#N$43), then
. move right by #N($01), taking the paper from the background.
  $A571,$01 Load the stored coordinates and return.

g $A572 Script Position: Guards
@ $A572 label=ScriptPosition_Guards
D $A572 The next word of the guard's script to process.
W $A572,$02

b $A574 Script Data: Guards
@ $A574 label=ScriptData_Guards
D $A574 The guards on every level. See #R$9C2C for the instructions.
N $A574 Fire to the left.
W $A574,$02 Set the busy flag.
W $A576,$02 Show the layout at #R$ABCB.
W $A578,$02 Show the layout at #R$ABCB.
W $A57A,$02 Show the layout at #R$ABCB.
W $A57C,$02 Show the layout at #R$ABCB.
W $A57E,$02 Fire to the left.
W $A580,$02 Show the layout at #R$ADD9.
W $A582,$04,$04 Jump to #R$A594.
N $A586 Fire to the right.
W $A586,$02 Set the busy flag.
W $A588,$02 Show the layout at #R$ABC2.
W $A58A,$02 Show the layout at #R$ABC2.
W $A58C,$02 Show the layout at #R$ABC2.
W $A58E,$02 Show the layout at #R$ABC2.
W $A590,$02 Fire to the right.
W $A592,$02 Show the layout at #R$ADCC.
N $A594 Stand still.
W $A594,$02 Clear the busy flag.
W $A596,$02 Set the direction to none.
W $A598,$02 Show the layout at #R$A9E8.
W $A59A,$04,$04 Jump to #R$A594.
N $A59E Turn and march to the right.
W $A59E,$02 Set the busy flag.
W $A5A0,$02 Show the layout at #R$A9E8.
W $A5A2,$02 Show the layout at #R$AA16.
W $A5A4,$02 Show the layout at #R$AA16.
W $A5A6,$02 Show the layout at #R$A9E6.
W $A5A8,$02 Show the layout at #R$AA34.
W $A5AA,$02 Show the layout at #R$AA34.
W $A5AC,$02 Clear the busy flag.
W $A5AE,$02 Set the direction to right.
W $A5B0,$02 Stop facing into the screen.
N $A5B2 March to the right.
W $A5B2,$02 Show the layout at #R$ABF3.
W $A5B4,$02 Move right.
W $A5B6,$02 Show the layout at #R$AC1E.
W $A5B8,$02 Move right.
W $A5BA,$02 Show the layout at #R$AC4E.
W $A5BC,$02 Show the layout at #R$AC73.
W $A5BE,$02 Move right.
W $A5C0,$02 Show the layout at #R$AC8B.
W $A5C2,$02 Move right.
W $A5C4,$02 Show the layout at #R$ACAE.
W $A5C6,$04,$04 Jump to #R$A5B2.
N $A5CA Turn and march to the left.
W $A5CA,$02 Set the busy flag.
W $A5CC,$02 Show the layout at #R$A9E8.
W $A5CE,$02 Show the layout at #R$AA16.
W $A5D0,$02 Show the layout at #R$AA16.
W $A5D2,$02 Show the layout at #R$A9E6.
W $A5D4,$02 Show the layout at #R$AA34.
W $A5D6,$02 Show the layout at #R$AA34.
W $A5D8,$02 Clear the busy flag.
W $A5DA,$02 Set the direction to left.
W $A5DC,$02 Stop facing into the screen.
N $A5DE March to the left.
W $A5DE,$02 Show the layout at #R$ACEF.
W $A5E0,$02 Move left.
W $A5E2,$02 Show the layout at #R$AD0A.
W $A5E4,$02 Move left.
W $A5E6,$02 Show the layout at #R$AD2A.
W $A5E8,$02 Show the layout at #R$AD4F.
W $A5EA,$02 Move left.
W $A5EC,$02 Show the layout at #R$AD7A.
W $A5EE,$02 Move left.
W $A5F0,$02 Show the layout at #R$ADA7.
W $A5F2,$04,$04 Jump to #R$A5DE.
N $A5F6 Turn to face out of the screen.
W $A5F6,$02 Set the busy flag.
W $A5F8,$02 Show the layout at #R$AA52.
W $A5FA,$02 Show the layout at #R$ACD3.
W $A5FC,$02 Show the layout at #R$ACEF.
W $A5FE,$02 Show the layout at #R$A9E6.
N $A600 March out of the screen.
W $A600,$02 Stop facing into the screen.
W $A602,$02 Clear the busy flag.
W $A604,$02 Set the direction to out of the screen.
N $A606 Keep marching out of the screen.
W $A606,$02 Show the layout at #R$A9E8.
W $A608,$02 Move one step out of the screen.
W $A60A,$02 Show the layout at #R$AA32.
W $A60C,$02 Show the layout at #R$AA34.
W $A60E,$02 Show the layout at #R$A9E8.
W $A610,$02 Move one step out of the screen.
W $A612,$02 Show the layout at #R$AA14.
W $A614,$02 Show the layout at #R$AA16.
W $A616,$04,$04 Jump to #R$A606.
N $A61A Turn to face into the screen.
W $A61A,$02 Set the busy flag.
W $A61C,$02 Show the layout at #R$A9E8.
W $A61E,$02 Show the layout at #R$ACAE.
W $A620,$02 Show the layout at #R$ABF3.
W $A622,$02 Show the layout at #R$AA50.
N $A624 March into the screen.
W $A624,$02 Face into the screen.
W $A626,$02 Clear the busy flag.
W $A628,$02 Set the direction to into the screen.
W $A62A,$02 Show the layout at #R$AA52.
W $A62C,$02 Show the layout at #R$AA60.
W $A62E,$02 Show the layout at #R$AA62.
W $A630,$02 Move one step into the screen.
W $A632,$02 Show the layout at #R$AA52.
W $A634,$02 Show the layout at #R$AA58.
W $A636,$02 Show the layout at #R$AA5A.
W $A638,$02 Move one step into the screen.
W $A63A,$04,$04 Jump to #R$A624.
N $A63E Go through a door at the back of the room.
W $A63E,$02 Set the busy flag.
W $A640,$02 Set the direction to into the screen.
W $A642,$02 Show the door half open.
W $A644,$02 Show the layout at #R$AA5A.
W $A646,$02 Show the door fully open.
W $A648,$02 Show the layout at #R$AA52.
W $A64A,$02 Show the door half open.
W $A64C,$02 Show the layout at #R$796E.
W $A64E,$02 Show the door closed.
W $A650,$02 Move one step into the screen.
W $A652,$02 Set the busy flag.
W $A654,$02 Show the door half open.
W $A656,$02 Show the layout at #R$796E.
W $A658,$02 Show the door fully open.
W $A65A,$02 Show the layout at #R$AA62.
W $A65C,$02 Show the door half open.
W $A65E,$02 Show the layout at #R$AA52.
W $A660,$02 Show the door closed, with a sound.
W $A662,$04,$04 Jump to #R$A624.
N $A666 Go through a door at the front of the room.
W $A666,$02 Set the busy flag.
W $A668,$02 Set the direction to out of the screen.
W $A66A,$02 Show the door half open.
W $A66C,$02 Show the layout at #R$AA34.
W $A66E,$02 Show the door fully open.
W $A670,$02 Show the layout at #R$A9E8.
W $A672,$02 Show the door half open.
W $A674,$02 Show the layout at #R$796E.
W $A676,$02 Show the door closed.
W $A678,$02 Move one step out of the screen.
W $A67A,$02 Set the busy flag.
W $A67C,$02 Show the door half open.
W $A67E,$02 Show the layout at #R$AA16.
W $A680,$02 Show the door fully open.
W $A682,$02 Show the layout at #R$A9E8.
W $A684,$02 Show the door half open.
W $A686,$02 Show the layout at #R$A9E8.
W $A688,$02 Show the door closed, with a sound.
W $A68A,$04,$04 Jump to #R$A600.

c $A68E Run Script: Guard
@ $A68E label=Run_Script_Guard
D $A68E Processes the script up to the next layout, using the position at
. #R$A572. Unless the entity is busy, this may first switch to a different
. script.
  $A68E,$04 Point #REGix at the guard for this level.
  $A692,$03 Call #R$93A4.
  $A695,$06 Continue from the position at #R$A572.
  $A69B,$03 Call #R$A6A8.
  $A69E,$06 Save the new position at #R$A572.
  $A6A4,$03 Return with the guard's room in #REGa.
  $A6A7,$01 Return.

c $A6A8 Update Guard
@ $A6A8 label=Update_Guard
D $A6A8 Decides what the guard does next. While the timer at #R$6DB0 is running
. he follows Flunky from room to room, and shoots when they are level. Otherwise
. he goes back to room #N$01.
R $A6A8 IX Address of the guard's state data
N $A6A8 See #POKE(freeze_guards,Freeze Guards).
  $A6A8,$07 Jump to #R$A72C if Flunky has been caught.
  $A6AF,$07 Jump to #R$9CCE if the guard is busy.
  $A6B6,$03 Call #R$A9CB.
  $A6B9,$06 Jump to #R$A6C7 if he has steps left to take.
  $A6BF,$06 Jump to #R$A6DC if he has nothing planned.
  $A6C5,$02 Jump to #R$A6CA.
N $A6C7 The guard has already planned where he is going.
@ $A6C7 label=Update_Guard_SameDirection
  $A6C7,$03 Carry on in the same direction.
N $A6CA Follow the direction in #REGa.
@ $A6CA label=Update_Guard_Walk
  $A6CA,$05 Jump to #R$A843 if bit 0 is set, to walk right.
  $A6CF,$05 Jump to #R$A880 if bit 1 is set, to walk left.
  $A6D4,$05 Jump to #R$A8F5 if bit 2 is set, to walk out of the screen.
  $A6D9,$03 Jump to #R$A8B9 to walk into the screen.
N $A6DC Decide whether to chase Flunky.
@ $A6DC label=Update_Guard_Chase
  $A6DC,$08 Jump to #R$A743 if the guard has fired all five of his shots.
  $A6E4,$07 Jump to #R$A743 if he isn't looking for Flunky.
  $A6EB,$04 Decrease the time left at *#R$6DB0 by one.
  $A6EF,$08 Jump to #R$A75F if he isn't in the same room as Flunky.
  $A6F7,$03 Call #R$A794.
  $A6FA,$0C Jump to #R$A70C if Flunky is at the same depth.
  $A706,$03 Jump to #R$A8F5 if Flunky is closer to the front.
  $A709,$03 Jump to #R$A8B9 to walk into the screen.
N $A70C The two of them are level.
@ $A70C label=Update_Guard_Aim
  $A70C,$0A Jump to #R$A720 if Flunky is further to the right than the end of
. the gun.
  $A716,$07 Jump to #R$A726 if Flunky is further to the left than the end of the
. gun.
  $A71D,$03 Jump to #R$92FD, because the guard can reach Flunky.
N $A720 Flunky is to the right of the gun.
@ $A720 label=Update_Guard_FireRight
  $A720,$06 Switch to the script at #R$A586.
N $A726 Flunky is to the left of the gun.
@ $A726 label=Update_Guard_FireLeft
  $A726,$06 Switch to the script at #R$A574.
N $A72C Flunky has been caught.
@ $A72C label=Update_Guard_Caught
  $A72C,$04 Reset the flag that shows Flunky has been caught.
  $A730,$08 Jump to #R$89FD to end the game if this is level #N$01.
  $A738,$08 Jump to #R$89FD to end the game if this was the last life.
  $A740,$03 Jump to #R$9328.
N $A743 Stop chasing, and go back to room #N$01.
@ $A743 label=Update_Guard_GoHome
  $A743,$08 Jump to #R$A9E0 if this is level #N$01.
  $A74B,$07 Clear *#R$6DB0 and the number of shots at *#R$6DB1.
  $A752,$07 Jump to #R$A75F if the guard isn't in room #N$01 yet.
  $A759,$03 Call #R$A794.
  $A75C,$03 Jump to #R$A9E0.
N $A75F Head for the room in #REGa.
@ $A75F label=Update_Guard_Travel
  $A75F,$03 Call #R$A221.
  $A762,$05 Jump to #R$A843 if the route is to the right.
  $A767,$05 Jump to #R$A880 if the route is to the left.
  $A76C,$04 Jump to #R$A774 if the route is through a door at the front.
  $A770,$02 Look for a door at the back (#N$81).
  $A772,$02 Jump to #R$A776.
N $A774 The route is through a door at the front.
@ $A774 label=Update_Guard_TravelFrontDoor
  $A774,$02 Look for a door at the front (#N$80).
N $A776 Line the guard up with the door before he goes through it.
@ $A776 label=Update_Guard_FindDoor
  $A776,$03 Call #R$A1C2.
  $A779,$09 Jump to #R$A880 if the door is to the left.
  $A782,$09 Jump to #R$A843 if the door is to the right.
  $A78B,$06 Jump to #R$A8F5 if the door is at the front.
  $A791,$03 Jump to #R$A8B9 to walk towards the door at the back.

c $A794 Bring Guard Into View
@ $A794 label=Bring_GuardIntoView
D $A794 Returns if the guard is completely inside the room. If he is past one of
. its edges, the rest of the calling routine is abandoned so that he can step
. into view.
R $A794 IX Address of the guard's state data
  $A794,$05 Find how far he is past the left-hand edge.
  $A799,$02 Jump to #R$A7A8 if he isn't.
  $A79B,$04 Plan enough steps to bring him into the room.
  $A79F,$05 Write #N$07 to *#R$6DAE.
  $A7A4,$01 Discard the return address.
  $A7A5,$03 Jump to #R$A843 to walk right.
N $A7A8 The guard isn't past the left-hand edge, so try the other one.
@ $A7A8 label=Bring_GuardIntoView_Right
  $A7A8,$06 Find how far he is past the right-hand edge.
  $A7AE,$01 Return if he isn't.
  $A7AF,$06 Plan enough steps to bring him into the room.
  $A7B5,$05 Write #N$05 to *#R$6DAE.
  $A7BA,$01 Discard the return address.
  $A7BB,$01 Return.

c $A7BC Fire Right
@ $A7BC label=Script_FireRight
D $A7BC Script instruction #N$45: fires the guard's gun to the right. If Flunky
. is in the way, the shot at #R$ADD2 is cut short where it hits him.
  $A7BC,$03 Call #R$A7EC.
  $A7BF,$08 Find how far Flunky is from the gun.
  $A7C7,$03 Jump to #R$A9E0 if he has moved too close, or past the guard.
  $A7CA,$05 Cut the shot at #R$ADD2 short, so that it stops at Flunky.
  $A7CF,$02 Jump to #R$A7E6.

c $A7D1 Fire Left
@ $A7D1 label=Script_FireLeft
D $A7D1 Script instruction #N$46: fires the guard's gun to the left. If Flunky
. is in the way, the shot at #R$ADDF is cut short where it hits him.
  $A7D1,$03 Call #R$A7EC.
  $A7D4,$0A Find how far Flunky is from the gun.
  $A7DE,$03 Jump to #R$A9E0 if he has moved too close, or past the guard.
  $A7E1,$05 Cut the shot at #R$ADDF short, so that it stops at Flunky.
N $A7E6 The shots in both directions finish here.
@ $A7E6 label=Fire_Hit
  $A7E6,$03 Call #R$92FD.
  $A7E9,$03 Jump to #R$9CCE.

c $A7EC Prepare Shot
@ $A7EC label=Prepare_Shot
D $A7EC Fires the gun, and returns if the shot can hit Flunky. If he has changed
. depth it misses, and if he has left the room the guard doesn't fire. Either
. way, the rest of the calling routine is abandoned.
R $A7EC IX Address of the guard's state data
R $A7EC O:IY Address of Flunky's state data
  $A7EC,$09 Jump to #R$A818 if Flunky has left the room.
N $A7F5 #HTML(#AUDIO0(guard-shot.wav)(#INCLUDE(GuardShot)))
  $A7F5,$05 Request sound #N$02 using #R$D899.
  $A7FA,$07 Count the shot at *#R$6DB1.
  $A801,$0B Return if Flunky is at the same depth as the guard.
  $A80C,$01 Discard the return address.
  $A80D,$08 Let the shots at #R$ADD2 and #R$ADDF go right across the screen.
  $A815,$03 Jump to #R$9CCE.
N $A818 Flunky isn't there to be shot at.
@ $A818 label=Prepare_Shot_Cancel
  $A818,$01 Discard the return address.
  $A819,$03 Jump to #R$A9E0.

c $A81C Move Guard Away
@ $A81C label=Script_MoveGuardAway
D $A81C Script instruction #N$43: counts down the guard's planned steps at
. *#R$6DAF, then continues as #R$9F1D.
  $A81C,$03 Call #R$A834.
  $A81F,$03 Jump to #R$9F1D.

c $A822 Move Guard Closer
@ $A822 label=Script_MoveGuardCloser
D $A822 Script instruction #N$44: counts down the guard's planned steps at
. *#R$6DAF, then continues as #R$9EEC.
  $A822,$03 Call #R$A834.
  $A825,$03 Jump to #R$9EEC.

c $A828 Move Guard Left
@ $A828 label=Script_MoveGuardLeft
D $A828 Script instruction #N$41: counts down the guard's planned steps at
. *#R$6DAF, then continues as #R$9EB8.
  $A828,$03 Call #R$A834.
  $A82B,$03 Jump to #R$9EB8.

c $A82E Move Guard Right
@ $A82E label=Script_MoveGuardRight
D $A82E Script instruction #N$42: counts down the guard's planned steps at
. *#R$6DAF, then continues as #R$9ED2.
  $A82E,$03 Call #R$A834.
  $A831,$03 Jump to #R$9ED2.

c $A834 Count Guard Steps
@ $A834 label=Count_GuardSteps
D $A834 Counts down the steps that the guard has planned, and forgets the
. planned direction when there are none left.
  $A834,$06 Jump to #R$A83F if there are no steps left at *#R$6DAF.
  $A83A,$04 Decrease the number of steps by one.
  $A83E,$01 Return.
N $A83F The guard has taken all of his planned steps.
@ $A83F label=Count_GuardSteps_Finish
  $A83F,$03 Clear the planned direction at *#R$6DAE.
  $A842,$01 Return.

c $A843 Walk Guard Right
@ $A843 label=Walk_GuardRight
D $A843 Walks to the right, or around whatever is in the way.
R $A843 IX Address of the guard's state data
  $A843,$03 Call #R$9597.
  $A846,$02 Jump to #R$A850 if there is nothing in the way.
  $A848,$05 Write #N$07 to *#R$6DAE.
  $A84D,$03 Jump to #R$A975.
N $A850 The way is clear, so see whether the guard is leaving the room.
@ $A850 label=Walk_GuardRight_TestEdge
  $A850,$04 Store the right-hand edge of the room in #REGe.
  $A854,$08 Jump to #R$A864 if the player can see this room.
  $A85C,$06 Jump to #R$A870 if the guard hasn't reached the edge.
  $A862,$02 Jump to #R$A86A.
N $A864 The player can see this room, so let the guard walk all the way out of
. view.
@ $A864 label=Walk_GuardRight_InView
  $A864,$06 Jump to #R$A870 unless the guard has gone completely past the edge.
N $A86A The guard carries on into the room on the right.
@ $A86A label=Walk_GuardRight_NextRoom
  $A86A,$03 Call #R$97F6.
  $A86D,$03 Call #R$9777.
N $A870 Carry on walking, or start if he isn't already.
@ $A870 label=Walk_GuardRight_SetScript
  $A870,$03 Call #R$A9B0.
  $A873,$07 Jump to #R$9CCE if he is already walking right.
  $A87A,$06 Switch to the script at #R$A59E.

c $A880 Walk Guard Left
@ $A880 label=Walk_GuardLeft
D $A880 Walks to the left, or around whatever is in the way.
R $A880 IX Address of the guard's state data
  $A880,$03 Call #R$9610.
  $A883,$02 Jump to #R$A88D if there is nothing in the way.
  $A885,$05 Write #N$05 to *#R$6DAE.
  $A88A,$03 Jump to #R$A975.
N $A88D The way is clear, so see whether the guard is leaving the room.
@ $A88D label=Walk_GuardLeft_TestEdge
  $A88D,$08 Jump to #R$A89C if the player can't see this room.
  $A895,$05 Check whether the guard has gone completely past the left-hand edge.
  $A89A,$02 Jump to #R$A8A1.
N $A89C The player can't see this room, so the guard can leave as soon as he
. reaches the edge.
@ $A89C label=Walk_GuardLeft_OutOfView
  $A89C,$05 Check whether the guard has reached the left-hand edge.
N $A8A1 The guard carries on into the room on the left if he has gone far
. enough.
@ $A8A1 label=Walk_GuardLeft_NextRoom
  $A8A1,$02 Jump to #R$A8A9 if he hasn't.
  $A8A3,$03 Call #R$9818.
  $A8A6,$03 Call #R$9796.
N $A8A9 Carry on walking, or start if he isn't already.
@ $A8A9 label=Walk_GuardLeft_SetScript
  $A8A9,$03 Call #R$A9B0.
  $A8AC,$07 Jump to #R$9CCE if he is already walking left.
  $A8B3,$06 Switch to the script at #R$A5CA.

c $A8B9 Walk Guard Away
@ $A8B9 label=Walk_GuardAway
D $A8B9 Walks into the screen, through a door if there is one, or around
. whatever is in the way.
R $A8B9 IX Address of the guard's state data
  $A8B9,$03 Call #R$96F6.
  $A8BC,$02 Jump to #R$A8E5 if there is nothing in the way.
  $A8BE,$04 Jump to #R$A8CF if it is a door (#N$81).
  $A8C2,$05 Jump to #R$A9DD if it is Flunky (#N$1F).
  $A8C7,$05 Write #N$08 to *#R$6DAE.
  $A8CC,$03 Jump to #R$A940.
N $A8CF The guard has to line up with a door before he can use it.
@ $A8CF label=Walk_GuardAway_Door
  $A8CF,$03 Call #R$9763.
  $A8D2,$03 Jump to #R$A93A if the guard isn't lined up with the door.
  $A8D5,$03 Call #R$A99D.
  $A8D8,$04 Set the busy flag, which makes the script use the door.
  $A8DC,$03 Call #R$A002.
  $A8DF,$06 Switch to the script at #R$A63E.
N $A8E5 Carry on walking, or start if he isn't already.
@ $A8E5 label=Walk_GuardAway_SetScript
  $A8E5,$03 Call #R$A9B0.
  $A8E8,$07 Jump to #R$9CCE if he is already walking into the screen.
  $A8EF,$06 Switch to the script at #R$A624.

c $A8F5 Walk Guard Closer
@ $A8F5 label=Walk_GuardCloser
D $A8F5 Walks out of the screen, through a door if there is one, or around
. whatever is in the way.
R $A8F5 IX Address of the guard's state data
  $A8F5,$06 Jump to #R$A901 if the guard is already facing out of the screen.
  $A8FB,$06 Switch to the script at #R$A5F6.
N $A901 The guard is facing the right way, so see what is in front of him.
@ $A901 label=Walk_GuardCloser_Test
  $A901,$03 Call #R$968A.
  $A904,$02 Jump to #R$A92A if there is nothing in the way.
  $A906,$05 Jump to #R$A9DD if it is Flunky (#N$1F).
  $A90B,$04 Jump to #R$A917 if it is a door (#N$80).
  $A90F,$05 Write #N$04 to *#R$6DAE.
  $A914,$03 Jump to #R$A940.
N $A917 The guard has to line up with a door before he can use it.
@ $A917 label=Walk_GuardCloser_Door
  $A917,$03 Call #R$9763.
  $A91A,$03 Jump to #R$A93A if the guard isn't lined up with the door.
  $A91D,$03 Call #R$A002.
  $A920,$04 Set the busy flag, which makes the script use the door.
  $A924,$06 Switch to the script at #R$A666.
N $A92A Carry on walking, or start if he isn't already.
@ $A92A label=Walk_GuardCloser_SetScript
  $A92A,$03 Call #R$A9B0.
  $A92D,$07 Jump to #R$9CCE if he is already walking out of the screen.
  $A934,$06 Switch to the script at #R$A600.

c $A93A Line Guard Up With Door
@ $A93A label=LineUp_GuardWithDoor
D $A93A Uses the result of #R$9763 to walk towards the middle of a door.
R $A93A F Carry flag set if the door is to the left
  $A93A,$03 Jump to #R$A843 if the door is to the right.
  $A93D,$03 Jump to #R$A880 to walk left.

c $A940 Walk Around Obstacle
@ $A940 label=Walk_AroundObstacle
D $A940 Plans enough sideways steps to get past something that is in front of
. the guard or behind him. The side is chosen at random, unless there is no room
. on that side.
R $A940 IX Address of the guard's state data
R $A940 IY Address of the state data for the obstacle
  $A940,$05 Pick a random number from #N$00 to #N$01 using #R$955A.
  $A945,$03 Jump to #R$A95E if it is #N($00), to try the right.
N $A948 Try to go around the left-hand side.
@ $A948 label=Walk_AroundObstacle_Left
  $A948,$09 Jump to #R$A95E if there is no room on the left of the obstacle.
  $A951,$0A Plan enough steps to pass its left-hand side.
  $A95B,$03 Jump to #R$A880.
N $A95E Try to go around the right-hand side.
@ $A95E label=Walk_AroundObstacle_Right
  $A95E,$0A Jump to #R$A948 if there is no room on the right of the obstacle.
  $A968,$0A Plan enough steps to pass its right-hand side.
  $A972,$03 Jump to #R$A843.

c $A975 Change Guard Depth
@ $A975 label=Change_GuardDepth
D $A975 Takes one step closer or further away, to get around something that is
. in the way to the left or the right.
R $A975 IX Address of the guard's state data
  $A975,$09 Jump to #R$A98D if the guard isn't past the back of the room.
  $A97E,$07 Jump to #R$A995 if he is at the front of the room.
  $A985,$05 Pick a random number from #N$00 to #N$01 using #R$955A.
  $A98A,$03 Jump to #R$A995 if it is #N$00.
N $A98D Go around the front.
@ $A98D label=Change_GuardDepth_Closer
  $A98D,$05 Plan one step.
  $A992,$03 Jump to #R$A8F5.
N $A995 Go around the back.
@ $A995 label=Change_GuardDepth_Away
  $A995,$05 Plan one step.
  $A99A,$03 Jump to #R$A8B9.

c $A99D Turn Guard Away
@ $A99D label=Turn_GuardAway
D $A99D Returns if the guard is facing into the screen, or walking to either
. side. Otherwise he turns around first, and the rest of the calling routine is
. abandoned.
R $A99D IX Address of the guard's state data
  $A99D,$05 Return if the guard is already facing into the screen.
  $A9A2,$03 Find out which way he is facing.
  $A9A5,$02,b$01 Keep only bits 0-1.
  $A9A7,$01 Return if he is walking left or right.
  $A9A8,$01 Discard the return address.
  $A9A9,$06 Switch to the script at #R$A61A.

g $A9AF Footstep Counter
@ $A9AF label=FootstepCounter
D $A9AF Counts the steps that the guard takes while he is in another room.
B $A9AF,$01

c $A9B0 Make Guard Footsteps
@ $A9B0 label=Make_GuardFootsteps
D $A9B0 Lets the player hear the guard walking when he is in another room, once
. in every three steps.
R $A9B0 IX Address of the guard's state data
  $A9B0,$07 Return if the guard is in the same room as Flunky.
  $A9B7,$07 Count this step at *#R$A9AF.
  $A9BE,$03 Return unless this is the third step.
  $A9C1,$04 Start counting again from #N$00.
N $A9C5 #HTML(#AUDIO0(guard-footstep.wav)(#INCLUDE(GuardFootstep)))
  $A9C5,$05 Request sound #N$12 using #R$D899.
  $A9CA,$01 Return.

c $A9CB Test Safe Room
@ $A9CB label=Test_SafeRoom
D $A9CB The guard stops looking for Flunky once he is in room #N$0D of level
. #N$02.
  $A9CB,$06 Return if this isn't level #N$02.
  $A9D1,$06 Return if Flunky isn't in room #N$0D.
  $A9D7,$04 Clear *#R$6DB0.
  $A9DB,$01 Discard the return address, so that the guard does nothing.
  $A9DC,$01 Return.

c $A9DD Stop Guard
@ $A9DD label=Stop_Guard
D $A9DD Makes the guard stand still. #R$A9DD is for when he walks into Flunky,
. who is caught.
  $A9DD,$03 Call #R$92FD.
N $A9E0 This entry point stops the guard without catching anyone.
@ $A9E0 label=Stop_Guard_SetScript
  $A9E0,$06 Switch to the script at #R$A594.

b $A9E6 Graphic Layout: Guard
@ $A9E6 label=GraphicLayout_Guard
D $A9E6 The guards, facing out of the screen (#R$A9E6), into the screen
. (#R$AA50) and to either side (#R$ABD7 and #R$ACD3), and firing (#R$ADCC and
. #R$ADD9). The guard portrait at #R$7AA6 uses #R$AA68.
N $A9E6 #UDGTABLE
. { #LAYOUT$E6,$A9,$02,$0D,$06,$06,$0C,$00,$06,$0E(layout-a9e6) }
. UDGTABLE#
N $A9E6 #HTML(#AUDIO0(guard-footstep.wav)(#INCLUDE(GuardFootstep)))
  $A9E6,$02 Queue sound #N$12.
N $A9E8 #UDGTABLE
. { #LAYOUT$E8,$A9,$02,$0D,$06,$06,$0C,$00,$06,$0E(layout-a9e8) }
. UDGTABLE#
  $A9E8,$03 Process the nested layout at #R$AA93, then return to the base
. coordinates.
N $A9EB #UDGTABLE
. { #LAYOUT$EB,$A9,$09,$0E,$0A,$04,$04,$00,$02,$0E(layout-a9eb) }
. UDGTABLE#
  $A9EB,$03 Process the nested layout at #R$AA01, then return to the base
. coordinates.
N $A9EE #UDGTABLE
. { #LAYOUT$EE,$A9,$09,$0F,$0A,$02,$04,$00,$02,$0D(layout-a9ee) }
. UDGTABLE#
  $A9EE,$03 Move the cursor right by #N$02 and down by #N$08.
  $A9F1,$03 Draw tile #N$0A in bright cyan ink on black paper, mirrored (#N$C5),
. then move down by #N($01), taking the paper from the background.
  $A9F4,$03 Draw tile #N$0C in bright cyan ink on black paper, mirrored (#N$C5),
. then move down by #N($01), taking the paper from the background.
  $A9F7,$03 Draw tile #N$0C in bright cyan ink on black paper, mirrored (#N$C5),
. then move down by #N($01), taking the paper from the background.
  $A9FA,$03 Draw tile #N$1D in blue ink on black paper, mirrored (#N$81), then
. move right by #N($01), taking the paper from the background.
  $A9FD,$03 Draw tile #N$1C in blue ink on black paper, mirrored (#N$81), then
. move right by #N($01), taking the paper from the background.
  $AA00,$01 Load the stored coordinates and return.
N $AA01 #UDGTABLE
. { #LAYOUT$01,$AA,$09,$0F,$0A,$02,$04,$00,$02,$0F(layout-aa01) }
. UDGTABLE#
  $AA01,$03 Move the cursor right by #N$01 and down by #N$08.
  $AA04,$03 Draw tile #N$0A in bright cyan ink on black paper (#N$45), then move
. down by #N($01), taking the paper from the background.
  $AA07,$03 Draw tile #N$0C in bright cyan ink on black paper (#N$45), then move
. down by #N($01), taking the paper from the background.
  $AA0A,$03 Draw tile #N$0C in bright cyan ink on black paper (#N$45), then move
. left by #N$01 and down by #N($01), taking the paper from the background.
  $AA0D,$03 Draw tile #N$1C in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $AA10,$03 Draw tile #N$1D in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $AA13,$01 Load the stored coordinates and return.
N $AA14 #UDGTABLE
. { #LAYOUT$14,$AA,$09,$0D,$06,$06,$0C,$00,$06,$0E(layout-aa14) }
. UDGTABLE#
N $AA14 #HTML(#AUDIO0(guard-footstep.wav)(#INCLUDE(GuardFootstep)))
  $AA14,$02 Queue sound #N$12.
  $AA16,$03 Process the nested layout at #R$AA93, then return to the base
. coordinates.
N $AA19 #UDGTABLE
. { #LAYOUT$19,$AA,$09,$0E,$0A,$04,$04,$00,$02,$0E(layout-aa19) }
. UDGTABLE#
  $AA19,$03 Process the nested layout at #R$A9EE, then return to the base
. coordinates.
N $AA1C #UDGTABLE
. { #LAYOUT$1C,$AA,$09,$10,$14,$02,$03(layout-aa1c) }
. UDGTABLE#
  $AA1C,$03 Move the cursor down by #N$08.
  $AA1F,$03 Draw tile #N$1E in cyan ink on black paper (#N$05), then move right
. by #N($01), taking the paper from the background.
  $AA22,$03 Draw tile #N$1F in bright cyan ink on black paper (#N$45), then move
. left by #N$01 and down by #N($01), taking the paper from the background.
  $AA25,$03 Draw tile #N$20 in cyan ink on black paper (#N$05), then move right
. by #N($01), taking the paper from the background.
  $AA28,$03 Draw tile #N$21 in bright cyan ink on black paper (#N$45), then move
. left by #N$01 and down by #N($01), taking the paper from the background.
  $AA2B,$03 Draw tile #N$1C in bright blue ink on black paper (#N$41), then move
. right by #N($01), taking the paper from the background.
  $AA2E,$03 Draw tile #N$1D in bright blue ink on black paper (#N$41), then move
. right by #N($01), taking the paper from the background.
  $AA31,$01 Load the stored coordinates and return.
N $AA32 #UDGTABLE
. { #LAYOUT$32,$AA,$09,$0D,$06,$06,$0C,$00,$06,$0E(layout-aa32) }
. UDGTABLE#
N $AA32 #HTML(#AUDIO0(guard-footstep.wav)(#INCLUDE(GuardFootstep)))
  $AA32,$02 Queue sound #N$12.
  $AA34,$03 Process the nested layout at #R$AA93, then return to the base
. coordinates.
N $AA37 #UDGTABLE
. { #LAYOUT$37,$AA,$09,$0E,$0A,$04,$04,$00,$02,$0E(layout-aa37) }
. UDGTABLE#
  $AA37,$03 Process the nested layout at #R$AA01, then return to the base
. coordinates.
N $AA3A #UDGTABLE
. { #LAYOUT$3A,$AA,$09,$12,$14,$02,$03(layout-aa3a) }
. UDGTABLE#
  $AA3A,$03 Move the cursor right by #N$02 and down by #N$08.
  $AA3D,$03 Draw tile #N$1F in bright cyan ink on black paper, mirrored (#N$C5),
. then move right by #N($01), taking the paper from the background.
  $AA40,$03 Draw tile #N$1E in cyan ink on black paper, mirrored (#N$85), then
. move left by #N$01 and down by #N($01), taking the paper from the background.
  $AA43,$03 Draw tile #N$21 in bright cyan ink on black paper, mirrored (#N$C5),
. then move right by #N($01), taking the paper from the background.
  $AA46,$03 Draw tile #N$20 in cyan ink on black paper, mirrored (#N$85), then
. move left by #N$01 and down by #N($01), taking the paper from the background.
  $AA49,$03 Draw tile #N$1D in bright blue ink on black paper, mirrored (#N$C1),
. then move right by #N($01), taking the paper from the background.
  $AA4C,$03 Draw tile #N$1C in bright blue ink on black paper, mirrored (#N$C1),
. then move right by #N($01), taking the paper from the background.
  $AA4F,$01 Load the stored coordinates and return.
N $AA50 #UDGTABLE
. { #LAYOUT$50,$AA,$05,$0D,$06,$06,$0C,$00,$06,$0E(layout-aa50) }
. UDGTABLE#
N $AA50 #HTML(#AUDIO0(guard-footstep.wav)(#INCLUDE(GuardFootstep)))
  $AA50,$02 Queue sound #N$12.
  $AA52,$03 Process the nested layout at #R$AACC, then return to the base
. coordinates.
  $AA55,$03 Jump to the layout at #R$A9EB.
N $AA58 #UDGTABLE
. { #LAYOUT$58,$AA,$05,$0D,$06,$06,$0C,$00,$06,$0E(layout-aa58) }
. UDGTABLE#
N $AA58 #HTML(#AUDIO0(guard-footstep.wav)(#INCLUDE(GuardFootstep)))
  $AA58,$02 Queue sound #N$12.
  $AA5A,$03 Process the nested layout at #R$AACC, then return to the base
. coordinates.
  $AA5D,$03 Jump to the layout at #R$AA19.
N $AA60 #UDGTABLE
. { #LAYOUT$60,$AA,$05,$0D,$06,$06,$0C,$00,$06,$0E(layout-aa60) }
. UDGTABLE#
N $AA60 #HTML(#AUDIO0(guard-footstep.wav)(#INCLUDE(GuardFootstep)))
  $AA60,$02 Queue sound #N$12.
  $AA62,$03 Process the nested layout at #R$AACC, then return to the base
. coordinates.
  $AA65,$03 Jump to the layout at #R$AA37.
  $AA68,$03 Process the nested layout at #R$ABA4, then return to the base
. coordinates.
  $AA6B,$03 Move the cursor right by #N$01 and down by #N$04.
  $AA6E,$03 Draw tile #N$05 in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $AA71,$03 Draw tile #N$06 in blue ink on yellow paper (#N$31), then move right
. by #N$01.
  $AA74,$03 Draw tile #N$06 in blue ink on yellow paper, mirrored (#N$B1), then
. move right by #N$01.
  $AA77,$03 Draw tile #N$05 in blue ink on black paper, mirrored (#N$81), then
. move left by #N$03 and down by #N($01), taking the paper from the background.
  $AA7A,$03 Draw tile #N$07 in bright red ink on black paper (#N$42), then move
. right by #N($01), taking the paper from the background.
  $AA7D,$03 Draw tile #N$08 in bright red ink on yellow paper (#N$72), then move
. right by #N$01.
  $AA80,$03 Draw tile #N$09 in bright red ink on yellow paper (#N$72), then move
. right by #N$01.
  $AA83,$03 Draw tile #N$07 in bright red ink on black paper, mirrored (#N$C2),
. then move left by #N$03 and down by #N($01), taking the paper from the
. background.
  $AA86,$03 Draw tile #N$0A in bright red ink on black paper (#N$42), then move
. right by #N($01), taking the paper from the background.
  $AA89,$03 Draw tile #N$00 in red ink on red paper (#N$12), then move right by
. #N$01.
  $AA8C,$03 Draw tile #N$0B in bright red ink on yellow paper (#N$72), then move
. right by #N$01.
  $AA8F,$03 Draw tile #N$0A in bright red ink on black paper, mirrored (#N$C2),
. then move left by #N$03 and down by #N($01), taking the paper from the
. background.
  $AA92,$01 Load the stored coordinates and return.
N $AA93 #UDGTABLE
. { #LAYOUT$93,$AA,$02,$0F,$0C,$06,$09(layout-aa93) }
. UDGTABLE#
  $AA93,$03 Process the nested layout at #R$ABA4, then return to the base
. coordinates.
  $AA96,$03 Move the cursor down by #N$03.
  $AA99,$03 Draw tile #N$05 in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $AA9C,$03 Draw tile #N$06 in blue ink on yellow paper (#N$31), then move right
. by #N$01.
  $AA9F,$03 Draw tile #N$06 in blue ink on yellow paper, mirrored (#N$B1), then
. move right by #N$01.
  $AAA2,$03 Draw tile #N$05 in blue ink on black paper, mirrored (#N$81), then
. move left by #N$03 and down by #N($01), taking the paper from the background.
  $AAA5,$03 Draw tile #N$07 in bright red ink on black paper (#N$42), then move
. right by #N($01), taking the paper from the background.
  $AAA8,$03 Draw tile #N$08 in bright red ink on yellow paper (#N$72), then move
. right by #N$01.
  $AAAB,$03 Draw tile #N$09 in bright red ink on yellow paper (#N$72), then move
. right by #N$01.
  $AAAE,$03 Draw tile #N$07 in bright red ink on black paper, mirrored (#N$C2),
. then move left by #N$03 and down by #N($01), taking the paper from the
. background.
  $AAB1,$03 Draw tile #N$0A in bright red ink on black paper (#N$42), then move
. right by #N($01), taking the paper from the background.
  $AAB4,$03 Draw tile #N$00 in red ink on red paper (#N$12), then move right by
. #N$01.
  $AAB7,$03 Draw tile #N$0B in bright red ink on yellow paper (#N$72), then move
. right by #N$01.
  $AABA,$03 Draw tile #N$0A in bright red ink on black paper, mirrored (#N$C2),
. then move left by #N$03 and down by #N($01), taking the paper from the
. background.
  $AABD,$03 Draw tile #N$0C in bright red ink on black paper (#N$42), then move
. right by #N($01), taking the paper from the background.
  $AAC0,$03 Draw tile #N$00 in red ink on red paper (#N$12), then move right by
. #N$01.
  $AAC3,$03 Draw tile #N$0B in bright red ink on yellow paper (#N$72), then move
. right by #N$01.
  $AAC6,$03 Draw tile #N$0C in bright red ink on black paper, mirrored (#N$C2),
. then move left by #N$04 and down by #N($01), taking the paper from the
. background.
  $AAC9,$03 Jump to the layout at #R$AB48.
N $AACC #UDGTABLE
. { #LAYOUT$CC,$AA,$02,$0F,$0C,$06,$09(layout-aacc) }
. UDGTABLE#
  $AACC,$03 Process the nested layout at #R$ABA4, then return to the base
. coordinates.
  $AACF,$03 Move the cursor down by #N$03.
  $AAD2,$03 Draw tile #N$05 in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $AAD5,$03 Draw tile #N$00 in blue ink on blue paper (#N$09), then move right
. by #N$01.
  $AAD8,$03 Draw tile #N$00 in blue ink on blue paper (#N$09), then move right
. by #N$01.
  $AADB,$03 Draw tile #N$05 in blue ink on black paper, mirrored (#N$81), then
. move left by #N$03 and down by #N($01), taking the paper from the background.
  $AADE,$03 Draw tile #N$07 in bright red ink on black paper (#N$42), then move
. right by #N($01), taking the paper from the background.
  $AAE1,$03 Draw tile #N$08 in bright red ink on yellow paper (#N$72), then move
. right by #N$01.
  $AAE4,$03 Draw tile #N$08 in bright red ink on yellow paper, mirrored (#N$F2),
. then move right by #N$01.
  $AAE7,$03 Draw tile #N$07 in bright red ink on black paper, mirrored (#N$C2),
. then move left by #N$03 and down by #N($01), taking the paper from the
. background.
  $AAEA,$03 Draw tile #N$0A in bright red ink on black paper (#N$42), then move
. right by #N($01), taking the paper from the background.
  $AAED,$03 Draw tile #N$00 in red ink on red paper (#N$12), then move right by
. #N$01.
  $AAF0,$03 Draw tile #N$00 in red ink on red paper (#N$12), then move right by
. #N$01.
  $AAF3,$03 Draw tile #N$0A in bright red ink on black paper, mirrored (#N$C2),
. then move left by #N$03 and down by #N($01), taking the paper from the
. background.
  $AAF6,$03 Draw tile #N$0C in bright red ink on black paper (#N$42), then move
. right by #N($01), taking the paper from the background.
  $AAF9,$03 Draw tile #N$00 in red ink on red paper (#N$12), then move right by
. #N$01.
  $AAFC,$03 Draw tile #N$00 in red ink on red paper (#N$12), then move right by
. #N$01.
  $AAFF,$03 Draw tile #N$0C in bright red ink on black paper, mirrored (#N$C2),
. then move left by #N$04 and down by #N($01), taking the paper from the
. background.
  $AB02,$03 Draw tile #N$11 in blue ink on black paper, mirrored (#N$81), then
. move right by #N($01), taking the paper from the background.
  $AB05,$03 Draw tile #N$0D in bright yellow ink on black paper, mirrored
. (#N$C6), then move right by #N($01), taking the paper from the background.
  $AB08,$03 Draw tile #N$00 in red ink on red paper (#N$12), then move right by
. #N$01.
  $AB0B,$03 Draw tile #N$0B in bright red ink on yellow paper (#N$72), then move
. right by #N$01.
  $AB0E,$03 Draw tile #N$30 in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $AB11,$03 Draw tile #N$12 in blue ink on black paper, mirrored (#N$81), then
. move down by #N($01), taking the paper from the background.
  $AB14,$03 Draw tile #N$04 in blue ink on black paper, mirrored (#N$81), then
. move right by #N($01), taking the paper from the background.
  $AB17,$01 Load the stored coordinates and return.
N $AB18 #UDGTABLE
. { #LAYOUT$18,$AB,$09,$0F,$0C,$06,$09(layout-ab18) }
. UDGTABLE#
  $AB18,$03 Process the nested layout at #R$ABA4, then return to the base
. coordinates.
  $AB1B,$03 Move the cursor down by #N$03.
  $AB1E,$03 Draw tile #N$05 in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $AB21,$03 Draw tile #N$13 in bright blue ink on yellow paper (#N$71), then
. move right by #N$01.
  $AB24,$03 Draw tile #N$14 in blue ink on yellow paper (#N$31), then move right
. by #N$01.
  $AB27,$03 Draw tile #N$15 in yellow ink on black paper (#N$06), then move left
. by #N$02 and down by #N($01), taking the paper from the background.
  $AB2A,$03 Draw tile #N$08 in bright red ink on black paper (#N$42), then move
. right by #N($01), taking the paper from the background.
  $AB2D,$03 Draw tile #N$16 in red ink on black paper (#N$02), then move left by
. #N$02 and down by #N($01), taking the paper from the background.
  $AB30,$03 Draw tile #N$17 in red ink on black paper (#N$02), then move right
. by #N($01), taking the paper from the background.
  $AB33,$03 Draw tile #N$18 in bright red ink on black paper (#N$42), then move
. right by #N($01), keeping black paper.
  $AB36,$03 Draw tile #N$19 in bright red ink on yellow paper (#N$72), then move
. right by #N$01.
  $AB39,$03 Draw tile #N$1A in red ink on black paper (#N$02), then move left by
. #N$03 and down by #N($01), taking the paper from the background.
  $AB3C,$03 Draw tile #N$0C in bright red ink on black paper (#N$42), then move
. right by #N($01), keeping black paper.
  $AB3F,$03 Draw tile #N$2F in bright red ink on black paper (#N$42), then move
. right by #N($01), keeping black paper.
  $AB42,$03 Draw tile #N$19 in bright red ink on yellow paper (#N$72), then move
. right by #N$01.
  $AB45,$03 Draw tile #N$1B in red ink on black paper (#N$02), then move left by
. #N$04 and down by #N($01), taking the paper from the background.
N $AB48 #UDGTABLE
. { #LAYOUT$48,$AB,$09,$10,$0C,$06,$02(layout-ab48) }
. UDGTABLE#
  $AB48,$03 Draw tile #N$12 in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $AB4B,$03 Draw tile #N$0D in bright yellow ink on black paper (#N$46), then
. move right by #N($01), taking the paper from the background.
  $AB4E,$03 Draw tile #N$0E in bright red ink on blue paper (#N$4A), then move
. right by #N$01.
  $AB51,$03 Draw tile #N$0F in bright red ink on blue paper (#N$4A), then move
. right by #N$01.
  $AB54,$03 Draw tile #N$10 in bright yellow ink on black paper (#N$46), then
. move right by #N($01), taking the paper from the background.
  $AB57,$03 Draw tile #N$11 in blue ink on black paper (#N$01), then move left
. by #N$05 and down by #N($01), taking the paper from the background.
  $AB5A,$03 Draw tile #N$04 in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $AB5D,$01 Load the stored coordinates and return.
N $AB5E #UDGTABLE
. { #LAYOUT$5E,$AB,$09,$0F,$0C,$06,$09(layout-ab5e) }
. UDGTABLE#
  $AB5E,$03 Process the nested layout at #R$ABA4, then return to the base
. coordinates.
  $AB61,$03 Move the cursor down by #N$03.
  $AB64,$03 Draw tile #N$15 in yellow ink on black paper, mirrored (#N$86), then
. move right by #N($01), taking the paper from the background.
  $AB67,$03 Draw tile #N$14 in blue ink on yellow paper, mirrored (#N$B1), then
. move right by #N$01.
  $AB6A,$03 Draw tile #N$13 in bright blue ink on yellow paper, mirrored
. (#N$F1), then move right by #N$01.
  $AB6D,$03 Draw tile #N$05 in blue ink on black paper, mirrored (#N$81), then
. move left by #N$02 and down by #N($01), taking the paper from the background.
  $AB70,$03 Draw tile #N$16 in red ink on black paper, mirrored (#N$82), then
. move right by #N($01), taking the paper from the background.
  $AB73,$03 Draw tile #N$08 in bright red ink on black paper, mirrored (#N$C2),
. then move left by #N$02 and down by #N($01), taking the paper from the
. background.
  $AB76,$03 Draw tile #N$1A in red ink on black paper, mirrored (#N$82), then
. move right by #N($01), taking the paper from the background.
  $AB79,$03 Draw tile #N$19 in bright red ink on yellow paper, mirrored (#N$F2),
. then move right by #N$01.
  $AB7C,$03 Draw tile #N$18 in bright red ink on black paper, mirrored (#N$C2),
. then move right by #N($01), keeping black paper.
  $AB7F,$03 Draw tile #N$17 in red ink on black paper, mirrored (#N$82), then
. move left by #N$03 and down by #N($01), taking the paper from the background.
  $AB82,$03 Draw tile #N$1B in bright red ink on black paper, mirrored (#N$C2),
. then move right by #N($01), taking the paper from the background.
  $AB85,$03 Draw tile #N$19 in bright red ink on yellow paper, mirrored (#N$F2),
. then move right by #N$01.
  $AB88,$03 Draw tile #N$2F in bright red ink on black paper, mirrored (#N$C2),
. then move right by #N($01), keeping black paper.
  $AB8B,$03 Draw tile #N$0C in bright red ink on black paper, mirrored (#N$C2),
. then move left by #N$04 and down by #N($01), taking the paper from the
. background.
  $AB8E,$03 Draw tile #N$11 in blue ink on black paper, mirrored (#N$81), then
. move right by #N($01), taking the paper from the background.
  $AB91,$03 Draw tile #N$10 in yellow ink on black paper, mirrored (#N$86), then
. move right by #N($01), keeping black paper.
  $AB94,$03 Draw tile #N$0F in bright red ink on blue paper (#N$4A), then move
. right by #N$01.
  $AB97,$03 Draw tile #N$0E in bright red ink on blue paper, mirrored (#N$CA),
. then move right by #N$01.
  $AB9A,$03 Draw tile #N$0D in bright yellow ink on black paper, mirrored
. (#N$C6), then move right by #N($01), taking the paper from the background.
  $AB9D,$03 Draw tile #N$12 in bright blue ink on black paper (#N$41), then move
. down by #N($01), taking the paper from the background.
  $ABA0,$03 Draw tile #N$04 in blue ink on black paper, mirrored (#N$81), then
. move right by #N($01), taking the paper from the background.
  $ABA3,$01 Load the stored coordinates and return.
N $ABA4 #UDGTABLE
. { #LAYOUT$A4,$AB,$02,$10,$0C,$04,$03(layout-aba4) }
. UDGTABLE#
  $ABA4,$02 Set the graphic set to #R$FD05(#N$09).
  $ABA6,$03 Draw tile #N$01 in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $ABA9,$03 Draw tile #N$02 in bright blue ink on black paper (#N$41), then move
. right by #N($01), taking the paper from the background.
  $ABAC,$03 Draw tile #N$02 in bright blue ink on black paper, mirrored (#N$C1),
. then move right by #N($01), taking the paper from the background.
  $ABAF,$03 Draw tile #N$01 in blue ink on black paper, mirrored (#N$81), then
. move left by #N$03 and down by #N($01), taking the paper from the background.
  $ABB2,$02 Start a loop of count #N$02.
  $ABB4,$03 Draw tile #N$03 in bright blue ink on black paper (#N$41), then move
. right by #N($01), taking the paper from the background.
  $ABB7,$03 Draw tile #N$00 in blue ink on blue paper (#N$09), then move right
. by #N$01.
  $ABBA,$03 Draw tile #N$00 in blue ink on blue paper (#N$09), then move right
. by #N$01.
  $ABBD,$03 Draw tile #N$03 in bright blue ink on black paper, mirrored (#N$C1),
. then move left by #N$03 and down by #N($01), taking the paper from the
. background.
  $ABC0,$01 End the current loop.
  $ABC1,$01 Load the stored coordinates and return.
N $ABC2 #UDGTABLE
. { #LAYOUT$C2,$AB,$02,$0D,$07,$06,$0B,$00,$06,$0E(layout-abc2) }
. UDGTABLE#
  $ABC2,$03 Move the cursor down by #N$01 and store it as the base coordinates.
  $ABC5,$03 Process the nested layout at #R$AB18, then return to the base
. coordinates.
  $ABC8,$03 Jump to the layout at #R$ABD1.
N $ABCB #UDGTABLE
. { #LAYOUT$CB,$AB,$02,$0D,$07,$06,$0B,$00,$06,$0E(layout-abcb) }
. UDGTABLE#
  $ABCB,$03 Move the cursor down by #N$01 and store it as the base coordinates.
  $ABCE,$03 Process the nested layout at #R$AB5E, then return to the base
. coordinates.
N $ABD1 #UDGTABLE
. { #LAYOUT$D1,$AB,$09,$10,$14,$04,$03(layout-abd1) }
. UDGTABLE#
  $ABD1,$03 Process the nested layout at #R$AA1C, then return to the base
. coordinates.
  $ABD4,$03 Jump to the layout at #R$AA3A.
N $ABD7 #UDGTABLE
. { #LAYOUT$D7,$AB,$02,$0D,$06,$06,$0C,$00,$06,$0E(layout-abd7) }
. UDGTABLE#
  $ABD7,$03 Process the nested layout at #R$AB18, then return to the base
. coordinates.
  $ABDA,$03 Move the cursor right by #N$01 and down by #N$08.
  $ABDD,$03 Draw tile #N$22 in bright cyan ink on black paper (#N$45), then move
. right by #N($01), taking the paper from the background.
  $ABE0,$03 Draw tile #N$23 in cyan ink on black paper, mirrored (#N$85), then
. move left by #N$01 and down by #N($01), taking the paper from the background.
  $ABE3,$02 Start a loop of count #N$02.
  $ABE5,$03 Draw tile #N$23 in cyan ink on black paper (#N$05), then move right
. by #N($01), taking the paper from the background.
  $ABE8,$03 Draw tile #N$23 in cyan ink on black paper, mirrored (#N$85), then
. move left by #N$01 and down by #N($01), taking the paper from the background.
  $ABEB,$01 End the current loop.
  $ABEC,$03 Draw tile #N$24 in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $ABEF,$03 Draw tile #N$25 in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $ABF2,$01 Load the stored coordinates and return.
N $ABF3 #UDGTABLE
. { #LAYOUT$F3,$AB,$02,$0D,$06,$06,$0C,$00,$06,$0E(layout-abf3) }
. UDGTABLE#
  $ABF3,$03 Process the nested layout at #R$AB18, then return to the base
. coordinates.
  $ABF6,$03 Move the cursor right by #N$01 and down by #N$08.
  $ABF9,$03 Draw tile #N$22 in bright cyan ink on black paper (#N$45), then move
. right by #N($01), taking the paper from the background.
  $ABFC,$03 Draw tile #N$00 in cyan ink on cyan paper (#N$2D), then move right
. by #N$01.
  $ABFF,$03 Draw tile #N$28 in bright cyan ink on black paper (#N$45), then move
. left by #N$02 and down by #N($01), taking the paper from the background.
  $AC02,$03 Draw tile #N$26 in cyan ink on black paper (#N$05), then move right
. by #N($01), taking the paper from the background.
  $AC05,$03 Draw tile #N$26 in bright cyan ink on black paper, mirrored (#N$C5),
. then move right by #N($01), taking the paper from the background.
N $AC08 #UDGTABLE
. { #LAYOUT$08,$AC,$09,$0E,$0C,$04,$03(layout-ac08) }
. UDGTABLE#
  $AC08,$03 Draw tile #N$0C in bright cyan ink on black paper (#N$45), then move
. left by #N$02 and down by #N($01), taking the paper from the background.
  $AC0B,$03 Draw tile #N$23 in cyan ink on black paper (#N$05), then move right
. by #N($01), taking the paper from the background.
  $AC0E,$03 Draw tile #N$23 in cyan ink on black paper, mirrored (#N$85), then
. move right by #N($01), taking the paper from the background.
  $AC11,$03 Draw tile #N$1D in blue ink on black paper, mirrored (#N$81), then
. move right by #N($01), taking the paper from the background.
  $AC14,$03 Draw tile #N$1C in blue ink on black paper, mirrored (#N$81), then
. move left by #N$03 and down by #N($01), taking the paper from the background.
  $AC17,$03 Draw tile #N$24 in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $AC1A,$03 Draw tile #N$25 in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $AC1D,$01 Load the stored coordinates and return.
N $AC1E #UDGTABLE
. { #LAYOUT$1E,$AC,$02,$0D,$06,$06,$0C,$00,$06,$0E(layout-ac1e) }
. UDGTABLE#
N $AC1E #HTML(#AUDIO0(guard-footstep.wav)(#INCLUDE(GuardFootstep)))
  $AC1E,$02 Queue sound #N$12.
  $AC20,$03 Process the nested layout at #R$AB18, then return to the base
. coordinates.
  $AC23,$03 Move the cursor right by #N$01 and down by #N$08.
  $AC26,$03 Draw tile #N$22 in bright cyan ink on black paper (#N$45), then move
. right by #N($01), taking the paper from the background.
  $AC29,$03 Draw tile #N$23 in cyan ink on black paper, mirrored (#N$85), then
. move left by #N$01 and down by #N($01), taking the paper from the background.
  $AC2C,$03 Draw tile #N$29 in cyan ink on black paper (#N$05), then move right
. by #N($01), taking the paper from the background.
  $AC2F,$03 Draw tile #N$2A in bright cyan ink on black paper (#N$45), then move
. right by #N($01), taking the paper from the background.
  $AC32,$03 Draw tile #N$2B in cyan ink on black paper (#N$05), then move left
. by #N$03 and down by #N($01), taking the paper from the background.
  $AC35,$03 Draw tile #N$2B in cyan ink on black paper, mirrored (#N$85), then
. move right by #N($01), taking the paper from the background.
  $AC38,$03 Draw tile #N$2A in bright cyan ink on black paper, mirrored (#N$C5),
. then move right by #N($01), taking the paper from the background.
  $AC3B,$03 Draw tile #N$23 in bright cyan ink on black paper (#N$45), then move
. right by #N($01), taking the paper from the background.
N $AC3E #UDGTABLE
. { #LAYOUT$3E,$AC,$09,$0D,$0C,$04,$02(layout-ac3e) }
. UDGTABLE#
  $AC3E,$03 Draw tile #N$23 in cyan ink on black paper, mirrored (#N$85), then
. move left by #N$03 and down by #N($01), taking the paper from the background.
  $AC41,$03 Draw tile #N$24 in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $AC44,$03 Draw tile #N$25 in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $AC47,$03 Draw tile #N$24 in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $AC4A,$03 Draw tile #N$25 in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $AC4D,$01 Load the stored coordinates and return.
N $AC4E #UDGTABLE
. { #LAYOUT$4E,$AC,$02,$0D,$06,$06,$0C,$00,$06,$0E(layout-ac4e) }
. UDGTABLE#
  $AC4E,$03 Process the nested layout at #R$AB18, then return to the base
. coordinates.
  $AC51,$03 Move the cursor right by #N$01 and down by #N$08.
  $AC54,$03 Draw tile #N$22 in bright cyan ink on black paper (#N$45), then move
. right by #N($01), taking the paper from the background.
  $AC57,$03 Draw tile #N$23 in cyan ink on black paper, mirrored (#N$85), then
. move left by #N$02 and down by #N($01), taking the paper from the background.
  $AC5A,$03 Draw tile #N$26 in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $AC5D,$03 Draw tile #N$2C in bright cyan ink on black paper (#N$45), then move
. right by #N($01), taking the paper from the background.
  $AC60,$03 Draw tile #N$23 in cyan ink on black paper, mirrored (#N$85), then
. move left by #N$02 and down by #N($01), taking the paper from the background.
  $AC63,$03 Draw tile #N$1C in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $AC66,$03 Draw tile #N$22 in bright cyan ink on black paper (#N$45), then move
. right by #N($01), taking the paper from the background.
  $AC69,$03 Draw tile #N$23 in cyan ink on black paper, mirrored (#N$85), then
. move left by #N$01 and down by #N($01), taking the paper from the background.
  $AC6C,$03 Draw tile #N$24 in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $AC6F,$03 Draw tile #N$25 in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $AC72,$01 Load the stored coordinates and return.
N $AC73 #UDGTABLE
. { #LAYOUT$73,$AC,$02,$0D,$06,$06,$0C,$00,$06,$0E(layout-ac73) }
. UDGTABLE#
  $AC73,$03 Process the nested layout at #R$AB18, then return to the base
. coordinates.
  $AC76,$03 Move the cursor right by #N$01 and down by #N$08.
  $AC79,$03 Draw tile #N$22 in bright cyan ink on black paper (#N$45), then move
. right by #N($01), taking the paper from the background.
  $AC7C,$03 Draw tile #N$2C in bright cyan ink on black paper, mirrored (#N$C5),
. then move right by #N($01), taking the paper from the background.
  $AC7F,$03 Draw tile #N$28 in bright cyan ink on black paper (#N$45), then move
. left by #N$02 and down by #N($01), taking the paper from the background.
  $AC82,$03 Draw tile #N$23 in cyan ink on black paper (#N$05), then move right
. by #N($01), taking the paper from the background.
  $AC85,$03 Draw tile #N$23 in bright cyan ink on black paper, mirrored (#N$C5),
. then move right by #N($01), taking the paper from the background.
  $AC88,$03 Jump to the layout at #R$AC08.
N $AC8B #UDGTABLE
. { #LAYOUT$8B,$AC,$02,$0D,$06,$06,$0C,$00,$06,$0E(layout-ac8b) }
. UDGTABLE#
N $AC8B #HTML(#AUDIO0(guard-footstep.wav)(#INCLUDE(GuardFootstep)))
  $AC8B,$02 Queue sound #N$12.
  $AC8D,$03 Process the nested layout at #R$AB18, then return to the base
. coordinates.
  $AC90,$03 Move the cursor right by #N$01 and down by #N$08.
  $AC93,$03 Draw tile #N$22 in bright cyan ink on black paper (#N$45), then move
. right by #N($01), taking the paper from the background.
  $AC96,$03 Draw tile #N$23 in cyan ink on black paper, mirrored (#N$85), then
. move left by #N$01 and down by #N($01), taking the paper from the background.
  $AC99,$03 Draw tile #N$23 in cyan ink on black paper (#N$05), then move right
. by #N($01), taking the paper from the background.
  $AC9C,$03 Draw tile #N$2D in bright cyan ink on black paper (#N$45), then move
. right by #N($01), taking the paper from the background.
  $AC9F,$03 Draw tile #N$2B in cyan ink on black paper (#N$05), then move left
. by #N$03 and down by #N($01), taking the paper from the background.
  $ACA2,$03 Draw tile #N$2B in cyan ink on black paper, mirrored (#N$85), then
. move right by #N($01), taking the paper from the background.
  $ACA5,$03 Draw tile #N$2A in bright cyan ink on black paper, mirrored (#N$C5),
. then move right by #N($01), taking the paper from the background.
  $ACA8,$03 Draw tile #N$2E in bright cyan ink on black paper (#N$45), then move
. right by #N($01), taking the paper from the background.
  $ACAB,$03 Jump to the layout at #R$AC3E.
N $ACAE #UDGTABLE
. { #LAYOUT$AE,$AC,$02,$0D,$06,$06,$0C,$00,$06,$0E(layout-acae) }
. UDGTABLE#
  $ACAE,$03 Process the nested layout at #R$AB18, then return to the base
. coordinates.
  $ACB1,$03 Move the cursor right by #N$01 and down by #N$08.
  $ACB4,$03 Draw tile #N$22 in bright cyan ink on black paper (#N$45), then move
. right by #N($01), taking the paper from the background.
  $ACB7,$03 Draw tile #N$23 in cyan ink on black paper, mirrored (#N$85), then
. move left by #N$02 and down by #N($01), taking the paper from the background.
  $ACBA,$03 Draw tile #N$26 in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $ACBD,$03 Draw tile #N$27 in bright cyan ink on black paper (#N$45), then move
. right by #N($01), taking the paper from the background.
  $ACC0,$03 Draw tile #N$23 in cyan ink on black paper, mirrored (#N$85), then
. move left by #N$02 and down by #N($01), taking the paper from the background.
  $ACC3,$03 Draw tile #N$1C in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $ACC6,$03 Draw tile #N$26 in bright cyan ink on black paper (#N$45), then move
. right by #N($01), taking the paper from the background.
  $ACC9,$03 Draw tile #N$26 in bright cyan ink on black paper, mirrored (#N$C5),
. then move left by #N$01 and down by #N($01), taking the paper from the
. background.
  $ACCC,$03 Draw tile #N$24 in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $ACCF,$03 Draw tile #N$25 in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $ACD2,$01 Load the stored coordinates and return.
N $ACD3 #UDGTABLE
. { #LAYOUT$D3,$AC,$02,$0D,$06,$06,$0C,$00,$06,$0E(layout-acd3) }
. UDGTABLE#
  $ACD3,$03 Process the nested layout at #R$AB5E, then return to the base
. coordinates.
  $ACD6,$03 Move the cursor right by #N$01 and down by #N$08.
  $ACD9,$03 Draw tile #N$23 in cyan ink on black paper (#N$05), then move right
. by #N($01), taking the paper from the background.
  $ACDC,$03 Draw tile #N$22 in bright cyan ink on black paper, mirrored (#N$C5),
. then move left by #N$01 and down by #N($01), taking the paper from the
. background.
  $ACDF,$02 Start a loop of count #N$02.
  $ACE1,$03 Draw tile #N$23 in cyan ink on black paper (#N$05), then move right
. by #N($01), taking the paper from the background.
  $ACE4,$03 Draw tile #N$23 in cyan ink on black paper, mirrored (#N$85), then
. move left by #N$01 and down by #N($01), taking the paper from the background.
  $ACE7,$01 End the current loop.
  $ACE8,$03 Draw tile #N$25 in blue ink on black paper, mirrored (#N$81), then
. move right by #N($01), taking the paper from the background.
  $ACEB,$03 Draw tile #N$24 in blue ink on black paper, mirrored (#N$81), then
. move right by #N($01), taking the paper from the background.
  $ACEE,$01 Load the stored coordinates and return.
N $ACEF #UDGTABLE
. { #LAYOUT$EF,$AC,$02,$0D,$06,$06,$0C,$00,$06,$0E(layout-acef) }
. UDGTABLE#
  $ACEF,$03 Process the nested layout at #R$AB5E, then return to the base
. coordinates.
  $ACF2,$03 Move the cursor down by #N$08.
  $ACF5,$03 Draw tile #N$28 in bright cyan ink on black paper, mirrored (#N$C5),
. then move right by #N($01), taking the paper from the background.
  $ACF8,$03 Draw tile #N$00 in cyan ink on cyan paper (#N$2D), then move right
. by #N$01.
  $ACFB,$03 Draw tile #N$22 in cyan ink on black paper, mirrored (#N$85), then
. move left by #N$02 and down by #N($01), taking the paper from the background.
  $ACFE,$03 Draw tile #N$0C in bright cyan ink on black paper, mirrored (#N$C5),
. then move right by #N($01), taking the paper from the background.
  $AD01,$03 Draw tile #N$26 in bright cyan ink on black paper (#N$45), then move
. right by #N($01), taking the paper from the background.
  $AD04,$03 Draw tile #N$26 in cyan ink on black paper, mirrored (#N$85), then
. move left by #N$03 and down by #N($01), taking the paper from the background.
  $AD07,$03 Jump to the layout at #R$AD67.
N $AD0A #UDGTABLE
. { #LAYOUT$0A,$AD,$02,$0D,$06,$06,$0C,$00,$06,$0E(layout-ad0a) }
. UDGTABLE#
N $AD0A #HTML(#AUDIO0(guard-footstep.wav)(#INCLUDE(GuardFootstep)))
  $AD0A,$02 Queue sound #N$12.
  $AD0C,$03 Process the nested layout at #R$AB5E, then return to the base
. coordinates.
  $AD0F,$03 Move the cursor right by #N$01 and down by #N$08.
  $AD12,$03 Draw tile #N$23 in cyan ink on black paper (#N$05), then move right
. by #N($01), taking the paper from the background.
  $AD15,$03 Draw tile #N$22 in bright cyan ink on black paper, mirrored (#N$C5),
. then move left by #N$02 and down by #N($01), taking the paper from the
. background.
  $AD18,$03 Draw tile #N$2B in cyan ink on black paper, mirrored (#N$85), then
. move right by #N($01), taking the paper from the background.
  $AD1B,$03 Draw tile #N$2A in bright cyan ink on black paper, mirrored (#N$C5),
. then move right by #N($01), taking the paper from the background.
  $AD1E,$03 Draw tile #N$29 in bright cyan ink on black paper, mirrored (#N$C5),
. then move left by #N$02 and down by #N($01), taking the paper from the
. background.
  $AD21,$03 Draw tile #N$23 in cyan ink on black paper (#N$05), then move right
. by #N($01), taking the paper from the background.
  $AD24,$03 Draw tile #N$23 in bright cyan ink on black paper, mirrored (#N$C5),
. then move right by #N($01), taking the paper from the background.
  $AD27,$03 Jump to the layout at #R$AD97.
N $AD2A #UDGTABLE
. { #LAYOUT$2A,$AD,$02,$0D,$06,$06,$0C,$00,$06,$0E(layout-ad2a) }
. UDGTABLE#
  $AD2A,$03 Process the nested layout at #R$AB5E, then return to the base
. coordinates.
  $AD2D,$03 Move the cursor right by #N$01 and down by #N$08.
  $AD30,$03 Draw tile #N$23 in cyan ink on black paper (#N$05), then move right
. by #N($01), taking the paper from the background.
  $AD33,$03 Draw tile #N$22 in bright cyan ink on black paper, mirrored (#N$C5),
. then move left by #N$01 and down by #N($01), taking the paper from the
. background.
  $AD36,$03 Draw tile #N$23 in cyan ink on black paper (#N$05), then move right
. by #N($01), taking the paper from the background.
  $AD39,$03 Draw tile #N$2C in bright cyan ink on black paper, mirrored (#N$C5),
. then move right by #N($01), taking the paper from the background.
  $AD3C,$03 Draw tile #N$26 in blue ink on black paper, mirrored (#N$81), then
. move left by #N$02 and down by #N($01), taking the paper from the background.
  $AD3F,$03 Draw tile #N$23 in cyan ink on black paper (#N$05), then move right
. by #N($01), taking the paper from the background.
  $AD42,$03 Draw tile #N$23 in bright cyan ink on black paper, mirrored (#N$C5),
. then move right by #N($01), taking the paper from the background.
  $AD45,$03 Draw tile #N$1C in blue ink on black paper, mirrored (#N$81), then
. move left by #N$02 and down by #N($01), taking the paper from the background.
  $AD48,$03 Draw tile #N$25 in blue ink on black paper, mirrored (#N$81), then
. move right by #N($01), taking the paper from the background.
  $AD4B,$03 Draw tile #N$24 in blue ink on black paper, mirrored (#N$81), then
. move right by #N($01), taking the paper from the background.
  $AD4E,$01 Load the stored coordinates and return.
N $AD4F #UDGTABLE
. { #LAYOUT$4F,$AD,$02,$0D,$06,$06,$0C,$00,$06,$0E(layout-ad4f) }
. UDGTABLE#
  $AD4F,$03 Process the nested layout at #R$AB5E, then return to the base
. coordinates.
  $AD52,$03 Move the cursor down by #N$08.
  $AD55,$03 Draw tile #N$28 in bright cyan ink on black paper, mirrored (#N$C5),
. then move right by #N($01), taking the paper from the background.
  $AD58,$03 Draw tile #N$2C in bright cyan ink on black paper (#N$45), then move
. right by #N($01), taking the paper from the background.
  $AD5B,$03 Draw tile #N$22 in cyan ink on black paper, mirrored (#N$85), then
. move left by #N$02 and down by #N($01), taking the paper from the background.
  $AD5E,$03 Draw tile #N$0C in bright cyan ink on black paper, mirrored (#N$C5),
. then move right by #N($01), taking the paper from the background.
  $AD61,$03 Draw tile #N$23 in bright cyan ink on black paper (#N$45), then move
. right by #N($01), taking the paper from the background.
  $AD64,$03 Draw tile #N$23 in cyan ink on black paper, mirrored (#N$85), then
. move left by #N$03 and down by #N($01), taking the paper from the background.
N $AD67 #UDGTABLE
. { #LAYOUT$67,$AD,$09,$10,$0C,$04,$02(layout-ad67) }
. UDGTABLE#
  $AD67,$03 Draw tile #N$1C in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $AD6A,$03 Draw tile #N$1D in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $AD6D,$03 Draw tile #N$23 in bright cyan ink on black paper (#N$45), then move
. right by #N($01), taking the paper from the background.
  $AD70,$03 Draw tile #N$23 in cyan ink on black paper, mirrored (#N$85), then
. move left by #N$01 and down by #N($01), taking the paper from the background.
  $AD73,$03 Draw tile #N$25 in blue ink on black paper, mirrored (#N$81), then
. move right by #N($01), taking the paper from the background.
  $AD76,$03 Draw tile #N$24 in blue ink on black paper, mirrored (#N$81), then
. move right by #N($01), taking the paper from the background.
  $AD79,$01 Load the stored coordinates and return.
N $AD7A #UDGTABLE
. { #LAYOUT$7A,$AD,$02,$0D,$06,$06,$0C,$00,$06,$0E(layout-ad7a) }
. UDGTABLE#
N $AD7A #HTML(#AUDIO0(guard-footstep.wav)(#INCLUDE(GuardFootstep)))
  $AD7A,$02 Queue sound #N$12.
  $AD7C,$03 Process the nested layout at #R$AB5E, then return to the base
. coordinates.
  $AD7F,$03 Move the cursor right by #N$01 and down by #N$08.
  $AD82,$03 Draw tile #N$23 in cyan ink on black paper (#N$05), then move right
. by #N($01), taking the paper from the background.
  $AD85,$03 Draw tile #N$22 in bright cyan ink on black paper, mirrored (#N$C5),
. then move left by #N$02 and down by #N($01), taking the paper from the
. background.
  $AD88,$03 Draw tile #N$2B in cyan ink on black paper, mirrored (#N$85), then
. move right by #N($01), taking the paper from the background.
  $AD8B,$03 Draw tile #N$2D in bright cyan ink on black paper, mirrored (#N$C5),
. then move right by #N($01), taking the paper from the background.
  $AD8E,$03 Draw tile #N$23 in cyan ink on black paper, mirrored (#N$85), then
. move left by #N$02 and down by #N($01), taking the paper from the background.
  $AD91,$03 Draw tile #N$23 in cyan ink on black paper (#N$05), then move right
. by #N($01), taking the paper from the background.
  $AD94,$03 Draw tile #N$2E in bright cyan ink on black paper, mirrored (#N$C5),
. then move right by #N($01), taking the paper from the background.
N $AD97 #UDGTABLE
. { #LAYOUT$97,$AD,$09,$0E,$0C,$04,$02(layout-ad97) }
. UDGTABLE#
  $AD97,$03 Draw tile #N$2A in bright cyan ink on black paper (#N$45), then move
. right by #N($01), taking the paper from the background.
  $AD9A,$03 Draw tile #N$2B in cyan ink on black paper (#N$05), then move left
. by #N$03 and down by #N($01), taking the paper from the background.
  $AD9D,$02 Start a loop of count #N$02.
  $AD9F,$03 Draw tile #N$25 in blue ink on black paper, mirrored (#N$81), then
. move right by #N($01), taking the paper from the background.
  $ADA2,$03 Draw tile #N$24 in blue ink on black paper, mirrored (#N$81), then
. move right by #N($01), taking the paper from the background.
  $ADA5,$01 End the current loop.
  $ADA6,$01 Load the stored coordinates and return.
N $ADA7 #UDGTABLE
. { #LAYOUT$A7,$AD,$02,$0D,$06,$06,$0C,$00,$06,$0E(layout-ada7) }
. UDGTABLE#
  $ADA7,$03 Process the nested layout at #R$AB5E, then return to the base
. coordinates.
  $ADAA,$03 Move the cursor right by #N$01 and down by #N$08.
  $ADAD,$03 Draw tile #N$23 in cyan ink on black paper (#N$05), then move right
. by #N($01), taking the paper from the background.
  $ADB0,$03 Draw tile #N$22 in bright cyan ink on black paper, mirrored (#N$C5),
. then move left by #N$01 and down by #N($01), taking the paper from the
. background.
  $ADB3,$03 Draw tile #N$23 in cyan ink on black paper (#N$05), then move right
. by #N($01), taking the paper from the background.
  $ADB6,$03 Draw tile #N$27 in bright cyan ink on black paper, mirrored (#N$C5),
. then move right by #N($01), taking the paper from the background.
  $ADB9,$03 Draw tile #N$26 in blue ink on black paper, mirrored (#N$81), then
. move left by #N$02 and down by #N($01), taking the paper from the background.
  $ADBC,$03 Draw tile #N$26 in cyan ink on black paper (#N$05), then move right
. by #N($01), taking the paper from the background.
  $ADBF,$03 Draw tile #N$26 in cyan ink on black paper, mirrored (#N$85), then
. move right by #N($01), taking the paper from the background.
  $ADC2,$03 Draw tile #N$1C in blue ink on black paper, mirrored (#N$81), then
. move left by #N$02 and down by #N($01), taking the paper from the background.
  $ADC5,$03 Draw tile #N$25 in blue ink on black paper, mirrored (#N$81), then
. move right by #N($01), taking the paper from the background.
  $ADC8,$03 Draw tile #N$24 in blue ink on black paper, mirrored (#N$81), then
. move right by #N($01), taking the paper from the background.
  $ADCB,$01 Load the stored coordinates and return.
N $ADCC #UDGTABLE
. { #LAYOUT$CC,$AD,$02,$04,$07,$1C,$0B,$00,$06,$05(layout-adcc) }
. UDGTABLE#
  $ADCC,$03 Process the nested layout at #R$ABC2, then return to the base
. coordinates.
  $ADCF,$03 Move the cursor right by #N$05 and down by #N$07.
  $ADD2,$02 Start a loop of count #N$20.
  $ADD4,$03 Draw tile #N$31 in white ink on black paper (#N$07), then move right
. by #N($01), taking the paper from the background.
  $ADD7,$01 End the current loop.
  $ADD8,$01 Load the stored coordinates and return.
N $ADD9 #UDGTABLE
. { #LAYOUT$D9,$AD,$02,$00,$07,$1E,$0B,$00,$06,$19(layout-add9) }
. UDGTABLE#
  $ADD9,$03 Process the nested layout at #R$ABCB, then return to the base
. coordinates.
  $ADDC,$03 Move the cursor left by #N$02 and down by #N$07.
  $ADDF,$02 Start a loop of count #N$20.
  $ADE1,$03 Draw tile #N$31 in white ink on black paper (#N$07), then move right
. by #N($01), taking the paper from the background.
  $ADE4,$03 Move the cursor left by #N$02.
  $ADE7,$01 End the current loop.
  $ADE8,$01 Load the stored coordinates and return.

b $ADE9 Simple State Data: Level 2
@ $ADE9 label=SimpleStateData_LevelTwo
D $ADE9 Six bytes for each entity: the room, the depth, the address of the
. graphic layout, and the y- and x-coordinates.
  $ADE9,$BA,$06
  $AEA3,$01 Terminator.

b $AEA4 Complex State Data: Level 2
@ $AEA4 label=ComplexStateData_LevelTwo
D $AEA4 Twelve bytes for each entity: the room, the depth, the address of the
. graphic layout, the positions of the top, left, bottom and right edges, the
. type, two sets of flags, and then one byte for the direction (bits 0-3) and
. the sides that it can be touched from (bits 4-7). For a door, the first set of
. flags is the room that it leads to.
  $AEA4,$0C Door at the back to room #N($05), in room #N$01 using the layout at
. #R$7CFF.
  $AEB0,$0C Door at the back to room #N($04), in room #N$02 using the layout at
. #R$7CFF.
  $AEBC,$0C Fireplace in room #N($02), using the layout at #R$7B48.
  $AEC8,$0C Door at the back to room #N($0D), in room #N$03 using the layout at
. #R$796E.
@ $AED4 label=StateData_WallPanels
  $AED4,$0C Wall panels in room #N($03), using the layout at #R$7A23.
  $AEE0,$0C Scenery in room #N($04), using the layout at #R$B2F1.
  $AEEC,$0C Scenery in room #N($04), using the layout at #R$B297.
  $AEF8,$0C Stairs in room #N($07), using the layout at #R$781B.
  $AF04,$0C Stairs in room #N($09), using the layout at #R$781B.
  $AF10,$0C Door at the back to room #N($06), in room #N$07 using the layout at
. #R$7710.
  $AF1C,$0C Lever in room #N($08), using the layout at #R$77A8.
  $AF28,$0C Door at the back to room #N($08), in room #N$09 using the layout at
. #R$7710.
  $AF34,$0C Door at the back to room #N($09), in room #N$0C using the layout at
. #R$796E.
  $AF40,$0C Fireplace in room #N($0E), using the layout at #R$7B48.
  $AF4C,$0C Flunky in room #N($01), using the layout at #R$71B8.
  $AF58,$0C Guard in room #N($01), using the layout at #R$A9E8.
@ $AF64 label=StateData_Fergie
  $AF64,$0C Fergie in room #N($0E), using the layout at #R$BB4A.
@ $AF70 label=StateData_Andrew
  $AF70,$0C Andrew in room #N($04), using the layout at #R$BD25.
@ $AF7C label=StateData_EdgeOfBath
  $AF7C,$0C Edge of the bath in room #N($04), using the layout at #R$B23D.
  $AF88,$0C Matches, using the layout at #R$79DC.
  $AF94,$0C Autograph book, using the layout at #R$79D3.
@ $AFA0 label=StateData_AircraftCarrier
  $AFA0,$0C Aircraft carrier in room #N($0B), using the layout at #R$B3D5.
@ $AFAC label=StateData_Bomb
  $AFAC,$0C Bomb in room #N($0A), using the layout at #R$B31E.
@ $AFB8 label=StateData_TinOfPaint
  $AFB8,$0C Tin of red paint in room #N($04), using the layout at #R$B391.
  $AFC4,$0C Clock that shows the time left in room #N($02), using the layout at
. #R$79C6.
@ $AFD0 label=StateData_Tugboat
  $AFD0,$0C Tugboat in room #N($02), using the layout at #R$B3CC.
@ $AFDC label=StateData_ToyWarship
  $AFDC,$0C Toy warship in room #N($02), using the layout at #R$B3B9.
  $AFE8,$0C Toy boat in room #N($03), using the layout at #R$B3A6.
  $AFF4,$0C Remote control in room #N($0E), using the layout at #R$B3EB.
@ $B000 label=StateData_Helicopter
  $B000,$0C Helicopter in room #N($02), using the layout at #R$B44B.
  $B00C,$0C Table in room #N($03), using the layout at #R$79E5.
  $B018,$0C Scenery in room #N($0E), using the layout at #R$796E.
  $B024,$0C Table in front of Fergie in room #N($0E), using the layout at
. #R$79E5.
  $B030,$0C Door at the front back to room #N$02 of level #N($01), in room #N$01
. using the layout at #R$7CFF.
  $B03C,$0C Door at the front to room #N($02), in room #N$04 using the layout at
. #R$7CFF.
  $B048,$0C Door at the front to room #N($01), in room #N$05 using the layout at
. #R$7CFF.
  $B054,$0C Door at the front to room #N($07), in room #N$06 using the layout at
. #R$76F2.
  $B060,$0C Scenery in room #N($07), using the layout at #R$796E.
  $B06C,$0C Door at the front to room #N($09), in room #N$08 using the layout at
. #R$76F2.
  $B078,$0C Door at the front to room #N($0C), in room #N$09 using the layout at
. #R$796E.
  $B084,$0C Door at the front to room #N($03), in room #N$0D using the layout at
. #R$796E.
  $B090,$0C Scenery in room #N($0A), using the layout at #R$7871.
  $B09C,$0C Opening in room #N($0A), using the layout at #R$76EF.
  $B0A8,$0C Scenery in room #N($0B), using the layout at #R$7871.
@ $B0B4 label=StateData_Portcullis
  $B0B4,$0C Portcullis in room #N($0B), using the layout at #R$B21E.
  $B0C0,$0C Opening in room #N($0B), using the layout at #R$76EF.
@ $B0CC label=StateData_HangingSkeleton
  $B0CC,$0C Hanging skeleton in room #N($0B), using the layout at #R$B45D.
  $B0D8,$0C Scenery in room #N($0C), using the layout at #R$7871.
  $B0E4,$0C Opening in room #N($0C), using the layout at #R$76EF.
  $B0F0,$0C Scenery in room #N($02), using the layout at #R$7F37.
  $B0FC,$0C Scenery in room #N($02), using the layout at #R$7F37.
  $B108,$0C Scenery in room #N($03), using the layout at #R$7F37.
  $B114,$0C Scenery in room #N($0A), using the layout at #R$7701.
  $B120,$0C Scenery in room #N($0A), using the layout at #R$7701.
  $B12C,$0C Scenery in room #N($0B), using the layout at #R$7701.
  $B138,$0C Scenery in room #N($0B), using the layout at #R$7701.
  $B144,$0C Scenery in room #N($0C), using the layout at #R$7701.
  $B150,$0C Scenery in room #N($0C), using the layout at #R$7701.
  $B15C,$0C Open autograph book, using the layout at #R$84F0.
  $B168,$01 Terminator.

b $B169 Room Data: Level 2
@ $B169 label=RoomData_Level2
D $B169 Five bytes for each room, copied to #R$6D9F by #R$9394: the
. number of depth levels, then the left, right, top and bottom edges of
. the room in character cells. Each picture is drawn by the game's own
. routines: #R$89A2, #R$9394, #R$93CA, #R$9374, #R$9836 and #R$94A5.
N $B169 #UDGTABLE { #ROOM$02,$00(level-2-room-00) } UDGTABLE#
  $B169,$05 Room #N$00 (the open book).
N $B16E #UDGTABLE { #ROOM$02,$01(level-2-room-01) } UDGTABLE#
  $B16E,$05 Room #N$01.
N $B173 #UDGTABLE { #ROOM$02,$02(level-2-room-02) } UDGTABLE#
  $B173,$05 Room #N$02.
N $B178 #UDGTABLE { #ROOM$02,$03(level-2-room-03) } UDGTABLE#
  $B178,$05 Room #N$03.
N $B17D #UDGTABLE { #ROOM$02,$04(level-2-room-04) } UDGTABLE#
  $B17D,$05 Room #N$04.
N $B182 #UDGTABLE { #ROOM$02,$05(level-2-room-05) } UDGTABLE#
  $B182,$05 Room #N$05.
N $B187 #UDGTABLE { #ROOM$02,$06(level-2-room-06) } UDGTABLE#
  $B187,$05 Room #N$06.
N $B18C #UDGTABLE { #ROOM$02,$07(level-2-room-07) } UDGTABLE#
  $B18C,$05 Room #N$07.
N $B191 #UDGTABLE { #ROOM$02,$08(level-2-room-08) } UDGTABLE#
  $B191,$05 Room #N$08.
N $B196 #UDGTABLE { #ROOM$02,$09(level-2-room-09) } UDGTABLE#
  $B196,$05 Room #N$09.
N $B19B #UDGTABLE { #ROOM$02,$0A(level-2-room-10) } UDGTABLE#
  $B19B,$05 Room #N$0A.
N $B1A0 #UDGTABLE { #ROOM$02,$0B(level-2-room-11) } UDGTABLE#
  $B1A0,$05 Room #N$0B.
N $B1A5 #UDGTABLE { #ROOM$02,$0C(level-2-room-12) } UDGTABLE#
  $B1A5,$05 Room #N$0C.
N $B1AA #UDGTABLE { #ROOM$02,$0D(level-2-room-13) } UDGTABLE#
  $B1AA,$05 Room #N$0D.
N $B1AF #UDGTABLE { #ROOM$02,$0E(level-2-room-14) } UDGTABLE#
  $B1AF,$05 Room #N$0E.

b $B1B4 Connected Rooms: Level 2
@ $B1B4 label=ConnectedRooms_LevelTwo
D $B1B4 Pairs of rooms that are next to each other, and then pairs that are
. joined by a door.
  $B1B4,$12,$02 Rooms on the left and the right.
  $B1C6,$10,$02 Rooms with the door at the back and the front.

b $B1D6 Graphic Layout: Bathroom
@ $B1D6 label=GraphicLayout_Bathroom
D $B1D6 Signs, a bath, a towel rail, a water heater, two kinds of bomb and an
. explosion.
N $B1D6 #UDGTABLE
. { #LAYOUT$D6,$B1,$05,$10,$0C,$06,$05(layout-b1d6) }
. UDGTABLE#
  $B1D6,$02 Set the graphic set to #R$EE4D(#N$05).
  $B1D8,$02 Set the current attribute to #COLOUR$06.
  $B1DA,$02 Draw tile #N($3A), then move right by #N($04), taking the paper from
. the background.
  $B1DC,$02 Draw tile #N($3A), then move left by #N$04 and down by #N($01),
. taking the paper from the background.
  $B1DE,$02 Draw tile #N($0C), then move right by #N($01), taking the paper from
. the background.
  $B1E0,$02 Draw tile #N($0D), then move right by #N($01), taking the paper from
. the background.
  $B1E2,$02 Draw tile #N($0D), then move right by #N($01), taking the paper from
. the background.
  $B1E4,$02 Draw tile #N($0D), then move right by #N($01), taking the paper from
. the background.
  $B1E6,$02 Draw tile #N($0D), then move right by #N($01), taking the paper from
. the background.
  $B1E8,$02 Draw tile #N($14), then move left by #N$05 and down by #N($01),
. taking the paper from the background.
  $B1EA,$02 Draw tile #N($0F), then move right by #N($05), taking the paper from
. the background.
  $B1EC,$02 Draw tile #N($15), then move left by #N$05 and down by #N($01),
. taking the paper from the background.
  $B1EE,$02 Draw tile #N($0F), then move right by #N($05), taking the paper from
. the background.
  $B1F0,$02 Draw tile #N($15), then move left by #N$05 and down by #N($01),
. taking the paper from the background.
  $B1F2,$02 Draw tile #N($11), then move right by #N($01), taking the paper from
. the background.
  $B1F4,$02 Draw tile #N($12), then move right by #N($01), taking the paper from
. the background.
  $B1F6,$02 Draw tile #N($12), then move right by #N($01), taking the paper from
. the background.
  $B1F8,$02 Draw tile #N($12), then move right by #N($01), taking the paper from
. the background.
  $B1FA,$02 Draw tile #N($12), then move right by #N($01), taking the paper from
. the background.
  $B1FC,$02 Draw tile #N($16), then move right by #N($01), taking the paper from
. the background.
  $B1FE,$01 Load the stored coordinates and return.
N $B1FF #UDGTABLE
. { #LAYOUT$FF,$B1,$05,$10,$0C,$04,$03(layout-b1ff) }
. UDGTABLE#
  $B1FF,$02 Set the graphic set to #R$EE4D(#N$05).
  $B201,$02 Set the current attribute to #COLOUR$06.
  $B203,$02 Draw tile #N($0C), then move right by #N($01), taking the paper from
. the background.
  $B205,$02 Draw tile #N($0D), then move right by #N($01), taking the paper from
. the background.
  $B207,$02 Draw tile #N($0D), then move right by #N($01), taking the paper from
. the background.
  $B209,$02 Draw tile #N($14), then move left by #N$03 and down by #N($01),
. taking the paper from the background.
  $B20B,$02 Draw tile #N($0F), then move right by #N($03), taking the paper from
. the background.
  $B20D,$02 Draw tile #N($15), then move left by #N$03 and down by #N($01),
. taking the paper from the background.
  $B20F,$02 Draw tile #N($11), then move right by #N($01), taking the paper from
. the background.
  $B211,$02 Draw tile #N($12), then move right by #N($01), taking the paper from
. the background.
  $B213,$02 Draw tile #N($12), then move right by #N($01), taking the paper from
. the background.
  $B215,$02 Draw tile #N($16), then move right by #N($01), taking the paper from
. the background.
  $B217,$01 Load the stored coordinates and return.
N $B218 #UDGTABLE
. { #LAYOUT$18,$B2,$05,$10,$0C,$01,$01(layout-b218) }
. UDGTABLE#
  $B218,$02 Set the graphic set to #R$E855(#N$03).
  $B21A,$03 Draw tile #N$76 in green ink on black paper (#N$04), then move right
. by #N($01), taking the paper from the background.
  $B21D,$01 Load the stored coordinates and return.
N $B21E #UDGTABLE
. { #LAYOUT$1E,$B2,$03,$10,$0C,$06,$0B(layout-b21e) }
. UDGTABLE#
  $B21E,$02 Set the graphic set to #R$EE4D(#N$05).
  $B220,$02 Set the current attribute to #COLOUR$41.
  $B222,$02 Start a loop of count #N$05.
  $B224,$02 Draw tile #N($75), then move right by #N($05), keeping black paper.
  $B226,$02 Draw tile #N($75), then move left by #N$05 and down by #N($01),
. keeping black paper.
  $B228,$02 Draw tile #N($76), then move right by #N($01), keeping black paper.
  $B22A,$02 Draw tile #N($77), then move right by #N($01), taking the paper from
. the background.
  $B22C,$02 Draw tile #N($77), then move right by #N($01), taking the paper from
. the background.
  $B22E,$02 Draw tile #N($77), then move right by #N($01), taking the paper from
. the background.
  $B230,$02 Draw tile #N($77), then move right by #N($01), taking the paper from
. the background.
  $B232,$02 Draw tile #N($76), then move left by #N$05 and down by #N($01),
. keeping black paper.
  $B234,$01 End the current loop.
  $B235,$02 Set the current attribute to #COLOUR$01.
  $B237,$02 Start a loop of count #N$06.
  $B239,$02 Draw tile #N($78), then move right by #N($01), taking the paper from
. the background.
  $B23B,$01 End the current loop.
  $B23C,$01 Load the stored coordinates and return.
N $B23D #UDGTABLE
. { #LAYOUT$3D,$B2,$07,$0F,$0A,$0C,$07(layout-b23d) }
. UDGTABLE#
  $B23D,$02 Set the graphic set to #R$EE4D(#N$05).
  $B23F,$03 Move the cursor up by #N$02.
  $B242,$03 Draw tile #N$59 in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $B245,$03 Draw tile #N$59 in yellow ink on black paper, mirrored (#N$86), then
. move left by #N$01 and down by #N($01), taking the paper from the background.
  $B248,$03 Draw tile #N$5A in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $B24B,$03 Draw tile #N$5B in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $B24E,$03 Draw tile #N$5D in yellow ink on black paper (#N$06), then move left
. by #N$02 and down by #N($01), taking the paper from the background.
  $B251,$03 Draw tile #N$65 in bright white ink on black paper (#N$47), then
. move right by #N($01), keeping black paper.
  $B254,$02 Start a loop of count #N$09.
  $B256,$03 Draw tile #N$64 in bright white ink on black paper (#N$47), then
. move right by #N($01), keeping black paper.
  $B259,$01 End the current loop.
  $B25A,$03 Draw tile #N$65 in bright white ink on black paper, mirrored
. (#N$C7), then move left by #N$0A and down by #N($01), keeping black paper.
  $B25D,$03 Draw tile #N$62 in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $B260,$02 Start a loop of count #N$08.
  $B262,$03 Draw tile #N$00 in white ink on white paper (#N$3F), then move right
. by #N$01.
  $B265,$01 End the current loop.
  $B266,$03 Draw tile #N$6A in white ink on black paper (#N$07), then move left
. by #N$0A and down by #N($01), taking the paper from the background.
  $B269,$03 Draw tile #N$60 in yellow ink on black paper, mirrored (#N$86), then
. move right by #N($01), taking the paper from the background.
  $B26C,$03 Draw tile #N$61 in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $B26F,$02 Start a loop of count #N$08.
  $B271,$03 Draw tile #N$00 in white ink on white paper (#N$3F), then move right
. by #N$01.
  $B274,$01 End the current loop.
  $B275,$03 Draw tile #N$6B in white ink on black paper (#N$07), then move left
. by #N$0A and down by #N($01), taking the paper from the background.
  $B278,$03 Draw tile #N$62 in yellow ink on black paper (#N$06), then move
. right by #N($02), taking the paper from the background.
  $B27B,$03 Draw tile #N$68 in bright white ink on black paper (#N$47), then
. move right by #N($01), taking the paper from the background.
  $B27E,$03 Draw tile #N$66 in bright yellow ink on white paper (#N$7E), then
. move right by #N$01.
  $B281,$02 Start a loop of count #N$04.
  $B283,$03 Draw tile #N$00 in white ink on white paper (#N$3F), then move right
. by #N$01.
  $B286,$01 End the current loop.
  $B287,$03 Draw tile #N$66 in bright yellow ink on white paper, mirrored
. (#N$FE), then move right by #N$01.
  $B28A,$03 Draw tile #N$6C in bright white ink on black paper (#N$47), then
. move left by #N$09 and down by #N($01), taking the paper from the background.
  $B28D,$03 Draw tile #N$63 in yellow ink on black paper (#N$06), then move
. right by #N($03), taking the paper from the background.
  $B290,$03 Draw tile #N$67 in bright yellow ink on black paper (#N$46), then
. move right by #N($05), taking the paper from the background.
  $B293,$03 Draw tile #N$67 in bright yellow ink on black paper, mirrored
. (#N$C6), then move right by #N($01), taking the paper from the background.
  $B296,$01 Load the stored coordinates and return.
N $B297 #UDGTABLE
. { #LAYOUT$97,$B2,$05,$10,$0C,$07,$08(layout-b297) }
. UDGTABLE#
  $B297,$02 Set the graphic set to #R$EE4D(#N$05).
  $B299,$03 Draw tile #N$60 in white ink on black paper, mirrored (#N$87), then
. move right by #N($01), taking the paper from the background.
  $B29C,$03 Draw tile #N$5C in white ink on black paper (#N$07), then move right
. by #N($01), taking the paper from the background.
  $B29F,$03 Draw tile #N$00 in yellow ink on yellow paper (#N$36), then move
. right by #N$01.
  $B2A2,$03 Draw tile #N$55 in yellow ink on red paper (#N$16), then move right
. by #N$01.
  $B2A5,$03 Draw tile #N$00 in yellow ink on yellow paper (#N$36), then move
. right by #N$01.
  $B2A8,$03 Draw tile #N$5C in white ink on black paper (#N$07), then move right
. by #N($01), taking the paper from the background.
  $B2AB,$03 Draw tile #N$60 in white ink on black paper (#N$07), then move left
. by #N$06 and down by #N($01), taking the paper from the background.
  $B2AE,$02 Start a loop of count #N$03.
  $B2B0,$03 Draw tile #N$62 in white ink on black paper (#N$07), then move right
. by #N($02), taking the paper from the background.
  $B2B3,$03 Draw tile #N$00 in yellow ink on yellow paper (#N$36), then move
. right by #N$01.
  $B2B6,$03 Draw tile #N$55 in yellow ink on red paper (#N$16), then move right
. by #N$01.
  $B2B9,$03 Draw tile #N$00 in yellow ink on yellow paper (#N$36), then move
. right by #N$02.
  $B2BC,$03 Draw tile #N$62 in white ink on black paper (#N$07), then move left
. by #N$06 and down by #N($01), taking the paper from the background.
  $B2BF,$01 End the current loop.
  $B2C0,$03 Draw tile #N$5E in white ink on black paper (#N$07), then move right
. by #N($01), taking the paper from the background.
  $B2C3,$03 Draw tile #N$5C in white ink on black paper (#N$07), then move right
. by #N($01), taking the paper from the background.
  $B2C6,$03 Draw tile #N$00 in yellow ink on yellow paper (#N$36), then move
. right by #N$01.
  $B2C9,$03 Draw tile #N$55 in yellow ink on red paper (#N$16), then move right
. by #N$01.
  $B2CC,$03 Draw tile #N$00 in yellow ink on yellow paper (#N$36), then move
. right by #N$01.
  $B2CF,$03 Draw tile #N$5C in white ink on black paper (#N$07), then move right
. by #N($01), taking the paper from the background.
  $B2D2,$03 Draw tile #N$5E in white ink on black paper, mirrored (#N$87), then
. move left by #N$06 and down by #N($01), taking the paper from the background.
  $B2D5,$03 Draw tile #N$62 in white ink on black paper (#N$07), then move right
. by #N($02), taking the paper from the background.
  $B2D8,$03 Draw tile #N$54 in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $B2DB,$03 Draw tile #N$54 in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $B2DE,$03 Draw tile #N$54 in yellow ink on black paper (#N$06), then move
. right by #N($02), taking the paper from the background.
  $B2E1,$03 Draw tile #N$62 in white ink on black paper (#N$07), then move left
. by #N$06 and down by #N($01), taking the paper from the background.
  $B2E4,$03 Draw tile #N$62 in white ink on black paper (#N$07), then move right
. by #N($06), taking the paper from the background.
  $B2E7,$03 Draw tile #N$62 in white ink on black paper (#N$07), then move left
. by #N$06 and down by #N($01), taking the paper from the background.
  $B2EA,$03 Draw tile #N$63 in white ink on black paper (#N$07), then move right
. by #N($06), taking the paper from the background.
  $B2ED,$03 Draw tile #N$63 in white ink on black paper (#N$07), then move right
. by #N($01), taking the paper from the background.
  $B2F0,$01 Load the stored coordinates and return.
N $B2F1 #UDGTABLE
. { #LAYOUT$F1,$B2,$05,$10,$0C,$06,$07(layout-b2f1) }
. UDGTABLE#
  $B2F1,$02 Set the graphic set to #R$EE4D(#N$05).
  $B2F3,$02 Start a loop of count #N$04.
  $B2F5,$03 Draw tile #N$00 in white ink on white paper (#N$3F), then move right
. by #N$01.
  $B2F8,$03 Draw tile #N$00 in white ink on white paper (#N$3F), then move right
. by #N$01.
  $B2FB,$03 Draw tile #N$00 in white ink on white paper (#N$3F), then move left
. by #N$02 and down by #N$01.
  $B2FE,$01 End the current loop.
  $B2FF,$03 Draw tile #N$68 in bright white ink on black paper (#N$47), then
. move right by #N($01), taking the paper from the background.
  $B302,$03 Draw tile #N$64 in bright white ink on black paper (#N$47), then
. move right by #N($01), taking the paper from the background.
  $B305,$03 Draw tile #N$68 in bright white ink on black paper, mirrored
. (#N$C7), then move left by #N$01 and down by #N($01), taking the paper from
. the background.
  $B308,$03 Draw tile #N$5F in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $B30B,$02 Start a loop of count #N$03.
  $B30D,$03 Draw tile #N$5C in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $B310,$01 End the current loop.
  $B311,$03 Draw tile #N$60 in yellow ink on black paper (#N$06), then move down
. by #N($01), taking the paper from the background.
  $B314,$03 Draw tile #N$62 in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $B317,$03 Move the cursor left by #N$05 and up by #N$04.
  $B31A,$03 Draw tile #N$69 in red ink on black paper (#N$02), then move right
. by #N($01), keeping black paper.
  $B31D,$01 Load the stored coordinates and return.
N $B31E #UDGTABLE
. { #LAYOUT$1E,$B3,$01,$10,$0B,$01,$02(layout-b31e) }
. UDGTABLE#
  $B31E,$02 Set the current attribute to #COLOUR$01.
  $B320,$03 Jump to the layout at #R$B325.
N $B323 #UDGTABLE
. { #LAYOUT$23,$B3,$01,$10,$0B,$01,$02(layout-b323) }
. UDGTABLE#
  $B323,$02 Set the current attribute to #COLOUR$02.
N $B325 #UDGTABLE
. { #LAYOUT$25,$B3,$01,$10,$0B,$01,$02,$01(layout-b325) }
. UDGTABLE#
  $B325,$02 Set the graphic set to #R$F44D(#N$06).
  $B327,$03 Move the cursor up by #N$01.
  $B32A,$02 Draw tile #N($4F), then move down by #N($01), taking the paper from
. the background.
  $B32C,$02 Draw tile #N($50), then move right by #N($01), taking the paper from
. the background.
  $B32E,$01 Load the stored coordinates and return.
N $B32F #UDGTABLE
. { #LAYOUT$2F,$B3,$01,$10,$0B,$01,$02(layout-b32f) }
. UDGTABLE#
  $B32F,$02 Set the graphic set to #R$F44D(#N$06).
  $B331,$03 Move the cursor up by #N$01.
  $B334,$04 Set the next graphic index from a random list.
  $B338,$03 Draw a random tile from the list at #R$B334 in white ink on black
. paper (#N$07), then move down by #N($01), taking the paper from the
. background.
  $B33B,$06 On every pass, set the next attribute from a random list.
  $B341,$03 Draw tile #N$50 in a random attribute from the list at #R$B33B, then
. move right by #N($01), taking the paper from the background.
  $B344,$01 Load the stored coordinates and return.
N $B345 #UDGTABLE
. { #LAYOUT$45,$B3,$01,$0F,$0B,$03,$03(layout-b345) }
. UDGTABLE#
  $B345,$02 Set the graphic set to #R$F44D(#N$06).
  $B347,$03 Move the cursor left by #N$01 and up by #N$01.
  $B34A,$03 Draw tile #N$49 in white ink on black paper (#N$07), then move right
. by #N($01), taking the paper from the background.
  $B34D,$03 Draw tile #N$4A in white ink on black paper (#N$07), then move right
. by #N($01), taking the paper from the background.
  $B350,$03 Draw tile #N$49 in white ink on black paper, mirrored (#N$87), then
. move left by #N$02 and down by #N($01), taking the paper from the background.
  $B353,$03 Draw tile #N$4B in white ink on black paper (#N$07), then move right
. by #N($01), taking the paper from the background.
  $B356,$03 Draw tile #N$48 in white ink on black paper (#N$07), then move right
. by #N($01), taking the paper from the background.
  $B359,$03 Draw tile #N$4B in white ink on black paper, mirrored (#N$87), then
. move left by #N$02 and down by #N($01), taking the paper from the background.
  $B35C,$03 Draw tile #N$4D in white ink on black paper (#N$07), then move right
. by #N($01), taking the paper from the background.
  $B35F,$03 Draw tile #N$4E in white ink on black paper (#N$07), then move right
. by #N($01), taking the paper from the background.
  $B362,$03 Draw tile #N$4D in white ink on black paper, mirrored (#N$87), then
. move right by #N($01), taking the paper from the background.
  $B365,$01 Load the stored coordinates and return.

b $B366 Graphic Layout: Red Paint
@ $B366 label=GraphicLayout_RedPaint
D $B366 The spray of red paint above the tin at #R$B391.
N $B366 #UDGTABLE
. { #LAYOUT$66,$B3,$01,$10,$08,$03,$06(layout-b366) }
. UDGTABLE#
  $B366,$03 Process the nested layout at #R$B391, then return to the base
. coordinates.
  $B369,$03 Move the cursor up by #N$04.
  $B36C,$03 Draw tile #N$41 in red ink on black paper (#N$02), then move right
. by #N($01), taking the paper from the background.
  $B36F,$03 Draw tile #N$45 in red ink on black paper (#N$02), then move right
. by #N($01), taking the paper from the background.
  $B372,$03 Draw tile #N$41 in bright red ink on black paper (#N$42), then move
. left by #N$02 and down by #N($01), taking the paper from the background.
  $B375,$03 Draw tile #N$42 in red ink on black paper (#N$02), then move right
. by #N($01), taking the paper from the background.
  $B378,$03 Draw tile #N$46 in red ink on black paper (#N$02), then move right
. by #N($01), taking the paper from the background.
  $B37B,$03 Draw tile #N$42 in bright red ink on black paper (#N$42), then move
. left by #N$02 and down by #N($01), taking the paper from the background.
  $B37E,$03 Draw tile #N$43 in red ink on black paper (#N$02), then move right
. by #N($01), taking the paper from the background.
  $B381,$03 Draw tile #N$47 in red ink on black paper (#N$02), then move right
. by #N($01), taking the paper from the background.
  $B384,$03 Draw tile #N$43 in bright red ink on black paper (#N$42), then move
. left by #N$02 and down by #N($01), taking the paper from the background.
  $B387,$03 Draw tile #N$3F in red ink on black paper (#N$02), then move right
. by #N($01), taking the paper from the background.
  $B38A,$03 Draw tile #N$48 in red ink on black paper (#N$02), then move right
. by #N($01), taking the paper from the background.
  $B38D,$03 Draw tile #N$3F in bright red ink on black paper (#N$42), then move
. right by #N($01), taking the paper from the background.
  $B390,$01 Load the stored coordinates and return.

b $B391 Graphic Layout: Boats And Helicopter
@ $B391 label=GraphicLayout_BoatsAndHelicopter
D $B391 The tin of red paint, the toy boats (#R$B3A6 to #R$B3D5), the helicopter
. (#R$B3FA to #R$B454), the hanging skeleton (#R$B45D) and a strip of grass
. (#R$B4AE).
N $B391 #UDGTABLE
. { #LAYOUT$91,$B3,$05,$10,$0C,$03,$02(layout-b391) }
. UDGTABLE#
  $B391,$02 Set the graphic set to #R$F44D(#N$06).
  $B393,$03 Draw tile #N$53 in bright white ink on black paper (#N$47), then
. move right by #N($01), keeping black paper.
  $B396,$03 Draw tile #N$54 in bright white ink on black paper (#N$47), then
. move right by #N($01), keeping black paper.
  $B399,$03 Draw tile #N$55 in bright white ink on black paper (#N$47), then
. move left by #N$02 and down by #N($01), keeping black paper.
  $B39C,$03 Draw tile #N$3E in bright white ink on black paper (#N$47), then
. move right by #N($01), keeping black paper.
  $B39F,$03 Draw tile #N$3F in bright white ink on black paper (#N$47), then
. move right by #N($01), keeping black paper.
  $B3A2,$03 Draw tile #N$40 in bright white ink on black paper (#N$47), then
. move right by #N($01), keeping black paper.
  $B3A5,$01 Load the stored coordinates and return.
N $B3A6 #UDGTABLE
. { #LAYOUT$A6,$B3,$05,$10,$0B,$04,$02(layout-b3a6) }
. UDGTABLE#
  $B3A6,$02 Set the graphic set to #R$F44D(#N$06).
  $B3A8,$03 Move the cursor right by #N$01 and up by #N$01.
  $B3AB,$03 Draw tile #N$01 in magenta ink on black paper (#N$03), then move
. left by #N$01 and down by #N($01), taking the paper from the background.
  $B3AE,$02 Set the current attribute to #COLOUR$43.
  $B3B0,$02 Draw tile #N($02), then move right by #N($01), taking the paper from
. the background.
  $B3B2,$02 Draw tile #N($03), then move right by #N($01), taking the paper from
. the background.
  $B3B4,$02 Draw tile #N($04), then move right by #N($01), taking the paper from
. the background.
  $B3B6,$02 Draw tile #N($05), then move right by #N($01), taking the paper from
. the background.
  $B3B8,$01 Load the stored coordinates and return.
N $B3B9 #UDGTABLE
. { #LAYOUT$B9,$B3,$06,$10,$0B,$04,$02(layout-b3b9) }
. UDGTABLE#
  $B3B9,$02 Set the graphic set to #R$F44D(#N$06).
  $B3BB,$03 Move the cursor right by #N$01 and up by #N$01.
  $B3BE,$03 Draw tile #N$01 in cyan ink on black paper (#N$05), then move left
. by #N$01 and down by #N($01), taking the paper from the background.
  $B3C1,$02 Set the current attribute to #COLOUR$45.
  $B3C3,$02 Draw tile #N($02), then move right by #N($01), taking the paper from
. the background.
  $B3C5,$02 Draw tile #N($03), then move right by #N($01), taking the paper from
. the background.
  $B3C7,$02 Draw tile #N($04), then move right by #N($01), taking the paper from
. the background.
  $B3C9,$02 Draw tile #N($05), then move right by #N($01), taking the paper from
. the background.
  $B3CB,$01 Load the stored coordinates and return.
N $B3CC #UDGTABLE
. { #LAYOUT$CC,$B3,$0B,$10,$0C,$02,$01(layout-b3cc) }
. UDGTABLE#
  $B3CC,$02 Set the graphic set to #R$F44D(#N$06).
  $B3CE,$03 Draw tile #N$06 in cyan ink on black paper (#N$05), then move right
. by #N($01), taking the paper from the background.
  $B3D1,$03 Draw tile #N$07 in cyan ink on black paper (#N$05), then move right
. by #N($01), taking the paper from the background.
  $B3D4,$01 Load the stored coordinates and return.
N $B3D5 #UDGTABLE
. { #LAYOUT$D5,$B3,$06,$10,$0B,$04,$02(layout-b3d5) }
. UDGTABLE#
  $B3D5,$02 Set the graphic set to #R$F44D(#N$06).
  $B3D7,$03 Move the cursor right by #N$01 and up by #N$01.
  $B3DA,$03 Draw tile #N$08 in cyan ink on black paper (#N$05), then move right
. by #N($01), taking the paper from the background.
  $B3DD,$03 Draw tile #N$09 in cyan ink on black paper (#N$05), then move left
. by #N$02 and down by #N($01), taking the paper from the background.
  $B3E0,$02 Set the current attribute to #COLOUR$45.
  $B3E2,$02 Draw tile #N($0A), then move right by #N($01), taking the paper from
. the background.
  $B3E4,$02 Draw tile #N($0B), then move right by #N($01), taking the paper from
. the background.
  $B3E6,$02 Draw tile #N($0C), then move right by #N($01), taking the paper from
. the background.
  $B3E8,$02 Draw tile #N($0D), then move right by #N($01), taking the paper from
. the background.
  $B3EA,$01 Load the stored coordinates and return.
N $B3EB #UDGTABLE
. { #LAYOUT$EB,$B3,$07,$10,$0B,$01,$03(layout-b3eb) }
. UDGTABLE#
  $B3EB,$02 Set the graphic set to #R$F44D(#N$06).
  $B3ED,$03 Move the cursor up by #N$01.
  $B3F0,$03 Draw tile #N$2C in blue ink on black paper (#N$01), then move down
. by #N($01), taking the paper from the background.
  $B3F3,$03 Draw tile #N$2A in blue ink on cyan paper (#N$29), then move down by
. #N$01.
  $B3F6,$03 Draw tile #N$2B in blue ink on cyan paper (#N$29), then move right
. by #N$01.
  $B3F9,$01 Load the stored coordinates and return.
N $B3FA #UDGTABLE
. { #LAYOUT$FA,$B3,$07,$0F,$0C,$03,$01(layout-b3fa) }
. UDGTABLE#
  $B3FA,$07 Increment the index and jump to one of #R$B401, #R$B410.
N $B401 #UDGTABLE
. { #LAYOUT$01,$B4,$07,$0F,$0C,$03,$01(layout-b401) }
. UDGTABLE#
  $B401,$02 Set the graphic set to #R$F44D(#N$06).
  $B403,$03 Move the cursor left by #N$01.
  $B406,$03 Draw tile #N$0E in white ink on black paper (#N$07), then move right
. by #N($01), taking the paper from the background.
  $B409,$03 Draw tile #N$0F in white ink on black paper (#N$07), then move right
. by #N($01), taking the paper from the background.
  $B40C,$03 Draw tile #N$10 in white ink on black paper (#N$07), then move right
. by #N($01), taking the paper from the background.
  $B40F,$01 Load the stored coordinates and return.
N $B410 #UDGTABLE
. { #LAYOUT$10,$B4,$07,$0F,$0C,$03,$01(layout-b410) }
. UDGTABLE#
  $B410,$02 Set the graphic set to #R$F44D(#N$06).
  $B412,$03 Move the cursor left by #N$01.
  $B415,$03 Draw tile #N$11 in white ink on black paper (#N$07), then move right
. by #N($01), taking the paper from the background.
  $B418,$03 Draw tile #N$12 in white ink on black paper (#N$07), then move right
. by #N($01), taking the paper from the background.
  $B41B,$03 Draw tile #N$13 in white ink on black paper (#N$07), then move right
. by #N($01), taking the paper from the background.
  $B41E,$01 Load the stored coordinates and return.
N $B41F #UDGTABLE
. { #LAYOUT$1F,$B4,$06,$0F,$0C,$03,$01(layout-b41f) }
. UDGTABLE#
  $B41F,$07 Increment the index and jump to one of #R$B426, #R$B435.
N $B426 #UDGTABLE
. { #LAYOUT$26,$B4,$06,$0F,$0C,$03,$01(layout-b426) }
. UDGTABLE#
  $B426,$02 Set the graphic set to #R$F44D(#N$06).
  $B428,$03 Move the cursor left by #N$01.
  $B42B,$03 Draw tile #N$10 in white ink on black paper, mirrored (#N$87), then
. move right by #N($01), taking the paper from the background.
  $B42E,$03 Draw tile #N$0F in white ink on black paper, mirrored (#N$87), then
. move right by #N($01), taking the paper from the background.
  $B431,$03 Draw tile #N$0E in white ink on black paper, mirrored (#N$87), then
. move right by #N($01), taking the paper from the background.
  $B434,$01 Load the stored coordinates and return.
N $B435 #UDGTABLE
. { #LAYOUT$35,$B4,$06,$0F,$0C,$03,$01(layout-b435) }
. UDGTABLE#
  $B435,$02 Set the graphic set to #R$F44D(#N$06).
  $B437,$03 Move the cursor left by #N$01.
  $B43A,$03 Draw tile #N$13 in white ink on black paper, mirrored (#N$87), then
. move right by #N($01), taking the paper from the background.
  $B43D,$03 Draw tile #N$12 in white ink on black paper, mirrored (#N$87), then
. move right by #N($01), taking the paper from the background.
  $B440,$03 Draw tile #N$11 in white ink on black paper, mirrored (#N$87), then
. move right by #N($01), taking the paper from the background.
  $B443,$01 Load the stored coordinates and return.
N $B444 #UDGTABLE
. { #LAYOUT$44,$B4,$06,$10,$0C,$02,$01(layout-b444) }
. UDGTABLE#
  $B444,$07 Increment the index and jump to one of #R$B44B, #R$B454.
N $B44B #UDGTABLE
. { #LAYOUT$4B,$B4,$06,$10,$0C,$02,$01(layout-b44b) }
. UDGTABLE#
  $B44B,$02 Set the graphic set to #R$F44D(#N$06).
  $B44D,$03 Draw tile #N$2D in white ink on black paper (#N$07), then move right
. by #N($01), taking the paper from the background.
  $B450,$03 Draw tile #N$2D in white ink on black paper, mirrored (#N$87), then
. move right by #N($01), taking the paper from the background.
  $B453,$01 Load the stored coordinates and return.
N $B454 #UDGTABLE
. { #LAYOUT$54,$B4,$06,$10,$0C,$02,$01(layout-b454) }
. UDGTABLE#
  $B454,$02 Set the graphic set to #R$F44D(#N$06).
  $B456,$03 Draw tile #N$2E in white ink on black paper (#N$07), then move right
. by #N($01), taking the paper from the background.
  $B459,$03 Draw tile #N$2E in white ink on black paper, mirrored (#N$87), then
. move right by #N($01), taking the paper from the background.
  $B45C,$01 Load the stored coordinates and return.
N $B45D #UDGTABLE
. { #LAYOUT$5D,$B4,$03,$0E,$06,$05,$0D,$00,$06,$0E(layout-b45d) }
. UDGTABLE#
  $B45D,$02 Set the graphic set to #R$F44D(#N$06).
  $B45F,$03 Draw tile #N$15 in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $B462,$03 Draw tile #N$16 in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $B465,$03 Draw tile #N$16 in yellow ink on black paper, mirrored (#N$86), then
. move right by #N($01), taking the paper from the background.
  $B468,$03 Draw tile #N$17 in black ink on white paper (#N$38), then move right
. by #N$01.
  $B46B,$03 Draw tile #N$29 in black ink on white paper (#N$38), then move left
. by #N$03 and down by #N$01.
  $B46E,$03 Draw tile #N$18 in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $B471,$03 Draw tile #N$18 in yellow ink on black paper, mirrored (#N$86), then
. move left by #N$01 and down by #N($01), taking the paper from the background.
  $B474,$03 Draw tile #N$19 in white ink on black paper (#N$07), then move right
. by #N($01), taking the paper from the background.
  $B477,$03 Draw tile #N$19 in white ink on black paper, mirrored (#N$87), then
. move left by #N$01 and down by #N($01), taking the paper from the background.
  $B47A,$03 Draw tile #N$1A in white ink on black paper (#N$07), then move right
. by #N($01), taking the paper from the background.
  $B47D,$03 Draw tile #N$1A in white ink on black paper, mirrored (#N$87), then
. move left by #N$01 and down by #N($01), taking the paper from the background.
  $B480,$03 Draw tile #N$1B in white ink on black paper (#N$07), then move right
. by #N($01), taking the paper from the background.
  $B483,$03 Draw tile #N$1C in white ink on black paper (#N$07), then move left
. by #N$02 and down by #N($01), taking the paper from the background.
  $B486,$03 Draw tile #N$1D in white ink on black paper (#N$07), then move right
. by #N($01), taking the paper from the background.
  $B489,$03 Draw tile #N$1E in white ink on black paper (#N$07), then move right
. by #N($01), taking the paper from the background.
  $B48C,$03 Draw tile #N$1F in white ink on black paper (#N$07), then move right
. by #N($01), taking the paper from the background.
  $B48F,$03 Draw tile #N$28 in white ink on black paper (#N$07), then move left
. by #N$03 and down by #N($01), taking the paper from the background.
  $B492,$03 Draw tile #N$20 in white ink on black paper (#N$07), then move right
. by #N($01), taking the paper from the background.
  $B495,$02 Set the current attribute to #COLOUR$07.
  $B497,$03 Process the nested layout at #R$B49F, then return to the base
. coordinates.
  $B49A,$02 Set the current attribute to white ink on black paper, mirrored
. (#N$87).
  $B49C,$03 Move the cursor right by #N$02 and down by #N$06.
N $B49F #UDGTABLE
. { #LAYOUT$9F,$B4,$06,$10,$0C,$01,$07,$87(layout-b49f) }
. UDGTABLE#
  $B49F,$02 Draw tile #N($21), then move down by #N($01), taking the paper from
. the background.
  $B4A1,$02 Draw tile #N($22), then move down by #N($01), taking the paper from
. the background.
  $B4A3,$02 Draw tile #N($23), then move down by #N($01), taking the paper from
. the background.
  $B4A5,$02 Draw tile #N($24), then move down by #N($01), taking the paper from
. the background.
  $B4A7,$02 Draw tile #N($25), then move down by #N($01), taking the paper from
. the background.
  $B4A9,$02 Draw tile #N($26), then move down by #N($01), taking the paper from
. the background.
  $B4AB,$02 Draw tile #N($27), then move right by #N($01), taking the paper from
. the background.
  $B4AD,$01 Load the stored coordinates and return.
N $B4AE #UDGTABLE
. { #LAYOUT$AE,$B4,$01,$04,$0C,$1C,$01,$00,$0C,$04(layout-b4ae) }
. UDGTABLE#
  $B4AE,$02 Set the graphic set to #N$01 (the ROM).
  $B4B0,$02 Set the current attribute to #COLOUR$04.
  $B4B2,$02 Skip a random number (fewer than #N$0A) of the two-byte entries that
. follow.
  $B4B4,$02 Draw tile #N($15), then move right by #N($01), keeping black paper.
  $B4B6,$02 Draw tile #N($22), then move right by #N($01), keeping black paper.
  $B4B8,$02 Draw tile #N($19), then move right by #N($01), keeping black paper.
  $B4BA,$02 Draw tile #N($24), then move right by #N($01), keeping black paper.
  $B4BC,$02 Draw tile #N($04), then move right by #N($01), keeping black paper.
  $B4BE,$02 Draw tile #N($12), then move right by #N($01), keeping black paper.
  $B4C0,$02 Draw tile #N($1C), then move right by #N($01), keeping black paper.
  $B4C2,$02 Draw tile #N($10), then move right by #N($01), keeping black paper.
  $B4C4,$02 Draw tile #N($02), then move right by #N($01), keeping black paper.
  $B4C6,$02 Draw tile #N($21), then move right by #N($01), keeping black paper.
  $B4C8,$02 Draw tile #N($2F), then move right by #N($01), keeping black paper.
  $B4CA,$02 Draw tile #N($22), then move right by #N($01), keeping black paper.
  $B4CC,$02 Draw tile #N($03), then move right by #N($01), keeping black paper.
  $B4CE,$02 Draw tile #N($08), then move right by #N($01), keeping black paper.
  $B4D0,$02 Draw tile #N($2F), then move right by #N($01), keeping black paper.
  $B4D2,$02 Draw tile #N($13), then move right by #N($01), keeping black paper.
  $B4D4,$02 Draw tile #N($0F), then move right by #N($01), keeping black paper.
  $B4D6,$02 Draw tile #N($29), then move right by #N($01), keeping black paper.
  $B4D8,$02 Draw tile #N($0B), then move right by #N($01), keeping black paper.
  $B4DA,$02 Draw tile #N($16), then move right by #N($01), keeping black paper.
  $B4DC,$02 Draw tile #N($39), then move right by #N($01), keeping black paper.
  $B4DE,$02 Draw tile #N($1D), then move right by #N($01), keeping black paper.
  $B4E0,$02 Draw tile #N($2C), then move right by #N($01), keeping black paper.
  $B4E2,$02 Draw tile #N($07), then move right by #N($01), keeping black paper.
  $B4E4,$02 Draw tile #N($14), then move right by #N($01), keeping black paper.
  $B4E6,$02 Draw tile #N($25), then move right by #N($01), keeping black paper.
  $B4E8,$02 Draw tile #N($0E), then move right by #N($01), keeping black paper.
  $B4EA,$02 Draw tile #N($17), then move right by #N($01), keeping black paper.
  $B4EC,$02 Draw tile #N($23), then move right by #N($01), keeping black paper.
  $B4EE,$02 Draw tile #N($25), then move right by #N($01), keeping black paper.
  $B4F0,$02 Draw tile #N($05), then move right by #N($01), keeping black paper.
  $B4F2,$02 Draw tile #N($1D), then move right by #N($01), keeping black paper.
  $B4F4,$02 Draw tile #N($2C), then move right by #N($01), keeping black paper.
  $B4F6,$01 Load the stored coordinates and return.

b $B4F7 Script Data: Helicopter
@ $B4F7 label=ScriptData_Helicopter
D $B4F7 The toy helicopter, which the player flies to catch a boat. See #R$9C2C
. for the instructions.
N $B4F7 Fly up and to the right.
W $B4F7,$02 Set the direction to right.
W $B4F9,$02 Show the layout at #R$B444.
W $B4FB,$02 Show the layout at #R$B444.
W $B4FD,$02 Try to catch a boat.
W $B4FF,$02 Show the layout at #R$B3FA.
N $B501 Keep flying up and to the right.
W $B501,$02 Show the layout at #R$B3FA.
W $B503,$02 Fly up and to the right.
W $B505,$04,$04 Jump to #R$B501.
N $B509 Fly down and to the right.
W $B509,$02 Set the direction to right.
W $B50B,$02 Show the layout at #R$B444.
W $B50D,$02 Show the layout at #R$B444.
W $B50F,$02 Try to catch a boat.
W $B511,$02 Show the layout at #R$B3FA.
N $B513 Keep flying down and to the right.
W $B513,$02 Show the layout at #R$B3FA.
W $B515,$02 Fly down and to the right.
W $B517,$04,$04 Jump to #R$B513.
N $B51B Fly up and to the left.
W $B51B,$02 Set the direction to left.
W $B51D,$02 Show the layout at #R$B444.
W $B51F,$02 Show the layout at #R$B444.
W $B521,$02 Try to catch a boat.
W $B523,$02 Show the layout at #R$B41F.
N $B525 Keep flying up and to the left.
W $B525,$02 Show the layout at #R$B41F.
W $B527,$02 Fly up and to the left.
W $B529,$04,$04 Jump to #R$B525.
N $B52D Fly down and to the left.
W $B52D,$02 Set the direction to left.
W $B52F,$02 Show the layout at #R$B444.
W $B531,$02 Show the layout at #R$B444.
W $B533,$02 Try to catch a boat.
W $B535,$02 Show the layout at #R$B41F.
N $B537 Keep flying down and to the left.
W $B537,$02 Show the layout at #R$B41F.
W $B539,$02 Fly down and to the left.
W $B53B,$04,$04 Jump to #R$B537.
N $B53F Come down with the boat that has been caught.
W $B53F,$02 Set the busy flag.
W $B541,$02 Show the layout at #R$B444.
W $B543,$02 Show the layout at #R$B444.
W $B545,$02 Drop straight down.
W $B547,$04,$04 Jump to #R$B53F.
N $B54B Spin out of control after hitting something.
W $B54B,$02 Set the busy flag.
W $B54D,$02 Show the layout at #R$B3FA.
W $B54F,$02 Show the layout at #R$B444.
W $B551,$02 Drop straight down.
W $B553,$02 Show the layout at #R$B41F.
W $B555,$02 Show the layout at #R$B444.
W $B557,$02 Drop straight down.
W $B559,$04,$04 Jump to #R$B54B.
N $B55D Hover.
W $B55D,$02 Clear the busy flag.
W $B55F,$02 Set the direction to none.
W $B561,$02 Show the layout at #R$B444.
W $B563,$04,$04 Jump to #R$B55D.
N $B567 Rest on the ground.
W $B567,$02 Set the direction to none.
W $B569,$02 Show the layout at #R$B44B.
W $B56B,$04,$04 Jump to #R$B567.

g $B56F Script Position: Helicopter
@ $B56F label=ScriptPosition_Helicopter
D $B56F The next word of the helicopter's script to process.
W $B56F,$02

c $B571 Run Script: Helicopter
@ $B571 label=Run_Script_Helicopter
D $B571 Processes the script up to the next layout, using the position at
. #R$B56F. Unless the entity is busy, this may first switch to a different
. script.
  $B571,$04 Point #REGix at #R$B000.
  $B575,$06 Continue from the position at #R$B56F.
  $B57B,$03 Call #R$B585.
  $B57E,$06 Save the new position at #R$B56F.
  $B584,$01 Return.

c $B585 Control Helicopter
@ $B585 label=Control_Helicopter
D $B585 Lets the player fly the helicopter, while Flunky stands still holding
. the remote control. Left and right steer it, and it climbs until "fire" makes
. it come down.
R $B585 IX Address of the helicopter's state data
  $B585,$08 Jump to #R$9CCE if the helicopter is busy.
  $B58D,$04 Jump to #R$B5CA if it is already switched on.
N $B591 Check whether it can be switched on.
  $B591,$06 Return if the timer for the boat isn't running.
  $B597,$05 Return if the guard is looking for Flunky.
  $B59C,$06 Return if Flunky isn't carrying the remote control (#N$08).
  $B5A2,$07 Fetch the direction that Flunky is moving in.
  $B5A9,$02,b$01 Keep only bits 0-3.
  $B5AB,$01 Return if he is moving.
  $B5AC,$07 Return if he isn't in the same room as the helicopter.
  $B5B3,$03 Return if this isn't room #N$02.
  $B5B6,$06 Return if "fire" isn't being pressed.
  $B5BC,$04 Show that the helicopter is switched on.
  $B5C0,$04 Make Flunky stand still.
  $B5C4,$06 Switch to the script at #R$B55D.
N $B5CA Wait on the ground for the first control.
@ $B5CA label=Control_Helicopter_Started
  $B5CA,$04 Jump to #R$B5E8 if it has taken off.
N $B5CE #HTML(#AUDIO0(helicopter.wav)(#INCLUDE(Helicopter)))
  $B5CE,$05 Request sound #N$0A using #R$D899.
  $B5D3,$03 Fetch the controls that are being pressed.
  $B5D6,$02,b$01 Keep only bits 0-1.
  $B5D8,$01 Return if neither left nor right is being pressed.
  $B5D9,$04 Show that it has taken off.
  $B5DD,$08 Jump to #R$B5E8 if it isn't at the back of the room.
  $B5E5,$03 Bring it one step closer.
N $B5E8 The helicopter is in the air, so steer it.
N $B5E8 #HTML(#AUDIO0(helicopter.wav)(#INCLUDE(Helicopter)))
@ $B5E8 label=Control_Helicopter_Fly
  $B5E8,$05 Request sound #N$0A using #R$D899.
  $B5ED,$07 Jump to #R$B60C if "right" is being pressed.
  $B5F4,$04 Jump to #R$B62C if "left" is being pressed.
  $B5F8,$05 Jump to #R$9CCE if "fire" isn't being pressed.
  $B5FD,$04 Show that it is coming down.
  $B601,$03 Fetch the byte that holds the direction.
  $B604,$02,b$01 Keep only bits 4-7.
  $B606,$03 Forget the direction, so that a new script is chosen.
  $B609,$03 Jump to #R$9CCE.
N $B60C The helicopter can fly right while it is climbing or coming down.
@ $B60C label=Control_Helicopter_Right
  $B60C,$06 Jump to #R$B61F if it is coming down.
  $B612,$07 Jump to #R$9CCE if it is already flying right.
  $B619,$06 Switch to the script at #R$B4F7.
N $B61F The helicopter is coming down.
@ $B61F label=Control_Helicopter_DownRight
  $B61F,$07 Jump to #R$9CCE if it is already flying right.
  $B626,$06 Switch to the script at #R$B509.
N $B62C The helicopter can fly left while it is climbing or coming down.
@ $B62C label=Control_Helicopter_Left
  $B62C,$06 Jump to #R$B63F if it is coming down.
  $B632,$07 Jump to #R$9CCE if it is already flying left.
  $B639,$06 Switch to the script at #R$B51B.
N $B63F The helicopter is coming down.
@ $B63F label=Control_Helicopter_DownLeft
  $B63F,$07 Jump to #R$9CCE if it is already flying left.
  $B646,$06 Switch to the script at #R$B52D.

c $B64C Fly Helicopter Up Right
@ $B64C label=Script_FlyHelicopterUpRight
D $B64C Script instruction #N$2D: moves the helicopter up and to the right, if
. there is room.
  $B64C,$03 Call #R$B76B.
  $B64F,$03 Jump to #R$B77B if the helicopter has hit the edge of the room.
  $B652,$03 Call #R$9597.
  $B655,$03 Jump to #R$B77B if it has hit something.
  $B658,$06 Move it right by one character.
  $B65E,$02 Jump to #R$B672.

c $B660 Fly Helicopter Up Left
@ $B660 label=Script_FlyHelicopterUpLeft
D $B660 Script instruction #N$2E: moves the helicopter up and to the left, if
. there is room.
  $B660,$03 Call #R$B76B.
  $B663,$03 Jump to #R$B77B if the helicopter has hit the edge of the room.
  $B666,$03 Call #R$9610.
  $B669,$03 Jump to #R$B77B if it has hit something.
  $B66C,$06 Move it left by one character.
N $B672 Flying up and to the right finishes here too.
@ $B672 label=Move_HelicopterUp
  $B672,$06 Move it up by one character.
  $B678,$03 Jump to #R$9CCE.

c $B67B Fly Helicopter Down Right
@ $B67B label=Script_FlyHelicopterDownRight
D $B67B Script instruction #N$2C: moves the helicopter down and to the right, if
. there is room.
  $B67B,$03 Call #R$B76B.
  $B67E,$03 Jump to #R$B77B if the helicopter has hit the edge of the room.
  $B681,$03 Call #R$9597.
  $B684,$03 Jump to #R$B77B if it has hit something.
  $B687,$05 Jump to #R$B6E9 if #R$B75F finds that it is on the ground.
  $B68C,$06 Move it right by one character.
  $B692,$02 Jump to #R$B6E0.

c $B694 Fly Helicopter Down Left
@ $B694 label=Script_FlyHelicopterDownLeft
D $B694 Script instruction #N$2B: moves the helicopter down and to the left, if
. there is room.
  $B694,$03 Call #R$B76B.
  $B697,$03 Jump to #R$B77B if the helicopter has hit the edge of the room.
  $B69A,$03 Call #R$9610.
  $B69D,$03 Jump to #R$B77B if it has hit something.
  $B6A0,$05 Jump to #R$B6E9 if #R$B75F finds that it is on the ground.
  $B6A5,$06 Move it left by one character.
  $B6AB,$02 Jump to #R$B6E0.

c $B6AD Drop Helicopter
@ $B6AD label=Script_DropHelicopter
D $B6AD Script instruction #N$2F: moves the helicopter straight down, with any
. boat that it has caught, until it lands.
  $B6AD,$06 Jump to #R$B6DB if the helicopter hasn't caught a boat.
N $B6B3 #HTML(#AUDIO0(helicopter.wav)(#INCLUDE(Helicopter)))
  $B6B3,$05 Request sound #N$0A using #R$D899.
  $B6B8,$04 Point #REGiy at the boat.
  $B6BC,$07 Jump to #R$B6CB if they are low enough to let go of the boat.
  $B6C3,$06 Move the boat down by one character.
  $B6C9,$02 Jump to #R$B6E0.
N $B6CB The boat has nearly reached the floor, so let go of it.
@ $B6CB label=Script_DropHelicopter_Release
  $B6CB,$04 Show that the helicopter is switched on and ready to take off.
  $B6CF,$06 Move the boat down by one character, onto the floor.
  $B6D5,$06 Switch to the script at #R$B55D.
N $B6DB There is no boat to lower.
@ $B6DB label=Script_DropHelicopter_Empty
  $B6DB,$05 Jump to #R$B6E9 if #R$B75F finds that it is on the ground.
N $B6E0 The helicopter comes down whether or not it has a boat.
@ $B6E0 label=Move_HelicopterDown
  $B6E0,$06 Move the helicopter down by one character.
  $B6E6,$03 Jump to #R$9CCE.

c $B6E9 Land Helicopter
@ $B6E9 label=Land_Helicopter
D $B6E9 Switches off the helicopter once it reaches the ground, and gives
. control back to Flunky.
R $B6E9 IX Address of the helicopter's state data
  $B6E9,$08 Let Flunky move again, still carrying the remote control.
  $B6F1,$04 Check whether the helicopter has crashed.
  $B6F5,$04 Clear its flags.
  $B6F9,$02 Jump to #R$B703 if it hasn't crashed.
N $B6FB #HTML(#AUDIO0(explosion.wav)(#INCLUDE(Explosion)))
  $B6FB,$05 Request sound #N$01 using #R$D899.
  $B700,$03 Call #R$92F7.
N $B703 The helicopter waits on the ground until it is used again.
@ $B703 label=Land_Helicopter_SetScript
  $B703,$06 Switch to the script at #R$B567.

c $B709 Catch Boat
@ $B709 label=Script_CatchBoat
D $B709 Script instruction #N$30: checks both of the small boats, and catches
. one if the helicopter is just above it.
  $B709,$04 Point #REGiy at #R$AFD0.
  $B70D,$03 Use its left edge as the place to lift it from.
  $B710,$03 Call #R$B721.
  $B713,$04 Point #REGiy at #R$AFDC.
  $B717,$04 Use the column after its left edge as the place to lift it from.
  $B71B,$03 Call #R$B721.
  $B71E,$03 Jump to #R$9CCE.

c $B721 Test Boat
@ $B721 label=Test_Boat
D $B721 Returns if the helicopter can't catch a boat. If it can, the rest of the
. calling routine is abandoned.
R $B721 E Column to lift the boat from
R $B721 IX Address of the helicopter's state data
R $B721 IY Address of the state data for the boat
  $B721,$06 Return if the helicopter is at height #N$17.
  $B727,$06 Return if it isn't two characters above the boat.
  $B72D,$05 Return if it is exactly over the column.
  $B732,$04 Jump to #R$B742 if it is one character to the right.
  $B736,$04 Return if it isn't one character to the left.
  $B73A,$06 Move the helicopter right, so that it is over the boat.
  $B740,$02 Jump to #R$B748.
N $B742 The helicopter is one character too far to the right.
@ $B742 label=Test_Boat_MoveLeft
  $B742,$06 Move the helicopter left, so that it is over the boat.
N $B748 The helicopter is in the right place to pick up the boat.
@ $B748 label=Test_Boat_Catch
  $B748,$01 Discard the return address.
  $B749,$04 Show that the helicopter has caught a boat.
  $B74D,$04 Write the address of the boat to *#R$6D65.
  $B751,$08 Bring the boat and the helicopter to the front of the room.
  $B759,$06 Switch to the script at #R$B53F.

c $B75F Test Helicopter On Ground
@ $B75F label=Test_HelicopterOnGround
D $B75F Compares the bottom of the helicopter with the floor at its depth.
R $B75F IX Address of the helicopter's state data
R $B75F O:F Zero flag set if it is on the ground
  $B75F,$08 Find the row of the floor, from the height of the room and the depth
. of the helicopter.
  $B767,$03 Compare this with the bottom of the helicopter.
  $B76A,$01 Return.

c $B76B Test Helicopter At Edge
@ $B76B label=Test_HelicopterAtEdge
D $B76B Checks whether the helicopter has reached the top or either side of the
. room.
R $B76B IX Address of the helicopter's state data
R $B76B O:F Zero flag set if it has
  $B76B,$06 Return if the helicopter is at the right-hand edge.
  $B771,$06 Return if it is at the left-hand edge.
  $B777,$03 Compare its height with the top of the room.
  $B77A,$01 Return.

c $B77B Crash Helicopter
@ $B77B label=Crash_Helicopter
D $B77B Sends the helicopter out of control after it has hit something.
R $B77B IX Address of the helicopter's state data
  $B77B,$04 Show that the helicopter has crashed.
  $B77F,$06 Continue with the script at #R$B54B. It starts from the second
. instruction, because #R$9CCE skips the first.

c $B785 Slide Wall Panels
@ $B785 label=Slide_WallPanels
D $B785 Slides the wall panels in room #N$03 to the right, to uncover the door
. behind them. This starts when Flunky brings in the remote control, and takes
. #N$0E goes.
  $B785,$06 Return if the panels are fully open.
  $B78B,$03 Jump to #R$B7A6 if they have started to move.
  $B78E,$06 Return if Flunky isn't in room #N$03.
  $B794,$09 Return if his hands are empty.
  $B79D,$06 Return if he isn't carrying the remote control (#N$08).
  $B7A3,$03 Fetch the number of goes so far.
N $B7A6 The panels only move on every other go.
@ $B7A6 label=Slide_WallPanels_Move
  $B7A6,$04 Add one to this count.
  $B7AA,$02,b$01 Keep only bit 0.
  $B7AC,$01 Return on every other go.
  $B7AD,$0A Move the panels right by one character.
N $B7B7 #HTML(#AUDIO0(lever.wav)(#INCLUDE(Lever)))
  $B7B7,$05 Request sound #N$09 using #R$D899.
  $B7BC,$01 Return.

c $B7BD Float Boats
@ $B7BD label=Float_Boats
D $B7BD Floats the tugboat to the right, once it has been put in the water in
. room #N$0A. It pushes the aircraft carrier along when it reaches it.
  $B7BD,$04 Point #REGix at #R$AFD0.
  $B7C1,$04 Point #REGiy at #R$AFA0.
  $B7C5,$07 Jump to #R$B861 if Flunky is carrying the tugboat.
  $B7CC,$07 Jump to #R$B861 if Flunky is carrying the aircraft carrier.
  $B7D3,$03 Fetch the counter at *#R$6DA9.
  $B7D6,$02,b$01 Flip bit 0.
  $B7D8,$03 Save the counter.
  $B7DB,$01 Return on every other go.
  $B7DC,$06 Jump to #R$B7FF if the aircraft carrier is already moving.
  $B7E2,$09 Jump to #R$B806 if the tugboat isn't right next to it.
  $B7EB,$08 Jump to #R$B806 if they are at different depths.
  $B7F3,$08 Jump to #R$B806 if they are in different rooms.
  $B7FB,$04 Show that the aircraft carrier is moving.
N $B7FF Move the aircraft carrier first.
@ $B7FF label=Float_Boats_Carrier
  $B7FF,$04 Point #REGix at #R$AFA0.
  $B803,$03 Call #R$B821.
N $B806 Now move the tugboat, or start it if Flunky has put it in the water.
@ $B806 label=Float_Boats_First
  $B806,$04 Point #REGix at #R$AFD0.
  $B80A,$06 Jump to #R$B821 if it is already moving.
  $B810,$06 Return if it isn't in room #N$0A.
  $B816,$06 Return if it isn't in the water, at depth #N$02.
  $B81C,$04 Show that it is moving.
  $B820,$01 Return.

c $B821 Float Boat
@ $B821 label=Float_Boat
D $B821 Moves one boat to the right by one character, and into the next room if
. it reaches the edge. Both boats stop near the end of room #N$0C.
R $B821 IX Address of the state data for the boat
R $B821 IY Address of the state data for the aircraft carrier
  $B821,$07 Jump to #R$B82F if the boat isn't in room #N$0C.
  $B828,$07 Jump to #R$B861 if it has reached the end of the water.
N $B82F See whether the boat is leaving the room.
@ $B82F label=Float_Boat_TestEdge
  $B82F,$04 Store the right-hand edge of the room in #REGe.
  $B833,$08 Jump to #R$B843 if the player can see this room.
  $B83B,$06 Jump to #R$B855 if the boat hasn't reached the edge.
  $B841,$02 Jump to #R$B849.
N $B843 The player can see this room, so let the boat float all the way out of
. view.
@ $B843 label=Float_Boat_InView
  $B843,$06 Jump to #R$B855 unless the boat has gone completely past the edge.
N $B849 The boat carries on into the room on the right.
@ $B849 label=Float_Boat_NextRoom
  $B849,$03 Call #R$97F6.
  $B84C,$03 Call #R$9777.
  $B84F,$06 Move the boat up by one character, because the water is higher
. there.
N $B855 The boat makes a sound each time that it moves.
@ $B855 label=Float_Boat_Move
  $B855,$06 Move the boat right by one character.
N $B85B #HTML(#AUDIO0(boat.wav)(#INCLUDE(Boat)))
  $B85B,$05 Request sound #N$0B using #R$D899.
  $B860,$01 Return.
N $B861 The boats stop if Flunky picks one up, or when they reach the end.
@ $B861 label=Float_Boat_Stop
  $B861,$04 Point #REGix at #R$AFD0.
  $B865,$08 Show that neither boat is moving.
  $B86D,$01 Return.

b $B86E Script Data: Andrew
@ $B86E label=ScriptData_Andrew
D $B86E Andrew, who asks for a boat to play with. See #R$9C2C for the
. instructions.
N $B86E Wait for something to react to.
W $B86E,$02 Show the layout at #R$BD08.
W $B870,$02 Decide whether to react.
W $B872,$04,$04 Jump to #R$B86E.
N $B876 Raise an arm, speak, and then lower it.
W $B876,$04,$04 Start a loop with #N$08 repeats.
W $B87A,$02 Show the layout at #R$BD08.
W $B87C,$02 End the loop.
W $B87E,$02 Show the layout at #R$BCF4.
W $B880,$02 Show the layout at #R$BCF4.
W $B882,$02 Show the layout at #R$BCE8.
W $B884,$02 Show the layout at #R$BCE8.
W $B886,$02 Show the layout at #R$BCD8.
W $B888,$02 Show the layout at #R$BCD8.
W $B88A,$04,$04 Start a loop with #N$06 repeats.
W $B88E,$02 Show the layout at #R$BD25.
W $B890,$02 End the loop.
W $B892,$02 Speak, or sign the book.
W $B894,$04,$04 Start a loop with #N$0A repeats.
W $B898,$02 Show the layout at #R$BCCE.
W $B89A,$02 End the loop.
W $B89C,$04,$04 Start a loop with #N$04 repeats.
W $B8A0,$02 Show the layout at #R$BD25.
W $B8A2,$02 End the loop.
N $B8A4 Lower the arm.
W $B8A4,$02 Show the layout at #R$BCD8.
W $B8A6,$02 Show the layout at #R$BCD8.
W $B8A8,$02 Show the layout at #R$BCE8.
W $B8AA,$02 Show the layout at #R$BCE8.
W $B8AC,$02 Show the layout at #R$BCF4.
W $B8AE,$02 Show the layout at #R$BCF4.
W $B8B0,$04,$04 Jump to #R$B86E.

g $B8B4 Script Position: Andrew
@ $B8B4 label=ScriptPosition_Andrew
D $B8B4 The next word of Andrew's script to process.
W $B8B4,$02

c $B8B6 Run Script: Andrew
@ $B8B6 label=Run_Script_Andrew
D $B8B6 Processes the script up to the next layout, using the position at
. #R$B8B4.
  $B8B6,$04 Point #REGix at #R$AF70.
  $B8BA,$06 Continue from the position at #R$B8B4.
  $B8C0,$03 Call #R$B8CA.
  $B8C3,$06 Save the new position at #R$B8B4.
  $B8C9,$01 Return.
@ $B8CA label=Run_Script_Andrew_Next
  $B8CA,$03 Jump to #R$9CCE.

c $B8CD Update Andrew
@ $B8CD label=Script_UpdateAndrew
D $B8CD Script instruction #N$31: lets Andrew react once Flunky is in the room:
. first to ask for a boat, and later when something has been put in the bath.
  $B8CD,$07 Jump to #R$9CCE if Andrew is busy.
  $B8D4,$08 Jump to #R$B8E3 if Flunky is in the same room.
  $B8DC,$04 Show that Flunky has been away, so that he can bring something back.
  $B8E0,$03 Jump to #R$9CCE.
N $B8E3 Flunky is in the room, so see what Andrew is waiting for.
@ $B8E3 label=Script_UpdateAndrew_FirstVisit
  $B8E3,$06 Jump to #R$B8EE if Andrew has already asked for a boat.
  $B8E9,$02 Use reaction #N($01), to ask for one.
  $B8EB,$03 Jump to #R$B92B.
N $B8EE Andrew has already asked for a boat.
@ $B8EE label=Script_UpdateAndrew_Waiting
  $B8EE,$07 Jump to #R$B8FC if the timer is still running.
  $B8F5,$04 Set the busy flag, because Andrew has nothing more to say.
  $B8F9,$03 Jump to #R$B962.
N $B8FC There is still time, so see what Flunky has put down.
@ $B8FC label=Script_UpdateAndrew_TestBath
  $B8FC,$0B Jump to #R$9CCE if there is nothing on the edge of the bath at
. #R$AF7C.
  $B907,$04 Jump to #R$B922 if it is the autograph book (#N$02).
  $B90B,$07 Jump to #R$9CCE if Andrew already has his boat.
  $B912,$07 Jump to #R$9CCE if Flunky hasn't been away.
  $B919,$04 Show that Flunky is back.
  $B91D,$02 Use reaction #N($02), to look at what he has brought.
  $B91F,$03 Jump to #R$B92B.
N $B922 Andrew only signs the book once he has his boat.
@ $B922 label=Script_UpdateAndrew_Book
  $B922,$07 Jump to #R$9CCE if Andrew doesn't have his boat yet.
  $B929,$02 Use reaction #N($03), to sign the book.
N $B92B The script runs #R$B934, which uses this reaction to choose what he
. says.
@ $B92B label=Script_UpdateAndrew_React
  $B92B,$03 Write the reaction to *#R$6DAB.
  $B92E,$06 Switch to the script at #R$B876.

c $B934 Make Andrew Speak
@ $B934 label=Script_MakeAndrewSpeak
D $B934 Script instruction #N$32: gives Andrew's answer. He asks for a boat,
. calls the guard for the wrong thing, or is pleased with the aircraft carrier
. and signs the book.
  $B934,$07 Jump to #R$B962 if Flunky has left the room.
  $B93B,$07 Jump to #R$B957 if Andrew is looking at what Flunky has brought.
  $B942,$04 Jump to #R$B994 if he is signing the book.
N $B946 Ask for a boat.
  $B946,$06 Start the timer with #N$01F5 using #R$9279.
  $B94C,$02 Jump to #R$B962 if another task has already been started.
  $B94E,$04 Show that Andrew has asked for a boat.
  $B952,$02 Use message #N$01 ("You! Get me a boat to play with").
  $B954,$03 Jump to #R$B986.
N $B957 Look at what is on the edge of the bath.
@ $B957 label=Script_MakeAndrewSpeak_Look
  $B957,$0B Jump to #R$B968 if there is something there.
N $B962 Andrew has finished, so he lowers his arm.
@ $B962 label=Script_MakeAndrewSpeak_LowerArm
  $B962,$06 Switch to the script at #R$B8A4.
N $B968 The aircraft carrier is the only boat that he wants.
@ $B968 label=Script_MakeAndrewSpeak_TestBoat
  $B968,$04 Jump to #R$B981 if it isn't the aircraft carrier (#N$06).
  $B96C,$04 Clear the edge of the bath.
  $B970,$08 Hide the aircraft carrier, by setting its depth to #N$00.
  $B978,$04 Show that Andrew has his boat.
  $B97C,$02 Use message #N$05 ("Super whizzo! A flat top").
  $B97E,$03 Jump to #R$B986.
N $B981 Anything else gets Flunky into trouble.
@ $B981 label=Script_MakeAndrewSpeak_NoGood
  $B981,$03 Call #R$92F7.
  $B984,$02 Use message #N$04 ("That's no good, guard!").
N $B986 Every message from Andrew is printed in the same place.
@ $B986 label=Script_MakeAndrewSpeak_Print
  $B986,$01 Stash the script pointer on the stack.
  $B987,$09 Print the message at #N$5820 (attribute buffer) using #R$DA88.
  $B990,$01 Restore the script pointer from the stack.
  $B991,$03 Jump to #R$9CCE.
N $B994 Sign the book.
@ $B994 label=Script_MakeAndrewSpeak_Sign
  $B994,$04 Set the busy flag, because Andrew has nothing more to do.
  $B998,$03 Call #R$928D.
  $B99B,$08 Sign autograph #N$01 using #R$8003.
  $B9A3,$02 Jump to #R$B962.
N $B9A5 Nothing jumps here. It would call the guard with message #N$02 ("Time
. up, Flunky").
  $B9A5,$03 Call #R$92F7.
  $B9A8,$02 Use message #N$02.
  $B9AA,$03 Jump to #R$B986.

g $B9AD Script Position: Fergie
@ $B9AD label=ScriptPosition_Fergie
D $B9AD The next word of Fergie's script to process.
W $B9AD,$02

b $B9AF Script Data: Fergie
@ $B9AF label=ScriptData_Fergie
D $B9AF Fergie, who asks for freckles. See #R$9C2C for the instructions.
N $B9AF Look in the mirror, lowering it from time to time.
W $B9AF,$02 Cover the face with the mirror.
W $B9B1,$04,$04 Start a loop with #N$23 repeats.
W $B9B5,$02 Show the layout at #R$BB4A.
W $B9B7,$02 End the loop.
W $B9B9,$02 Decide whether to react.
W $B9BB,$02 Uncover the face.
W $B9BD,$04,$04 Start a loop with #N$0F repeats.
W $B9C1,$02 Show the layout at #R$BB53.
W $B9C3,$02 End the loop.
W $B9C5,$04,$04 Jump to #R$B9AF.
N $B9C9 Ask for freckles.
W $B9C9,$04,$04 Start a loop with #N$1E repeats.
W $B9CD,$02 Show the layout at #R$BB5C.
W $B9CF,$02 End the loop.
W $B9D1,$04,$04 Jump to #R$B9AF.
N $B9D5 Admire the freckles.
W $B9D5,$02 Decide whether to react.
W $B9D7,$04,$04 Start a loop with #N$08 repeats.
W $B9DB,$02 Show the layout at #R$BB65.
W $B9DD,$02 End the loop.
W $B9DF,$04,$04 Jump to #R$B9D5.
N $B9E3 Hide behind the mirror.
W $B9E3,$02 Show the layout at #R$BB4A.
W $B9E5,$02 Decide whether to react.
W $B9E7,$04,$04 Jump to #R$B9E3.

c $B9EB Run Script: Fergie
@ $B9EB label=Run_Script_Fergie
D $B9EB Processes the script up to the next layout, using the position at
. #R$B9AD.
  $B9EB,$04 Point #REGix at #R$AF64.
  $B9EF,$06 Continue from the position at #R$B9AD.
  $B9F5,$03 Call #R$B9FF.
  $B9F8,$06 Save the new position at #R$B9AD.
  $B9FE,$01 Return.
@ $B9FF label=Run_Script_Fergie_Next
  $B9FF,$03 Jump to #R$9CCE.

c $BA02 Cover Fergie's Face
@ $BA02 label=Script_CoverFergiesFace
D $BA02 Script instruction #N$34: resets bit 1 of the flags at *#REGix+#N$09.
. The mirror hides Fergie's face, so the paint has no effect.
  $BA02,$04 Reset bit 1 of *#REGix+#N$09.
  $BA06,$03 Jump to #R$9CCE.

c $BA09 Uncover Fergie's Face
@ $BA09 label=Script_UncoverFergiesFace
D $BA09 Script instruction #N$35: sets bit 1 of the flags at *#REGix+#N$09.
. Fergie's face is clear of the mirror, so the paint can give her freckles.
  $BA09,$04 Set bit 1 of *#REGix+#N$09.
  $BA0D,$03 Jump to #R$9CCE.

c $BA10 Update Fergie
@ $BA10 label=Script_UpdateFergie
D $BA10 Script instruction #N$33: lets Fergie react to Flunky. She asks for
. freckles, waits for the paint to hit her face, and then signs the book.
  $BA10,$08 Jump to #R$9CCE if Fergie has nothing more to do.
  $BA18,$04 Jump to #R$BA4C if she has already asked for freckles.
  $BA1C,$08 Jump to #R$9CCE if Flunky isn't in room #N$0E.
  $BA24,$06 Jump to #R$BA34 if she has already noticed him.
  $BA2A,$04 Show that she has noticed Flunky.
  $BA2E,$06 Switch to the script at #R$B9AF.
N $BA34 Fergie can only ask if Flunky isn't already doing a task for somebody
. else.
@ $BA34 label=Script_UpdateFergie_Ask
  $BA34,$06 Start the timer with #N$0191 using #R$9279.
  $BA3A,$03 Jump to #R$9CCE if another task has already been started.
  $BA3D,$05 Print message #N$06 ("Flunky, I want some freckles") using #R$DA7C.
  $BA42,$04 Show that she has asked for freckles.
  $BA46,$06 Switch to the script at #R$B9C9.
N $BA4C Fergie has already asked for freckles.
@ $BA4C label=Script_UpdateFergie_Waiting
  $BA4C,$07 Jump to #R$BA59 if the timer is still running.
  $BA53,$04 Show that she has nothing more to do, because it is too late.
  $BA57,$02 Jump to #R$BA77.
N $BA59 There is still time, so see whether Fergie has her freckles.
@ $BA59 label=Script_UpdateFergie_TestFreckles
  $BA59,$07 Jump to #R$9CCE if the paint hasn't hit her face yet.
  $BA60,$08 Jump to #R$9CCE if the autograph book (#N$02) isn't on the table in
. front of her.
  $BA68,$04 Show that she has nothing more to do.
  $BA6C,$03 Call #R$928D.
  $BA6F,$08 Sign autograph #N$02 using #R$8003.
N $BA77 Fergie won't react to Flunky again.
@ $BA77 label=Script_UpdateFergie_Finish
  $BA77,$06 Switch to the script at #R$B9E3.

c $BA7D Update Bomb
@ $BA7D label=Update_Bomb
D $BA7D Controls the bomb on level #N($02), which starts off wet. It dries next
. to a lit fire, and then Flunky can light it.
  $BA7D,$04 Point #REGix at #R$AFAC.
  $BA81,$06 Return if the bomb has done its job.
  $BA87,$04 Jump to #R$BAEF if it exploded last time.
  $BA8B,$04 Jump to #R$BB04 if it exploded in the paint last time.
  $BA8F,$04 Jump to #R$BAB3 if it is dry.
N $BA93 Dry the bomb.
  $BA93,$05 Return if Flunky is carrying it.
  $BA98,$03 Call #R$96F6.
  $BA9B,$03 Return if it isn't in front of a lit fire (#N$2B).
  $BA9E,$08 Add two to the timer at *#R$6D9D.
  $BAA6,$03 Return if it hasn't reached #N$32 yet.
  $BAA9,$04 Show that the bomb is dry.
  $BAAD,$03 Use the layout for the dry bomb, at #R$B323.
  $BAB0,$03 Jump to #R$BB43.

c $BAB3 Burn Fuse
@ $BAB3 label=Burn_Fuse
D $BAB3 Counts down the fuse once the bomb has been lit. It kills Flunky if he
. is still holding it.
R $BAB3 A Flags for the bomb
R $BAB3 IX Address of the state data for the bomb
  $BAB3,$03 Return if the bomb hasn't been lit.
  $BAB6,$04 Decrease the timer at *#R$6D9D by one.
  $BABA,$01 Return if the fuse is still burning.
  $BABB,$04 Jump to #R$BADD if the bomb is in the tin of paint.
  $BABF,$06 Jump to #R$BACE if Flunky isn't holding it.
  $BAC5,$03 Call #R$BAF2.
  $BAC8,$03 Call #R$9338.
  $BACB,$03 Jump to #R$9328.
N $BACE The bomb has gone off, but it wasn't in the paint or in Flunky's hands.
@ $BACE label=Burn_Fuse_Explode
  $BACE,$04 Show that the bomb has exploded.
N $BAD2 #HTML(#AUDIO0(explosion.wav)(#INCLUDE(Explosion)))
  $BAD2,$05 Request sound #N$01 using #R$D899.
  $BAD7,$03 Use the layout for the explosion, at #R$B345.
  $BADA,$03 Jump to #R$BB43.

c $BADD Explode Paint
@ $BADD label=Explode_Paint
D $BADD Makes the bomb throw the red paint out of its tin.
R $BADD IX Address of the state data for the bomb
  $BADD,$04 Show that the bomb has exploded in the paint.
N $BAE1 #HTML(#AUDIO0(hit.wav)(#INCLUDE(Hit)))
  $BAE1,$05 Request sound #N$06 using #R$D899.
  $BAE6,$04 Point #REGix at #R$AFB8.
  $BAEA,$03 Use the layout for the spray of paint, at #R$B366.
  $BAED,$02 Jump to #R$BB43.

c $BAEF Replace Bomb
@ $BAEF label=Replace_Bomb
D $BAEF Puts a new wet bomb in room #N($02), and calls the guard because the
. last one was wasted. #R$BAF2 does this without calling him.
  $BAEF,$03 Call #R$92F7.
N $BAF2 This entry point replaces the bomb without calling the guard.
@ $BAF2 label=Replace_Bomb_Quietly
  $BAF2,$05 Restore the starting data for the bomb (#N$09) using #R$9445.
  $BAF7,$04 Put the bomb in room #N$02.
  $BAFB,$08 Place it at row #N$7A.
  $BB03,$01 Return.

c $BB04 Test Paint Target
@ $BB04 label=Test_PaintTarget
D $BB04 Checks whether the spray of paint has given Fergie her freckles. The tin
. has to be on the table in front of her, with her face clear of the mirror.
  $BB04,$04 Point #REGix at #R$AFB8.
  $BB08,$03 Use the layout for the tin on its own, at #R$B391.
  $BB0B,$03 Call #R$BB43.
  $BB0E,$06 Jump to #R$BAEF if the tin isn't on a table.
  $BB14,$07 Jump to #R$BAEF if it isn't in room #N$0E.
  $BB1B,$07 Jump to #R$BAEF if it is too far to the left.
  $BB22,$04 Jump to #R$BAEF if it is too far to the right.
  $BB26,$0A Jump to #R$BAEF if the mirror is covering Fergie's face.
  $BB30,$04 Show that Fergie has freckles.
  $BB34,$06 Switch Fergie to the script at #R$B9D5.
  $BB3A,$08 Show that the bomb has done its job.
  $BB42,$01 Return.

c $BB43 Set Layout
@ $BB43 label=Set_Layout
D $BB43 Changes the layout of an entity.
R $BB43 BC Holds address of graphic layout data
  $BB43,$06 Write the new address to the entity's state data.
  $BB49,$01 Return.

b $BB4A Graphic Layout: Fergie
@ $BB4A label=GraphicLayout_Fergie
D $BB4A Fergie, who asks for freckles, holding up her mirror. Her face has its
. freckles at #R$BB65. She signs the book at #R$82AC.
N $BB4A #UDGTABLE
. { #LAYOUT$4A,$BB,$05,$0D,$06,$07,$0E,$00,$06,$0D(layout-bb4a) }
. UDGTABLE#
  $BB4A,$03 Process the nested layout at #R$BBBB, then return to the base
. coordinates.
  $BB4D,$03 Process the nested layout at #R$BB78, then return to the base
. coordinates.
  $BB50,$03 Jump to the layout at #R$BC9D.
N $BB53 #UDGTABLE
. { #LAYOUT$53,$BB,$05,$0C,$06,$09,$0E,$00,$06,$0C(layout-bb53) }
. UDGTABLE#
  $BB53,$03 Process the nested layout at #R$BBBB, then return to the base
. coordinates.
  $BB56,$03 Process the nested layout at #R$BB78, then return to the base
. coordinates.
  $BB59,$03 Jump to the layout at #R$BC78.
N $BB5C #UDGTABLE
. { #LAYOUT$5C,$BB,$05,$0C,$06,$09,$0E,$00,$06,$0C(layout-bb5c) }
. UDGTABLE#
  $BB5C,$03 Process the nested layout at #R$BBBB, then return to the base
. coordinates.
  $BB5F,$03 Process the nested layout at #R$BB99, then return to the base
. coordinates.
  $BB62,$03 Jump to the layout at #R$BC78.
N $BB65 #UDGTABLE
. { #LAYOUT$65,$BB,$07,$0C,$06,$09,$0E,$00,$06,$0C(layout-bb65) }
. UDGTABLE#
  $BB65,$03 Process the nested layout at #R$BBBB, then return to the base
. coordinates.
  $BB68,$03 Process the nested layout at #R$BC78, then return to the base
. coordinates.
  $BB6B,$03 Process the nested layout at #R$BBA4, then return to the base
. coordinates.
  $BB6E,$03 Move the cursor right by #N$02 and down by #N$04.
  $BB71,$03 Draw tile #N$3A in black ink on yellow paper (#N$30), then move
. right by #N$01.
  $BB74,$03 Draw tile #N$3A in black ink on yellow paper, mirrored (#N$B0), then
. move right by #N$01.
  $BB77,$01 Load the stored coordinates and return.
N $BB78 #UDGTABLE
. { #LAYOUT$78,$BB,$07,$12,$0F,$02,$02(layout-bb78) }
. UDGTABLE#
  $BB78,$03 Process the nested layout at #R$BBA4, then return to the base
. coordinates.
N $BB7B #UDGTABLE
. { #LAYOUT$7B,$BB,$07,$12,$10,$02,$01(layout-bb7b) }
. UDGTABLE#
  $BB7B,$03 Move the cursor right by #N$02 and down by #N$04.
  $BB7E,$03 Draw tile #N$3B in black ink on yellow paper (#N$30), then move
. right by #N$01.
  $BB81,$03 Draw tile #N$3B in black ink on yellow paper, mirrored (#N$B0), then
. move right by #N$01.
  $BB84,$01 Load the stored coordinates and return.
N $BB85 #UDGTABLE
. { #LAYOUT$85,$BB,$07,$12,$10,$02,$01(layout-bb85) }
. UDGTABLE#
  $BB85,$03 Move the cursor right by #N$02 and down by #N$04.
  $BB88,$03 Draw tile #N$3C in black ink on yellow paper (#N$30), then move
. right by #N$01.
  $BB8B,$03 Draw tile #N$3C in black ink on yellow paper, mirrored (#N$B0), then
. move right by #N$01.
  $BB8E,$01 Load the stored coordinates and return.
N $BB8F #UDGTABLE
. { #LAYOUT$8F,$BB,$07,$12,$10,$02,$01(layout-bb8f) }
. UDGTABLE#
  $BB8F,$03 Move the cursor right by #N$02 and down by #N$04.
  $BB92,$03 Draw tile #N$3D in black ink on yellow paper (#N$30), then move
. right by #N$01.
  $BB95,$03 Draw tile #N$3D in black ink on yellow paper, mirrored (#N$B0), then
. move right by #N$01.
  $BB98,$01 Load the stored coordinates and return.
N $BB99 #UDGTABLE
. { #LAYOUT$99,$BB,$07,$12,$0F,$02,$02(layout-bb99) }
. UDGTABLE#
  $BB99,$03 Process the nested layout at #R$BBA4, then return to the base
. coordinates.
  $BB9C,$08 Jump to one of #R$BB7B, #R$BB85, #R$BB8F at random.
N $BBA4 #UDGTABLE
. { #LAYOUT$A4,$BB,$07,$12,$0F,$02,$01(layout-bba4) }
. UDGTABLE#
  $BBA4,$03 Move the cursor right by #N$02 and down by #N$03.
  $BBA7,$06 Jump to one of #R$BBAD, #R$BBB4 at random.
N $BBAD #UDGTABLE
. { #LAYOUT$AD,$BB,$07,$10,$0C,$02,$01(layout-bbad) }
. UDGTABLE#
  $BBAD,$03 Draw tile #N$36 in black ink on yellow paper (#N$30), then move
. right by #N$01.
  $BBB0,$03 Draw tile #N$37 in black ink on yellow paper (#N$30), then move
. right by #N$01.
  $BBB3,$01 Load the stored coordinates and return.
N $BBB4 #UDGTABLE
. { #LAYOUT$B4,$BB,$07,$10,$0C,$02,$01(layout-bbb4) }
. UDGTABLE#
  $BBB4,$03 Draw tile #N$38 in black ink on yellow paper (#N$30), then move
. right by #N$01.
  $BBB7,$03 Draw tile #N$39 in black ink on yellow paper (#N$30), then move
. right by #N$01.
  $BBBA,$01 Load the stored coordinates and return.
N $BBBB #UDGTABLE
. { #LAYOUT$BB,$BB,$05,$0D,$06,$07,$0E,$00,$06,$0D(layout-bbbb) }
. UDGTABLE#
  $BBBB,$02 Set the graphic set to #R$F6F5(#N$07).
  $BBBD,$03 Draw tile #N$20 in red ink on black paper (#N$02), then move right
. by #N($01), taking the paper from the background.
  $BBC0,$03 Draw tile #N$21 in red ink on black paper (#N$02), then move right
. by #N($01), taking the paper from the background.
  $BBC3,$03 Draw tile #N$22 in red ink on black paper (#N$02), then move right
. by #N($01), taking the paper from the background.
  $BBC6,$03 Draw tile #N$23 in red ink on black paper (#N$02), then move right
. by #N($01), taking the paper from the background.
  $BBC9,$03 Draw tile #N$24 in red ink on black paper (#N$02), then move left by
. #N$04 and down by #N($01), taking the paper from the background.
  $BBCC,$03 Draw tile #N$25 in red ink on black paper (#N$02), then move right
. by #N($01), taking the paper from the background.
  $BBCF,$02 Start a loop of count #N$04.
  $BBD1,$03 Draw tile #N$00 in red ink on red paper (#N$12), then move right by
. #N$01.
  $BBD4,$01 End the current loop.
  $BBD5,$03 Draw tile #N$2B in red ink on black paper (#N$02), then move left by
. #N$05 and down by #N($01), taking the paper from the background.
  $BBD8,$03 Draw tile #N$26 in red ink on black paper (#N$02), then move right
. by #N($01), taking the paper from the background.
  $BBDB,$03 Draw tile #N$00 in red ink on red paper (#N$12), then move right by
. #N$01.
  $BBDE,$03 Draw tile #N$2F in red ink on yellow paper (#N$32), then move right
. by #N$01.
  $BBE1,$03 Draw tile #N$30 in red ink on yellow paper (#N$32), then move right
. by #N$01.
  $BBE4,$03 Draw tile #N$00 in red ink on red paper (#N$12), then move right by
. #N$01.
  $BBE7,$03 Draw tile #N$00 in red ink on red paper (#N$12), then move right by
. #N$01.
  $BBEA,$03 Draw tile #N$2D in red ink on black paper (#N$02), then move left by
. #N$06 and down by #N($01), taking the paper from the background.
  $BBED,$03 Draw tile #N$27 in red ink on black paper (#N$02), then move right
. by #N($01), taking the paper from the background.
  $BBF0,$03 Draw tile #N$31 in red ink on yellow paper (#N$32), then move right
. by #N$03.
  $BBF3,$03 Draw tile #N$31 in red ink on yellow paper, mirrored (#N$B2), then
. move right by #N$01.
  $BBF6,$03 Draw tile #N$2E in red ink on black paper (#N$02), then move left by
. #N$05 and down by #N($01), taking the paper from the background.
  $BBF9,$03 Draw tile #N$28 in red ink on black paper (#N$02), then move right
. by #N($01), taking the paper from the background.
  $BBFC,$03 Draw tile #N$32 in red ink on yellow paper (#N$32), then move right
. by #N$03.
  $BBFF,$03 Draw tile #N$32 in red ink on yellow paper, mirrored (#N$B2), then
. move right by #N$01.
  $BC02,$03 Draw tile #N$28 in red ink on black paper, mirrored (#N$82), then
. move left by #N$05 and down by #N($01), taking the paper from the background.
  $BC05,$03 Draw tile #N$29 in bright red ink on black paper (#N$42), then move
. right by #N($01), taking the paper from the background.
  $BC08,$03 Draw tile #N$00 in red ink on red paper (#N$12), then move right by
. #N$01.
  $BC0B,$03 Draw tile #N$33 in yellow ink on red paper (#N$16), then move right
. by #N$01.
  $BC0E,$03 Draw tile #N$33 in yellow ink on red paper, mirrored (#N$96), then
. move right by #N$01.
  $BC11,$03 Draw tile #N$00 in red ink on red paper (#N$12), then move right by
. #N$01.
  $BC14,$03 Draw tile #N$29 in bright red ink on black paper, mirrored (#N$C2),
. then move left by #N$05 and down by #N($01), taking the paper from the
. background.
  $BC17,$03 Draw tile #N$2A in bright red ink on black paper (#N$42), then move
. right by #N($01), taking the paper from the background.
  $BC1A,$03 Draw tile #N$35 in red ink on magenta paper (#N$1A), then move right
. by #N$01.
  $BC1D,$03 Draw tile #N$34 in magenta ink on yellow paper (#N$33), then move
. right by #N$01.
  $BC20,$03 Draw tile #N$34 in magenta ink on yellow paper, mirrored (#N$B3),
. then move right by #N$01.
  $BC23,$03 Draw tile #N$35 in red ink on magenta paper, mirrored (#N$9A), then
. move right by #N$01.
  $BC26,$03 Draw tile #N$2A in bright red ink on black paper, mirrored (#N$C2),
. then move left by #N$05 and down by #N($01), taking the paper from the
. background.
  $BC29,$03 Draw tile #N$43 in bright magenta ink on black paper (#N$43), then
. move right by #N($01), taking the paper from the background.
  $BC2C,$02 Start a loop of count #N$04.
  $BC2E,$03 Draw tile #N$00 in magenta ink on magenta paper (#N$1B), then move
. right by #N$01.
  $BC31,$01 End the current loop.
  $BC32,$03 Draw tile #N$43 in bright magenta ink on black paper, mirrored
. (#N$C3), then move left by #N$05 and down by #N($01), taking the paper from
. the background.
  $BC35,$03 Draw tile #N$48 in magenta ink on black paper, mirrored (#N$83),
. then move right by #N($01), taking the paper from the background.
  $BC38,$03 Draw tile #N$4A in bright magenta ink on black paper (#N$43), then
. move right by #N($01), keeping black paper.
  $BC3B,$03 Draw tile #N$42 in yellow ink on magenta paper (#N$1E), then move
. right by #N$01.
  $BC3E,$03 Draw tile #N$00 in magenta ink on magenta paper (#N$1B), then move
. right by #N$01.
  $BC41,$03 Draw tile #N$49 in bright magenta ink on black paper (#N$43), then
. move right by #N($01), taking the paper from the background.
  $BC44,$03 Move the cursor left by #N$04 and down by #N$02.
  $BC47,$03 Draw tile #N$51 in magenta ink on black paper (#N$03), then move
. right by #N($01), taking the paper from the background.
  $BC4A,$03 Draw tile #N$00 in magenta ink on magenta paper (#N$1B), then move
. right by #N$01.
  $BC4D,$03 Draw tile #N$00 in magenta ink on magenta paper (#N$1B), then move
. right by #N$01.
  $BC50,$03 Draw tile #N$51 in magenta ink on black paper, mirrored (#N$83),
. then move left by #N$03 and down by #N($01), taking the paper from the
. background.
  $BC53,$03 Draw tile #N$4B in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $BC56,$03 Draw tile #N$4C in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $BC59,$03 Draw tile #N$4C in yellow ink on black paper, mirrored (#N$86), then
. move right by #N($01), taking the paper from the background.
  $BC5C,$03 Draw tile #N$4B in yellow ink on black paper, mirrored (#N$86), then
. move left by #N$04 and down by #N($01), taking the paper from the background.
  $BC5F,$03 Draw tile #N$4D in green ink on black paper (#N$04), then move right
. by #N($01), taking the paper from the background.
  $BC62,$03 Draw tile #N$4E in yellow ink on black paper (#N$06), then move
. right by #N($03), taking the paper from the background.
  $BC65,$03 Draw tile #N$4E in yellow ink on black paper, mirrored (#N$86), then
. move right by #N($01), taking the paper from the background.
  $BC68,$03 Draw tile #N$4D in green ink on black paper, mirrored (#N$84), then
. move left by #N$05 and down by #N($01), taking the paper from the background.
  $BC6B,$03 Draw tile #N$4F in green ink on black paper (#N$04), then move right
. by #N($01), taking the paper from the background.
  $BC6E,$03 Draw tile #N$50 in green ink on black paper (#N$04), then move right
. by #N($03), taking the paper from the background.
  $BC71,$03 Draw tile #N$50 in green ink on black paper, mirrored (#N$84), then
. move right by #N($01), taking the paper from the background.
  $BC74,$03 Draw tile #N$4F in green ink on black paper, mirrored (#N$84), then
. move right by #N($01), taking the paper from the background.
  $BC77,$01 Load the stored coordinates and return.
N $BC78 #UDGTABLE
. { #LAYOUT$78,$BC,$07,$15,$10,$04,$05(layout-bc78) }
. UDGTABLE#
  $BC78,$03 Move the cursor right by #N$07 and down by #N$04.
  $BC7B,$03 Draw tile #N$3E in cyan ink on black paper (#N$05), then move left
. by #N$01 and down by #N($01), taking the paper from the background.
  $BC7E,$03 Draw tile #N$3F in cyan ink on black paper (#N$05), then move right
. by #N($01), taking the paper from the background.
  $BC81,$03 Draw tile #N$00 in white ink on white paper (#N$3F), then move right
. by #N$01.
  $BC84,$03 Draw tile #N$3F in cyan ink on black paper, mirrored (#N$85), then
. move left by #N$02 and down by #N($01), taking the paper from the background.
  $BC87,$03 Draw tile #N$40 in cyan ink on black paper (#N$05), then move right
. by #N($01), taking the paper from the background.
  $BC8A,$03 Draw tile #N$00 in white ink on white paper (#N$3F), then move right
. by #N$01.
  $BC8D,$03 Draw tile #N$40 in cyan ink on black paper, mirrored (#N$85), then
. move left by #N$01 and down by #N($01), taking the paper from the background.
  $BC90,$03 Draw tile #N$41 in cyan ink on black paper (#N$05), then move left
. by #N$02 and down by #N($01), taking the paper from the background.
  $BC93,$03 Draw tile #N$00 in magenta ink on magenta paper (#N$1B), then move
. right by #N$01.
  $BC96,$03 Draw tile #N$52 in bright magenta ink on black paper (#N$43), then
. move right by #N($01), taking the paper from the background.
  $BC99,$03 Draw tile #N$42 in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $BC9C,$01 Load the stored coordinates and return.
N $BC9D #UDGTABLE
. { #LAYOUT$9D,$BC,$07,$12,$0E,$04,$07(layout-bc9d) }
. UDGTABLE#
  $BC9D,$03 Move the cursor right by #N$03 and down by #N$02.
  $BCA0,$03 Draw tile #N$3E in blue ink on red paper (#N$11), then move left by
. #N$01 and down by #N$01.
  $BCA3,$03 Draw tile #N$3F in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $BCA6,$03 Draw tile #N$00 in blue ink on blue paper (#N$09), then move right
. by #N$01.
  $BCA9,$03 Draw tile #N$3F in blue ink on red paper, mirrored (#N$91), then
. move left by #N$02 and down by #N$01.
  $BCAC,$03 Draw tile #N$40 in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $BCAF,$03 Draw tile #N$00 in blue ink on blue paper (#N$09), then move right
. by #N$01.
  $BCB2,$03 Draw tile #N$40 in blue ink on red paper, mirrored (#N$91), then
. move left by #N$01 and down by #N$01.
  $BCB5,$03 Draw tile #N$41 in blue ink on black paper (#N$01), then move down
. by #N($01), taking the paper from the background.
  $BCB8,$03 Draw tile #N$42 in yellow ink on magenta paper (#N$1E), then move
. right by #N$01.
  $BCBB,$03 Draw tile #N$44 in magenta ink on red paper (#N$13), then move left
. by #N$01 and down by #N$01.
  $BCBE,$03 Draw tile #N$45 in bright magenta ink on black paper (#N$43), then
. move right by #N($01), keeping black paper.
  $BCC1,$03 Draw tile #N$46 in bright magenta ink on black paper (#N$43), then
. move right by #N($01), keeping black paper.
  $BCC4,$03 Draw tile #N$43 in magenta ink on black paper, mirrored (#N$83),
. then move left by #N$01 and down by #N($01), keeping black paper.
  $BCC7,$03 Draw tile #N$47 in bright magenta ink on black paper (#N$43), then
. move right by #N($01), keeping black paper.
  $BCCA,$03 Draw tile #N$48 in bright magenta ink on black paper (#N$43), then
. move right by #N($01), taking the paper from the background.
  $BCCD,$01 Load the stored coordinates and return.

b $BCCE Graphic Layout: Andrew
@ $BCCE label=GraphicLayout_Andrew
D $BCCE Andrew, waving (#R$BCD8 to #R$BD08) and with three expressions (#R$BD25,
. #R$BD36 and #R$BD47). His portrait is at #R$C09A, and he signs the book at
. #R$81E3.
N $BCCE #UDGTABLE
. { #LAYOUT$CE,$BC,$07,$0F,$0C,$04,$05(layout-bcce) }
. UDGTABLE#
  $BCCE,$0A,$0A Jump to one of #R$BD25, #R$BD36, #R$BD47, #R$BD25 at random.
N $BCD8 #UDGTABLE
. { #LAYOUT$D8,$BC,$07,$0B,$0D,$07,$05(layout-bcd8) }
. UDGTABLE#
  $BCD8,$03 Move the cursor left by #N$01 and down by #N$01 and store it as the
. base coordinates.
  $BCDB,$03 Process the nested layout at #R$BD25, then return to the base
. coordinates.
  $BCDE,$03 Move the cursor left by #N$04 and down by #N$03.
  $BCE1,$02 Set the current attribute to #COLOUR$46.
  $BCE3,$02 Draw tile #N($14), then move right by #N($01), taking the paper from
. the background.
  $BCE5,$02 Draw tile #N($15), then move right by #N($01), taking the paper from
. the background.
  $BCE7,$01 Load the stored coordinates and return.
N $BCE8 #UDGTABLE
. { #LAYOUT$E8,$BC,$05,$0B,$0E,$07,$05(layout-bce8) }
. UDGTABLE#
  $BCE8,$03 Move the cursor left by #N$01 and down by #N$02 and store it as the
. base coordinates.
  $BCEB,$03 Process the nested layout at #R$BD25, then return to the base
. coordinates.
  $BCEE,$03 Move the cursor left by #N$04 and down by #N$01.
  $BCF1,$03 Jump to the layout at #R$BCFD.
N $BCF4 #UDGTABLE
. { #LAYOUT$F4,$BC,$05,$0B,$0F,$06,$05(layout-bcf4) }
. UDGTABLE#
  $BCF4,$03 Move the cursor left by #N$02 and down by #N$03 and store it as the
. base coordinates.
  $BCF7,$03 Process the nested layout at #R$BD25, then return to the base
. coordinates.
  $BCFA,$03 Move the cursor left by #N$03.
N $BCFD #UDGTABLE
. { #LAYOUT$FD,$BC,$07,$10,$0C,$02,$02(layout-bcfd) }
. UDGTABLE#
  $BCFD,$02 Set the current attribute to #COLOUR$46.
  $BCFF,$02 Draw tile #N($16), then move right by #N($01), taking the paper from
. the background.
  $BD01,$02 Draw tile #N($17), then move left by #N$01 and down by #N($01),
. taking the paper from the background.
  $BD03,$02 Draw tile #N($18), then move right by #N($01), taking the paper from
. the background.
  $BD05,$02 Draw tile #N($19), then move right by #N($01), taking the paper from
. the background.
  $BD07,$01 Load the stored coordinates and return.
N $BD08 #UDGTABLE
. { #LAYOUT$08,$BD,$05,$0B,$0D,$06,$08(layout-bd08) }
. UDGTABLE#
  $BD08,$03 Move the cursor left by #N$02 and down by #N$04 and store it as the
. base coordinates.
  $BD0B,$03 Process the nested layout at #R$BD25, then return to the base
. coordinates.
  $BD0E,$03 Move the cursor left by #N$03 and up by #N$03.
  $BD11,$03 Draw tile #N$1D in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $BD14,$04 Set the next graphic index from a random list.
  $BD18,$03 Draw a random tile from the list at #R$BD14 in yellow ink on black
. paper (#N$06), then move left by #N$01 and down by #N($01), taking the paper
. from the background.
  $BD1B,$03 Draw tile #N$1C in yellow ink on black paper (#N$06), then move down
. by #N($01), taking the paper from the background.
  $BD1E,$03 Draw tile #N$1B in yellow ink on black paper (#N$06), then move down
. by #N($01), taking the paper from the background.
  $BD21,$03 Draw tile #N$1A in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $BD24,$01 Load the stored coordinates and return.
N $BD25 #UDGTABLE
. { #LAYOUT$25,$BD,$05,$0F,$0C,$04,$05(layout-bd25) }
. UDGTABLE#
  $BD25,$03 Process the nested layout at #R$BD58, then return to the base
. coordinates.
  $BD28,$03 Move the cursor down by #N$02.
  $BD2B,$02 Set the current attribute to #COLOUR$30.
  $BD2D,$02 Draw tile #N($0A), then move right by #N$01.
  $BD2F,$02 Draw tile #N($0B), then move left by #N$01 and down by #N$01.
  $BD31,$02 Draw tile #N($0C), then move right by #N$01.
  $BD33,$02 Draw tile #N($0D), then move right by #N$01.
  $BD35,$01 Load the stored coordinates and return.
N $BD36 #UDGTABLE
. { #LAYOUT$36,$BD,$05,$0F,$0C,$04,$05(layout-bd36) }
. UDGTABLE#
  $BD36,$03 Process the nested layout at #R$BD58, then return to the base
. coordinates.
  $BD39,$03 Move the cursor down by #N$02.
  $BD3C,$02 Set the current attribute to #COLOUR$30.
  $BD3E,$02 Draw tile #N($0E), then move right by #N$01.
  $BD40,$02 Draw tile #N($0F), then move left by #N$01 and down by #N$01.
  $BD42,$02 Draw tile #N($10), then move right by #N$01.
  $BD44,$02 Draw tile #N($11), then move right by #N$01.
  $BD46,$01 Load the stored coordinates and return.
N $BD47 #UDGTABLE
. { #LAYOUT$47,$BD,$05,$0F,$0C,$04,$05(layout-bd47) }
. UDGTABLE#
  $BD47,$03 Process the nested layout at #R$BD58, then return to the base
. coordinates.
  $BD4A,$03 Move the cursor down by #N$02.
  $BD4D,$02 Set the current attribute to #COLOUR$30.
  $BD4F,$02 Draw tile #N($0E), then move right by #N$01.
  $BD51,$02 Draw tile #N($0F), then move left by #N$01 and down by #N$01.
  $BD53,$02 Draw tile #N($12), then move right by #N$01.
  $BD55,$02 Draw tile #N($13), then move right by #N$01.
  $BD57,$01 Load the stored coordinates and return.
N $BD58 #UDGTABLE
. { #LAYOUT$58,$BD,$05,$0F,$0C,$04,$05(layout-bd58) }
. UDGTABLE#
  $BD58,$02 Set the graphic set to #R$F6F5(#N$07).
  $BD5A,$03 Draw tile #N$01 in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $BD5D,$03 Draw tile #N$01 in blue ink on black paper, mirrored (#N$81), then
. move left by #N$02 and down by #N($01), taking the paper from the background.
  $BD60,$03 Draw tile #N$03 in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $BD63,$03 Draw tile #N$08 in blue ink on yellow paper (#N$31), then move right
. by #N$01.
  $BD66,$03 Draw tile #N$09 in blue ink on yellow paper (#N$31), then move right
. by #N$01.
  $BD69,$03 Draw tile #N$03 in blue ink on black paper, mirrored (#N$81), then
. move left by #N$03 and down by #N($01), taking the paper from the background.
  $BD6C,$03 Draw tile #N$04 in yellow ink on black paper (#N$06), then move
. right by #N($03), taking the paper from the background.
  $BD6F,$03 Draw tile #N$04 in yellow ink on black paper, mirrored (#N$86), then
. move left by #N$03 and down by #N($01), taking the paper from the background.
  $BD72,$03 Draw tile #N$05 in yellow ink on black paper (#N$06), then move
. right by #N($03), taking the paper from the background.
  $BD75,$03 Draw tile #N$05 in yellow ink on black paper, mirrored (#N$86), then
. move left by #N$02 and down by #N($01), taking the paper from the background.
  $BD78,$03 Draw tile #N$06 in bright yellow ink on black paper (#N$46), then
. move right by #N($01), taking the paper from the background.
  $BD7B,$03 Draw tile #N$07 in bright yellow ink on black paper (#N$46), then
. move right by #N($01), taking the paper from the background.
  $BD7E,$03 Draw tile #N$02 in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $BD81,$01 Load the stored coordinates and return.

b $BD82 Simple State Data: Level 3
@ $BD82 label=SimpleStateData_LevelThree
D $BD82 Six bytes for each entity: the room, the depth, the address of the
. graphic layout, and the y- and x-coordinates.
  $BD82,$A2,$06
  $BE24,$01 Terminator.

b $BE25 Complex State Data: Level 3
@ $BE25 label=ComplexStateData_LevelThree
D $BE25 Twelve bytes for each entity: the room, the depth, the address of the
. graphic layout, the positions of the top, left, bottom and right edges, the
. type, two sets of flags, and then one byte for the direction (bits 0-3) and
. the sides that it can be touched from (bits 4-7). For a door, the first set of
. flags is the room that it leads to.
  $BE25,$0C Door at the back to room #N($08), in room #N$01 using the layout at
. #R$7CFF.
  $BE31,$0C Door at the back to room #N($03), in room #N$02 using the layout at
. #R$7CFF.
  $BE3D,$0C Fireplace in room #N($02), using the layout at #R$7B48.
  $BE49,$0C Door at the back to room #N($06), in room #N$07 using the layout at
. #R$7CFF.
  $BE55,$0C Door at the back to room #N($04), in room #N$03 using the layout at
. #R$7CFF.
  $BE61,$0C Door at the back to room #N($05), in room #N$04 using the layout at
. #R$7CFF.
  $BE6D,$0C Door at the back to room #N($07), in room #N$08 using the layout at
. #R$7CFF.
  $BE79,$0C Door at the back to room #N($0A), in room #N$09 using the layout at
. #R$7CFF.
@ $BE85 label=StateData_Cook
  $BE85,$0C Cook in room #N($0C), using the layout at #R$C5D3.
  $BE91,$0C Scenery in room #N($0C), using the layout at #R$C7D4.
  $BE9D,$0C Scenery in room #N($0C), using the layout at #R$C82B.
  $BEA9,$0C Scenery in room #N($0B), using the layout at #R$C3D6.
@ $BEB5 label=StateData_Queen
  $BEB5,$0C The Queen in room #N($0B), using the layout at #R$C22D.
@ $BEC1 label=StateData_LeftHandCurtain
  $BEC1,$0C Left-hand curtain in room #N($0B), using the layout at #R$C344.
@ $BECD label=StateData_RightHandCurtain
  $BECD,$0C Right-hand curtain in room #N($0B), using the layout at #R$C37F.
  $BED9,$0C Scenery in room #N($0B), using the layout at #R$C3C0.
  $BEE5,$0C Scenery in room #N($0B), using the layout at #R$C330.
  $BEF1,$0C Scenery in room #N($0B), using the layout at #R$C330.
  $BEFD,$0C Guard in room #N($01), using the layout at #R$A9E8.
  $BF09,$0C Flunky in room #N($01), using the layout at #R$71B8.
@ $BF15 label=StateData_FirstCorgi
  $BF15,$0C First corgi in room #N($08), using the layout at #R$CBF5.
@ $BF21 label=StateData_SecondCorgi
  $BF21,$0C Second corgi in room #N($04), using the layout at #R$CBF5.
  $BF2D,$0C Clock that shows the time left in room #N($09), using the layout at
. #R$79C6.
  $BF39,$0C Matches, using the layout at #R$79DC.
@ $BF45 label=StateData_AutographBook_LevelThree
  $BF45,$0C Autograph book, using the layout at #R$79D3.
@ $BF51 label=StateData_Meat
  $BF51,$0C Meat in room #N($0C), using the layout at #R$C0D7.
  $BF5D,$0C Mark of the cook's blow in room #N($0C), using the layout at
. #R$7F50.
  $BF69,$0C Door at the front back to room #N$04 of level #N($01), in room #N$01
. using the layout at #R$7CFF.
  $BF75,$0C Door at the front to room #N($02), in room #N$03 using the layout at
. #R$7CFF.
  $BF81,$0C Door at the front to room #N($03), in room #N$04 using the layout at
. #R$7CFF.
  $BF8D,$0C Door at the front to room #N($04), in room #N$05 using the layout at
. #R$7CFF.
  $BF99,$0C Door at the front to room #N($07), in room #N$06 using the layout at
. #R$7CFF.
  $BFA5,$0C Door at the front to room #N($08), in room #N$07 using the layout at
. #R$7CFF.
  $BFB1,$0C Door at the front to room #N($01), in room #N$08 using the layout at
. #R$7CFF.
  $BFBD,$0C Door at the front to room #N($09), in room #N$0A using the layout at
. #R$7CFF.
  $BFC9,$0C Open autograph book, using the layout at #R$84F0.
  $BFD5,$01 Terminator.

b $BFD6 Room Data: Level 3
@ $BFD6 label=RoomData_Level3
D $BFD6 Five bytes for each room, copied to #R$6D9F by #R$9394: the
. number of depth levels, then the left, right, top and bottom edges of
. the room in character cells. Each picture is drawn by the game's own
. routines: #R$89A2, #R$9394, #R$93CA, #R$9374, #R$9836 and #R$94A5.
N $BFD6 #UDGTABLE { #ROOM$03,$00(level-3-room-00) } UDGTABLE#
  $BFD6,$05 Room #N$00 (the open book).
N $BFDB #UDGTABLE { #ROOM$03,$01(level-3-room-01) } UDGTABLE#
  $BFDB,$05 Room #N$01.
N $BFE0 #UDGTABLE { #ROOM$03,$02(level-3-room-02) } UDGTABLE#
  $BFE0,$05 Room #N$02.
N $BFE5 #UDGTABLE { #ROOM$03,$03(level-3-room-03) } UDGTABLE#
  $BFE5,$05 Room #N$03.
N $BFEA #UDGTABLE { #ROOM$03,$04(level-3-room-04) } UDGTABLE#
  $BFEA,$05 Room #N$04.
N $BFEF #UDGTABLE { #ROOM$03,$05(level-3-room-05) } UDGTABLE#
  $BFEF,$05 Room #N$05.
N $BFF4 #UDGTABLE { #ROOM$03,$06(level-3-room-06) } UDGTABLE#
  $BFF4,$05 Room #N$06.
N $BFF9 #UDGTABLE { #ROOM$03,$07(level-3-room-07) } UDGTABLE#
  $BFF9,$05 Room #N$07.
N $BFFE #UDGTABLE { #ROOM$03,$08(level-3-room-08) } UDGTABLE#
  $BFFE,$05 Room #N$08.
N $C003 #UDGTABLE { #ROOM$03,$09(level-3-room-09) } UDGTABLE#
  $C003,$05 Room #N$09.
N $C008 #UDGTABLE { #ROOM$03,$0A(level-3-room-10) } UDGTABLE#
  $C008,$05 Room #N$0A.
N $C00D #UDGTABLE { #ROOM$03,$0B(level-3-room-11) } UDGTABLE#
  $C00D,$05 Room #N$0B.
N $C012 #UDGTABLE { #ROOM$03,$0C(level-3-room-12) } UDGTABLE#
  $C012,$05 Room #N$0C.

b $C017 Connected Rooms: Level 3
@ $C017 label=ConnectedRooms_LevelThree
D $C017 Pairs of rooms that are next to each other, and then pairs that are
. joined by a door.
  $C017,$0C,$02 Rooms on the left and the right.
  $C023,$10,$02 Rooms with the door at the back and the front.

b $C033 Graphic Layout: Portraits
@ $C033 label=GraphicLayout_Portraits
D $C033 Framed portraits: a blue creature with moving eyes, a skull and Andrew.
N $C033 #UDGTABLE
. { #LAYOUT$33,$C0,$05,$10,$0C,$06,$08(layout-c033) }
. UDGTABLE#
  $C033,$03 Process the nested layout at #R$7AAF, then return to the base
. coordinates.
  $C036,$02 Set the graphic set to #R$EE4D(#N$05).
  $C038,$03 Move the cursor right by #N$01 and down by #N$03.
  $C03B,$02 Set the current attribute to #COLOUR$41.
  $C03D,$02 Draw tile #N($A8), then move right by #N($01), taking the paper from
. the background.
  $C03F,$02 Set the current attribute to #COLOUR$08.
  $C041,$02 Draw tile #N($A9), then move right by #N$01.
  $C043,$02 Draw tile #N($AA), then move left by #N$01 and down by #N$01.
  $C045,$02 Set the current attribute to #COLOUR$41.
  $C047,$02 Draw tile #N($AB), then move left by #N$01 and down by #N($01),
. taking the paper from the background.
  $C049,$02 Draw tile #N($AC), then move right by #N($01), taking the paper from
. the background.
  $C04B,$02 Draw tile #N($AD), then move left by #N$01 and down by #N($01),
. taking the paper from the background.
  $C04D,$02 Draw tile #N($AE), then move right by #N($01), taking the paper from
. the background.
  $C04F,$02 Draw tile #N($AF), then move right by #N($01), taking the paper from
. the background.
  $C051,$02 Clear the current attribute (#N$00).
  $C053,$03 Move the cursor right by #N$01 and up by #N$03.
  $C056,$03 Draw tile #N$A8 in bright blue ink on black paper, mirrored (#N$C1),
. then move left by #N$03 and down by #N($01), taking the paper from the
. background.
  $C059,$03 Draw tile #N$00 in blue ink on blue paper (#N$09), then move right
. by #N$02.
  $C05C,$02 Start a loop of count #N$03.
  $C05E,$03 Draw tile #N$00 in blue ink on blue paper (#N$09), then move right
. by #N$01.
  $C061,$03 Draw tile #N$00 in blue ink on blue paper (#N$09), then move left by
. #N$01 and down by #N$01.
  $C064,$01 End the current loop.
  $C065,$03 Move the cursor left by #N$01 and up by #N$05.
  $C068,$0B,$0B Jump to a time-weighted random layout address (#R$C073,
. #R$C07A).
N $C073 #UDGTABLE
. { #LAYOUT$73,$C0,$05,$10,$0C,$02,$01(layout-c073) }
. UDGTABLE#
  $C073,$03 Draw tile #N$A7 in white ink on black paper (#N$07), then move right
. by #N($01), taking the paper from the background.
  $C076,$03 Draw tile #N$A7 in white ink on black paper (#N$07), then move right
. by #N($01), taking the paper from the background.
  $C079,$01 Load the stored coordinates and return.
N $C07A #UDGTABLE
. { #LAYOUT$7A,$C0,$05,$10,$0C,$02,$01(layout-c07a) }
. UDGTABLE#
  $C07A,$03 Draw tile #N$A7 in white ink on black paper, mirrored (#N$87), then
. move right by #N($01), taking the paper from the background.
  $C07D,$03 Draw tile #N$A7 in white ink on black paper, mirrored (#N$87), then
. move right by #N($01), taking the paper from the background.
  $C080,$01 Load the stored coordinates and return.
N $C081 #UDGTABLE
. { #LAYOUT$81,$C0,$05,$10,$0C,$06,$08(layout-c081) }
. UDGTABLE#
  $C081,$03 Process the nested layout at #R$7AAF, then return to the base
. coordinates.
  $C084,$03 Move the cursor right by #N$02 and down by #N$02.
  $C087,$02 Set the current attribute to #COLOUR$07.
  $C089,$02 Draw tile #N($9F), then move right by #N($01), taking the paper from
. the background.
  $C08B,$02 Draw tile #N($A0), then move left by #N$01 and down by #N($01),
. taking the paper from the background.
  $C08D,$02 Draw tile #N($A1), then move right by #N($01), taking the paper from
. the background.
  $C08F,$02 Draw tile #N($A2), then move left by #N$01 and down by #N($01),
. taking the paper from the background.
  $C091,$02 Draw tile #N($A3), then move right by #N($01), taking the paper from
. the background.
  $C093,$02 Draw tile #N($A4), then move left by #N$01 and down by #N($01),
. taking the paper from the background.
  $C095,$02 Draw tile #N($A5), then move right by #N($01), taking the paper from
. the background.
  $C097,$02 Draw tile #N($A6), then move right by #N($01), taking the paper from
. the background.
  $C099,$01 Load the stored coordinates and return.
N $C09A #UDGTABLE
. { #LAYOUT$9A,$C0,$05,$10,$0C,$06,$08(layout-c09a) }
. UDGTABLE#
  $C09A,$03 Process the nested layout at #R$7AAF, then return to the base
. coordinates.
  $C09D,$03 Move the cursor right by #N$02 and down by #N$02.
  $C0A0,$02 Set the graphic set to #R$F6F5(#N$07).
  $C0A2,$03 Draw tile #N$01 in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $C0A5,$03 Draw tile #N$01 in blue ink on black paper, mirrored (#N$81), then
. move left by #N$02 and down by #N($01), taking the paper from the background.
  $C0A8,$03 Draw tile #N$03 in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $C0AB,$03 Draw tile #N$08 in blue ink on yellow paper (#N$31), then move right
. by #N$01.
  $C0AE,$03 Draw tile #N$09 in blue ink on yellow paper (#N$31), then move right
. by #N$01.
  $C0B1,$03 Draw tile #N$03 in blue ink on black paper, mirrored (#N$81), then
. move left by #N$03 and down by #N($01), taking the paper from the background.
  $C0B4,$03 Draw tile #N$04 in yellow ink on black paper (#N$06), then move
. right by #N($03), taking the paper from the background.
  $C0B7,$03 Draw tile #N$04 in yellow ink on black paper, mirrored (#N$86), then
. move left by #N$03 and down by #N($01), taking the paper from the background.
  $C0BA,$03 Draw tile #N$05 in yellow ink on black paper (#N$06), then move
. right by #N($03), taking the paper from the background.
  $C0BD,$03 Draw tile #N$05 in yellow ink on black paper, mirrored (#N$86), then
. move left by #N$02 and down by #N($01), taking the paper from the background.
  $C0C0,$03 Draw tile #N$06 in bright yellow ink on black paper (#N$46), then
. move right by #N($01), taking the paper from the background.
  $C0C3,$03 Draw tile #N$07 in bright yellow ink on black paper (#N$46), then
. move right by #N($01), taking the paper from the background.
  $C0C6,$03 Draw tile #N$02 in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $C0C9,$03 Move the cursor left by #N$03 and up by #N$02.
  $C0CC,$02 Set the current attribute to #COLOUR$30.
  $C0CE,$02 Draw tile #N($0A), then move right by #N$01.
  $C0D0,$02 Draw tile #N($0B), then move left by #N$01 and down by #N$01.
  $C0D2,$02 Draw tile #N($0C), then move right by #N$01.
  $C0D4,$02 Draw tile #N($0D), then move right by #N$01.
  $C0D6,$01 Load the stored coordinates and return.
N $C0D7 #UDGTABLE
. { #LAYOUT$D7,$C0,$05,$10,$0C,$02,$01(layout-c0d7) }
. UDGTABLE#
  $C0D7,$02 Set the graphic set to #R$F44D(#N$06).
  $C0D9,$03 Draw tile #N$2F in red ink on black paper (#N$02), then move right
. by #N($01), taking the paper from the background.
  $C0DC,$03 Draw tile #N$2F in red ink on black paper, mirrored (#N$82), then
. move right by #N($01), taking the paper from the background.
  $C0DF,$01 Load the stored coordinates and return.

g $C0E0 Script Position: Queen
@ $C0E0 label=ScriptPosition_Queen
D $C0E0 The next word of the Queen's script to process.
W $C0E0,$02

b $C0E2 Script Data: Queen
@ $C0E2 label=ScriptData_Queen
D $C0E2 The Queen, who asks for her corgis. See #R$9C2C for the instructions.
N $C0E2 Speak to Flunky.
W $C0E2,$02 Set the busy flag.
W $C0E4,$04,$04 Start a loop with #N$0A repeats.
W $C0E8,$02 Show the layout at #R$C240.
W $C0EA,$02 End the loop.
W $C0EC,$04,$04 Jump to #R$C11C.
N $C0F0 Close the curtains, because Flunky has moved away or turned his back.
W $C0F0,$02 Set the busy flag.
W $C0F2,$04,$04 Start a loop with #N$04 repeats.
W $C0F6,$02 Close the curtains a little.
W $C0F8,$02 Show the layout at #R$C22D.
W $C0FA,$02 End the loop.
W $C0FC,$04,$04 Start a loop with #N$14 repeats.
W $C100,$02 Show the layout at #R$C22D.
W $C102,$02 End the loop.
W $C104,$04,$04 Jump to #R$C11C.
N $C108 Open the curtains, because Flunky is standing in front of the throne.
W $C108,$02 Set the busy flag.
W $C10A,$04,$04 Start a loop with #N$04 repeats.
W $C10E,$02 Open the curtains a little.
W $C110,$02 Show the layout at #R$C22D.
W $C112,$02 End the loop.
W $C114,$04,$04 Start a loop with #N$14 repeats.
W $C118,$02 Show the layout at #R$C22D.
W $C11A,$02 End the loop.
N $C11C Wait.
W $C11C,$02 Clear the busy flag.
W $C11E,$02 Decide whether to react.
W $C120,$02 Show the layout at #R$C22D.
W $C122,$04,$04 Jump to #R$C11C.

c $C126 Run Script: Queen
@ $C126 label=Run_Script_Queen
D $C126 Processes the script up to the next layout, using the position at
. #R$C0E0.
  $C126,$04 Point #REGix at #R$BEB5.
  $C12A,$06 Continue from the position at #R$C0E0.
  $C130,$03 Call #R$C13A.
  $C133,$06 Save the new position at #R$C0E0.
  $C139,$01 Return.
@ $C13A label=Run_Script_Queen_Next
  $C13A,$03 Jump to #R$9CCE.

c $C13D Update Queen
@ $C13D label=Script_UpdateQueen
D $C13D Script instruction #N$37: lets the Queen react to Flunky. The curtains
. only open while he stands before her, and she asks for her corgis when he
. first arrives. She signs the book once they are both with her and the book is
. on the floor in front of the throne.
  $C13D,$07 Jump to #R$9CCE if the Queen is busy.
  $C144,$04 Point #REGiy at Flunky.
  $C148,$06 Jump to #R$C154 unless bit 1 of *#REGix+#N$0A is set.
  $C14E,$03 Call #R$C1B6.
  $C151,$03 Jump to #R$9CCE.
N $C154 Flunky has to stand in front of the throne.
@ $C154 label=Script_UpdateQueen_TestFlunky
  $C154,$09 Jump to #R$C1B0 if Flunky isn't in the same room.
  $C15D,$08 Jump to #R$C1B0 if he is to the left of the throne.
  $C165,$05 Jump to #R$C1B0 if he is to the right of the throne.
  $C16A,$06 Jump to #R$C192 if she has already asked for her corgis.
  $C170,$03 Call #R$C1B6.
  $C173,$07 Close the curtains using #R$C1C6 if Flunky isn't facing her.
  $C17A,$06 Start the timer with #N$03E9 using #R$9279.
  $C180,$03 Close the curtains using #R$C1C6 if another task has already been
. started.
  $C183,$04 Show that she has asked for her corgis.
  $C187,$05 Print message #N$09 ("Flunky get my doggies") using #R$C1F3.
  $C18C,$06 Switch to the script at #R$C0E2.
N $C192 The Queen has asked for her corgis, so see whether they are both here.
@ $C192 label=Script_UpdateQueen_TestCorgis
  $C192,$07 Jump to #R$C1B0 if the first corgi isn't in room #N$0B.
  $C199,$07 Jump to #R$C1B0 if the second corgi isn't in room #N$0B.
  $C1A0,$03 Call #R$C1B6.
  $C1A3,$03 Call #R$C1D6.
  $C1A6,$02 Jump to #R$C1B0 if the book isn't in front of the throne.
  $C1A8,$08 Sign autograph #N$05 using #R$8003.
N $C1B0 The Queen has nobody to see, so the curtains close.
@ $C1B0 label=Script_UpdateQueen_Hide
  $C1B0,$03 Call #R$C1C6.
  $C1B3,$03 Jump to #R$9CCE.

c $C1B6 Show Queen
@ $C1B6 label=Show_Queen
D $C1B6 Returns if the curtains are already open. Otherwise they open, and the
. rest of the calling routine is abandoned.
R $C1B6 IX Address of the Queen's state data
  $C1B6,$05 Return if the curtains are already open.
  $C1BB,$04 Show that the curtains are open.
  $C1BF,$01 Discard the return address.
  $C1C0,$06 Switch to the script at #R$C108.

c $C1C6 Hide Queen
@ $C1C6 label=Hide_Queen
D $C1C6 Returns if the curtains are already closed. Otherwise they close, and
. the rest of the calling routine is abandoned.
R $C1C6 IX Address of the Queen's state data
  $C1C6,$05 Return if the curtains are already closed.
  $C1CB,$04 Show that the curtains are closed.
  $C1CF,$01 Discard the return address.
  $C1D0,$06 Switch to the script at #R$C0F0.

c $C1D6 Test Book At Throne
@ $C1D6 label=Test_BookAtThrone
D $C1D6 Checks whether Flunky has put the autograph book on the floor in front
. of the throne.
R $C1D6 O:F Zero flag set if the book is there
  $C1D6,$04 Point #REGiy at #R$BF45.
  $C1DA,$05 Return if Flunky is still carrying it.
  $C1DF,$06 Return if it isn't at depth #N$04.
  $C1E5,$06 Return if it is too far to the left.
  $C1EB,$06 Return if it is too far to the right.
  $C1F1,$01 Set the zero flag to show that the book is there.
  $C1F2,$01 Return.

c $C1F3 Print Queen's Message
@ $C1F3 label=Print_QueensMessage
D $C1F3 Prints a message at the bottom of the screen.
R $C1F3 B Message to print
  $C1F3,$01 Stash the script pointer on the stack.
  $C1F4,$09 Print the message at #N$5AC0 (attribute buffer) using #R$DA88.
  $C1FD,$01 Restore the script pointer from the stack.
  $C1FE,$01 Return.

c $C1FF Close Curtains
@ $C1FF label=Script_CloseCurtains
D $C1FF Script instruction #N$38: moves the two curtains around the throne
. together by one character each.
  $C1FF,$0A Move the left-hand curtain right by one character.
  $C209,$0A Move the right-hand curtain left by one character.
  $C213,$03 Jump to #R$9CCE.

c $C216 Open Curtains
@ $C216 label=Script_OpenCurtains
D $C216 Script instruction #N$39: moves the two curtains around the throne apart
. by one character each.
  $C216,$0A Move the left-hand curtain left by one character.
  $C220,$0A Move the right-hand curtain right by one character.
  $C22A,$03 Jump to #R$9CCE.

b $C22D Graphic Layout: Queen
@ $C22D label=GraphicLayout_Queen
D $C22D The Queen on her throne, with nested layouts for her mouth and eyes. She
. signs the book at #R$8352.
N $C22D #UDGTABLE
. { #LAYOUT$2D,$C2,$05,$0C,$06,$08,$0D,$00,$06,$0E(layout-c22d) }
. UDGTABLE#
  $C22D,$03 Process the nested layout at #R$C268, then return to the base
. coordinates.
  $C230,$03 Move the cursor right by #N$01 and down by #N$05.
N $C233 #UDGTABLE
. { #LAYOUT$33,$C2,$07,$10,$0C,$02,$02(layout-c233) }
. UDGTABLE#
  $C233,$03 Draw tile #N$65 in black ink on yellow paper (#N$30), then move
. right by #N$01.
  $C236,$03 Draw tile #N$65 in black ink on yellow paper, mirrored (#N$B0), then
. move left by #N$01 and down by #N$01.
  $C239,$03 Draw tile #N$66 in black ink on yellow paper (#N$30), then move
. right by #N$01.
  $C23C,$03 Draw tile #N$66 in black ink on yellow paper, mirrored (#N$B0), then
. move right by #N$01.
  $C23F,$01 Load the stored coordinates and return.
N $C240 #UDGTABLE
. { #LAYOUT$40,$C2,$07,$0C,$06,$08,$0D,$00,$06,$0E(layout-c240) }
. UDGTABLE#
  $C240,$03 Process the nested layout at #R$C268, then return to the base
. coordinates.
  $C243,$03 Move the cursor right by #N$01 and down by #N$05.
  $C246,$08 Jump to one of #R$C233, #R$C24E, #R$C25B at random.
N $C24E #UDGTABLE
. { #LAYOUT$4E,$C2,$07,$10,$0C,$02,$02(layout-c24e) }
. UDGTABLE#
  $C24E,$03 Draw tile #N$67 in black ink on yellow paper (#N$30), then move
. right by #N$01.
  $C251,$03 Draw tile #N$67 in black ink on yellow paper, mirrored (#N$B0), then
. move left by #N$01 and down by #N$01.
  $C254,$03 Draw tile #N$68 in black ink on yellow paper (#N$30), then move
. right by #N$01.
  $C257,$03 Draw tile #N$68 in black ink on yellow paper, mirrored (#N$B0), then
. move right by #N$01.
  $C25A,$01 Load the stored coordinates and return.
N $C25B #UDGTABLE
. { #LAYOUT$5B,$C2,$07,$10,$0C,$02,$02(layout-c25b) }
. UDGTABLE#
  $C25B,$03 Draw tile #N$63 in black ink on yellow paper (#N$30), then move
. right by #N$01.
  $C25E,$03 Draw tile #N$63 in black ink on yellow paper, mirrored (#N$B0), then
. move left by #N$01 and down by #N$01.
  $C261,$03 Draw tile #N$64 in black ink on yellow paper (#N$30), then move
. right by #N$01.
  $C264,$03 Draw tile #N$64 in black ink on yellow paper, mirrored (#N$B0), then
. move right by #N$01.
  $C267,$01 Load the stored coordinates and return.
N $C268 #UDGTABLE
. { #LAYOUT$68,$C2,$05,$0C,$06,$08,$0D,$00,$06,$0E(layout-c268) }
. UDGTABLE#
  $C268,$02 Set the graphic set to #R$F6F5(#N$07).
  $C26A,$03 Process the nested layout at #R$C319, then return to the base
. coordinates.
  $C26D,$03 Move the cursor right by #N$01.
  $C270,$03 Draw tile #N$53 in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $C273,$03 Draw tile #N$53 in yellow ink on black paper, mirrored (#N$86), then
. move left by #N$02 and down by #N($01), taking the paper from the background.
  $C276,$03 Draw tile #N$54 in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $C279,$03 Draw tile #N$55 in yellow ink on magenta paper (#N$1E), then move
. right by #N$01.
  $C27C,$03 Draw tile #N$55 in yellow ink on magenta paper, mirrored (#N$9E),
. then move right by #N$01.
  $C27F,$03 Draw tile #N$54 in yellow ink on black paper, mirrored (#N$86), then
. move left by #N$03 and down by #N($01), taking the paper from the background.
  $C282,$03 Draw tile #N$56 in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $C285,$03 Draw tile #N$57 in yellow ink on magenta paper (#N$1E), then move
. right by #N$01.
  $C288,$03 Draw tile #N$57 in yellow ink on magenta paper, mirrored (#N$9E),
. then move right by #N$01.
  $C28B,$03 Draw tile #N$56 in yellow ink on black paper, mirrored (#N$86), then
. move left by #N$03 and down by #N($01), taking the paper from the background.
  $C28E,$03 Draw tile #N$58 in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $C291,$03 Draw tile #N$59 in blue ink on yellow paper (#N$31), then move right
. by #N$01.
  $C294,$03 Draw tile #N$59 in blue ink on yellow paper, mirrored (#N$B1), then
. move right by #N$01.
  $C297,$03 Draw tile #N$58 in blue ink on black paper, mirrored (#N$81), then
. move left by #N$03 and down by #N($01), taking the paper from the background.
  $C29A,$03 Draw tile #N$5A in blue ink on black paper (#N$01), then move right
. by #N($03), taking the paper from the background.
  $C29D,$03 Draw tile #N$5A in blue ink on black paper, mirrored (#N$81), then
. move left by #N$03 and down by #N($01), taking the paper from the background.
  $C2A0,$03 Draw tile #N$5B in yellow ink on black paper (#N$06), then move
. right by #N($03), taking the paper from the background.
  $C2A3,$03 Draw tile #N$5B in yellow ink on black paper, mirrored (#N$86), then
. move left by #N$03 and down by #N($01), taking the paper from the background.
  $C2A6,$03 Draw tile #N$5C in yellow ink on black paper (#N$06), then move
. right by #N($03), taking the paper from the background.
  $C2A9,$03 Draw tile #N$5C in yellow ink on black paper, mirrored (#N$86), then
. move left by #N$03 and down by #N($01), taking the paper from the background.
  $C2AC,$03 Draw tile #N$5D in bright green ink on black paper (#N$44), then
. move right by #N($01), taking the paper from the background.
  $C2AF,$03 Draw tile #N$5E in yellow ink on green paper (#N$26), then move
. right by #N$01.
  $C2B2,$03 Draw tile #N$5E in yellow ink on green paper, mirrored (#N$A6), then
. move right by #N$01.
  $C2B5,$03 Draw tile #N$5D in bright green ink on black paper, mirrored
. (#N$C4), then move left by #N$04 and down by #N($01), taking the paper from
. the background.
  $C2B8,$03 Draw tile #N$69 in green ink on black paper (#N$04), then move right
. by #N($01), taking the paper from the background.
  $C2BB,$03 Draw tile #N$6A in bright green ink on black paper (#N$44), then
. move right by #N($01), taking the paper from the background.
  $C2BE,$03 Draw tile #N$6B in bright green ink on yellow paper (#N$74), then
. move right by #N$01.
  $C2C1,$03 Draw tile #N$6B in bright green ink on yellow paper, mirrored
. (#N$F4), then move right by #N$01.
  $C2C4,$03 Draw tile #N$6A in bright green ink on black paper, mirrored
. (#N$C4), then move right by #N($01), taking the paper from the background.
  $C2C7,$03 Draw tile #N$69 in green ink on black paper, mirrored (#N$84), then
. move left by #N$05 and down by #N($01), taking the paper from the background.
  $C2CA,$03 Draw tile #N$6C in bright red ink on black paper (#N$42), then move
. right by #N($01), taking the paper from the background.
  $C2CD,$03 Draw tile #N$6D in green ink on black paper (#N$04), then move right
. by #N($01), taking the paper from the background.
  $C2D0,$03 Draw tile #N$6E in bright green ink on black paper (#N$44), then
. move right by #N($01), taking the paper from the background.
  $C2D3,$03 Draw tile #N$6E in bright green ink on black paper, mirrored
. (#N$C4), then move right by #N($01), taking the paper from the background.
  $C2D6,$03 Draw tile #N$6D in green ink on black paper, mirrored (#N$84), then
. move right by #N($01), taking the paper from the background.
  $C2D9,$03 Draw tile #N$6C in bright red ink on black paper (#N$42), then move
. left by #N$05 and down by #N($01), taking the paper from the background.
  $C2DC,$03 Draw tile #N$6F in bright red ink on black paper (#N$42), then move
. right by #N($01), taking the paper from the background.
  $C2DF,$03 Draw tile #N$70 in green ink on black paper (#N$04), then move right
. by #N($01), taking the paper from the background.
  $C2E2,$03 Draw tile #N$00 in green ink on green paper (#N$24), then move right
. by #N$01.
  $C2E5,$03 Draw tile #N$00 in green ink on green paper (#N$24), then move right
. by #N$01.
  $C2E8,$03 Draw tile #N$70 in green ink on black paper, mirrored (#N$84), then
. move right by #N($01), taking the paper from the background.
  $C2EB,$03 Draw tile #N$6F in bright red ink on black paper, mirrored (#N$C2),
. then move left by #N$05 and down by #N($01), taking the paper from the
. background.
  $C2EE,$03 Draw tile #N$6F in bright red ink on black paper (#N$42), then move
. right by #N($01), taking the paper from the background.
  $C2F1,$03 Draw tile #N$71 in green ink on black paper (#N$04), then move right
. by #N($01), taking the paper from the background.
  $C2F4,$03 Draw tile #N$00 in green ink on green paper (#N$24), then move right
. by #N$01.
  $C2F7,$03 Draw tile #N$00 in green ink on green paper (#N$24), then move right
. by #N$01.
  $C2FA,$03 Draw tile #N$71 in green ink on black paper, mirrored (#N$84), then
. move right by #N($01), taking the paper from the background.
  $C2FD,$03 Draw tile #N$6F in bright red ink on black paper, mirrored (#N$C2),
. then move left by #N$06 and down by #N($01), taking the paper from the
. background.
  $C300,$03 Draw tile #N$72 in black ink on yellow paper (#N$30), then move
. right by #N$01.
  $C303,$03 Draw tile #N$73 in black ink on yellow paper (#N$30), then move
. right by #N$01.
  $C306,$03 Draw tile #N$74 in black ink on yellow paper (#N$30), then move
. right by #N$01.
  $C309,$03 Draw tile #N$75 in cyan ink on black paper (#N$05), then move right
. by #N($01), taking the paper from the background.
  $C30C,$03 Draw tile #N$75 in cyan ink on black paper (#N$05), then move right
. by #N($01), taking the paper from the background.
  $C30F,$03 Draw tile #N$72 in black ink on yellow paper (#N$30), then move
. right by #N$01.
  $C312,$03 Draw tile #N$73 in black ink on yellow paper (#N$30), then move
. right by #N$01.
  $C315,$03 Draw tile #N$74 in black ink on yellow paper (#N$30), then move
. right by #N$01.
  $C318,$01 Load the stored coordinates and return.
N $C319 #UDGTABLE
. { #LAYOUT$19,$C3,$07,$11,$10,$02,$01(layout-c319) }
. UDGTABLE#
  $C319,$03 Move the cursor right by #N$01 and down by #N$04.
  $C31C,$06 Jump to one of #R$C322, #R$C329 at random.
N $C322 #UDGTABLE
. { #LAYOUT$22,$C3,$07,$10,$0C,$02,$01(layout-c322) }
. UDGTABLE#
  $C322,$03 Draw tile #N$5F in black ink on yellow paper (#N$30), then move
. right by #N$01.
  $C325,$03 Draw tile #N$60 in black ink on yellow paper (#N$30), then move
. right by #N$01.
  $C328,$01 Load the stored coordinates and return.
N $C329 #UDGTABLE
. { #LAYOUT$29,$C3,$07,$10,$0C,$02,$01(layout-c329) }
. UDGTABLE#
  $C329,$03 Draw tile #N$61 in black ink on yellow paper (#N$30), then move
. right by #N$01.
  $C32C,$03 Draw tile #N$62 in black ink on yellow paper (#N$30), then move
. right by #N$01.
  $C32F,$01 Load the stored coordinates and return.

b $C330 Graphic Layout: Throne Room
@ $C330 label=GraphicLayout_ThroneRoom
D $C330 The twisted column, the curtains and the steps around the throne.
N $C330 #UDGTABLE
. { #LAYOUT$30,$C3,$05,$0F,$03,$03,$12,$00,$03,$0F(layout-c330) }
. UDGTABLE#
  $C330,$02 Set the graphic set to #R$EE4D(#N$05).
  $C332,$02 Set the current attribute to #COLOUR$06.
  $C334,$02 Start a loop of count #N$11.
  $C336,$02 Draw tile #N($4E), then move right by #N($01), keeping black paper.
  $C338,$02 Draw tile #N($4F), then move right by #N($01), keeping black paper.
  $C33A,$02 Draw tile #N($50), then move left by #N$02 and down by #N($01),
. keeping black paper.
  $C33C,$01 End the current loop.
  $C33D,$02 Draw tile #N($01), then move right by #N($01), keeping black paper.
  $C33F,$02 Draw tile #N($02), then move right by #N($01), keeping black paper.
  $C341,$02 Draw tile #N($74), then move right by #N($01), keeping black paper.
  $C343,$01 Load the stored coordinates and return.
N $C344 #UDGTABLE
. { #LAYOUT$44,$C3,$05,$0C,$06,$08,$11,$00,$06,$0C(layout-c344) }
. UDGTABLE#
  $C344,$02 Set the graphic set to #R$EE4D(#N$05).
  $C346,$02 Set the current attribute to #COLOUR$72.
  $C348,$02 Start a loop of count #N$0D.
  $C34A,$02 Draw tile #N($8D), then move right by #N$01.
  $C34C,$02 Draw tile #N($8D), then move right by #N$01.
  $C34E,$02 Draw tile #N($8D), then move right by #N$01.
  $C350,$02 Draw tile #N($8D), then move right by #N$01.
  $C352,$02 Draw tile #N($8D), then move right by #N$01.
  $C354,$02 Draw tile #N($8D), then move right by #N$01.
  $C356,$02 Draw tile #N($8D), then move right by #N$01.
  $C358,$02 Draw tile #N($8D), then move right by #N$01.
  $C35A,$03 Move the cursor left by #N$08 and down by #N$01.
  $C35D,$01 End the current loop.
  $C35E,$02 Start a loop of count #N$07.
  $C360,$02 Draw tile #N($8D), then move right by #N$01.
  $C362,$01 End the current loop.
  $C363,$02 Draw tile #N($8E), then move left by #N$07 and down by #N$01.
  $C365,$02 Start a loop of count #N$06.
  $C367,$02 Draw tile #N($8D), then move right by #N$01.
  $C369,$01 End the current loop.
  $C36A,$02 Draw tile #N($8E), then move right by #N$01.
  $C36C,$02 Draw tile #N($8F), then move left by #N$07 and down by #N$01.
  $C36E,$02 Start a loop of count #N$05.
  $C370,$02 Draw tile #N($8D), then move right by #N$01.
  $C372,$01 End the current loop.
  $C373,$02 Draw tile #N($8E), then move right by #N$01.
  $C375,$02 Draw tile #N($8F), then move left by #N$06 and down by #N$01.
  $C377,$02 Start a loop of count #N$05.
  $C379,$02 Draw tile #N($8E), then move right by #N$01.
  $C37B,$01 End the current loop.
  $C37C,$02 Draw tile #N($8F), then move right by #N$01.
  $C37E,$01 Load the stored coordinates and return.
N $C37F #UDGTABLE
. { #LAYOUT$7F,$C3,$05,$0C,$06,$08,$11,$00,$06,$0C(layout-c37f) }
. UDGTABLE#
  $C37F,$02 Set the graphic set to #R$EE4D(#N$05).
  $C381,$02 Set the current attribute to bright red ink on yellow paper,
. mirrored (#N$F2).
  $C383,$02 Start a loop of count #N$0D.
  $C385,$02 Draw tile #N($8D), then move right by #N$01.
  $C387,$02 Draw tile #N($8D), then move right by #N$01.
  $C389,$02 Draw tile #N($8D), then move right by #N$01.
  $C38B,$02 Draw tile #N($8D), then move right by #N$01.
  $C38D,$02 Draw tile #N($8D), then move right by #N$01.
  $C38F,$02 Draw tile #N($8D), then move right by #N$01.
  $C391,$02 Draw tile #N($8D), then move right by #N$01.
  $C393,$02 Draw tile #N($8D), then move right by #N$01.
  $C395,$03 Move the cursor left by #N$08 and down by #N$01.
  $C398,$01 End the current loop.
  $C399,$02 Draw tile #N($8E), then move right by #N$01.
  $C39B,$02 Start a loop of count #N$06.
  $C39D,$02 Draw tile #N($8D), then move right by #N$01.
  $C39F,$01 End the current loop.
  $C3A0,$02 Draw tile #N($8D), then move left by #N$07 and down by #N$01.
  $C3A2,$02 Draw tile #N($8F), then move right by #N$01.
  $C3A4,$02 Draw tile #N($8E), then move right by #N$01.
  $C3A6,$02 Start a loop of count #N$05.
  $C3A8,$02 Draw tile #N($8D), then move right by #N$01.
  $C3AA,$01 End the current loop.
  $C3AB,$02 Draw tile #N($8D), then move left by #N$06 and down by #N$01.
  $C3AD,$02 Draw tile #N($8F), then move right by #N$01.
  $C3AF,$02 Draw tile #N($8E), then move right by #N$01.
  $C3B1,$02 Start a loop of count #N$04.
  $C3B3,$02 Draw tile #N($8D), then move right by #N$01.
  $C3B5,$01 End the current loop.
  $C3B6,$02 Draw tile #N($8D), then move left by #N$05 and down by #N$01.
  $C3B8,$02 Draw tile #N($8F), then move right by #N$01.
  $C3BA,$02 Start a loop of count #N$05.
  $C3BC,$02 Draw tile #N($8E), then move right by #N$01.
  $C3BE,$01 End the current loop.
  $C3BF,$01 Load the stored coordinates and return.
  $C3C0,$02 Start a loop of count #N$11.
  $C3C2,$03 Draw tile #N$00 in black ink on black paper (#N$00), then move right
. by #N($01), keeping black paper.
  $C3C5,$03 Draw tile #N$00 in black ink on black paper (#N$00), then move left
. by #N$01 and down by #N($01), keeping black paper.
  $C3C8,$01 End the current loop.
  $C3C9,$03 Move the cursor right by #N$18 and up by #N$11.
  $C3CC,$02 Start a loop of count #N$11.
  $C3CE,$03 Draw tile #N$00 in black ink on black paper (#N$00), then move right
. by #N($01), keeping black paper.
  $C3D1,$03 Draw tile #N$00 in black ink on black paper (#N$00), then move left
. by #N$01 and down by #N($01), keeping black paper.
  $C3D4,$01 End the current loop.
  $C3D5,$01 Load the stored coordinates and return.
N $C3D6 #UDGTABLE
. { #LAYOUT$D6,$C3,$07,$0F,$0C,$0C,$02(layout-c3d6) }
. UDGTABLE#
  $C3D6,$02 Set the graphic set to #R$EE4D(#N$05).
  $C3D8,$03 Draw tile #N$7B in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $C3DB,$02 Start a loop of count #N$08.
  $C3DD,$03 Draw tile #N$7C in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $C3E0,$01 End the current loop.
  $C3E1,$03 Draw tile #N$7B in blue ink on black paper, mirrored (#N$81), then
. move left by #N$0A and down by #N($01), taking the paper from the background.
  $C3E4,$03 Draw tile #N$7B in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $C3E7,$02 Start a loop of count #N$0A.
  $C3E9,$03 Draw tile #N$7C in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $C3EC,$01 End the current loop.
  $C3ED,$03 Draw tile #N$7B in blue ink on black paper, mirrored (#N$81), then
. move right by #N($01), taking the paper from the background.
  $C3F0,$01 Load the stored coordinates and return.

g $C3F1 Script Position: Cook
@ $C3F1 label=ScriptPosition_Cook
D $C3F1 The next word of the cook's script to process.
W $C3F1,$02

b $C3F3 Script Data: Cook
@ $C3F3 label=ScriptData_Cook
D $C3F3 The cook, who guards the meat. See #R$9C2C for the instructions.
N $C3F3 Chop food, facing into the screen.
W $C3F3,$02 Show the layout at #R$C63C.
W $C3F5,$02 Show the layout at #R$C63C.
W $C3F7,$02 Show the layout at #R$C63C.
W $C3F9,$02 Show the layout at #R$C64E.
W $C3FB,$02 Show the layout at #R$C645.
W $C3FD,$02 Show the layout at #R$C64E.
W $C3FF,$02 Show the layout at #R$C657.
W $C401,$04,$04 Jump to #R$C3F3.
N $C405 Step to the left.
W $C405,$02 Move left.
W $C407,$02 Show the layout at #R$C791.
N $C409 Step to the right.
W $C409,$02 Move right.
W $C40B,$02 Show the layout at #R$C74E.
N $C40D Swing the cleaver at Flunky.
W $C40D,$02 Set the busy flag.
W $C40F,$02 Show the layout at #R$C606.
W $C411,$02 Show the layout at #R$C5D3.
W $C413,$02 Show the layout at #R$C606.
W $C415,$02 Show the layout at #R$C60F.
W $C417,$02 Hit Flunky if he is within reach.
N $C419 Recover after missing Flunky.
W $C419,$02 Set the busy flag.
W $C41B,$02 Show the layout at #R$C62E.
W $C41D,$02 Show the layout at #R$C5CA.
W $C41F,$02 Clear the busy flag.
N $C421 Face out of the screen.
W $C421,$02 Show the layout at #R$C5CA.
W $C423,$04,$04 Jump to #R$C421.

c $C427 Run Script: Cook
@ $C427 label=Run_Script_Cook
D $C427 Processes the script up to the next layout, using the position at
. #R$C3F1. Unless the entity is busy, this may first switch to a different
. script.
  $C427,$04 Point #REGix at #R$BE85.
  $C42B,$06 Continue from the position at #R$C3F1.
  $C431,$03 Call #R$C43B.
  $C434,$06 Save the new position at #R$C3F1.
  $C43A,$01 Return.

c $C43B Update Cook
@ $C43B label=Update_Cook
D $C43B Decides what the cook does next. He goes for Flunky when Flunky is in
. the kitchen, but he ignores him if the Queen has asked for her corgis and the
. meat is still in its place.
R $C43B IX Address of the cook's state data
  $C43B,$06 Jump to #R$C457 if the cook hasn't hit Flunky.
  $C441,$04 Clear *#R$6DB0.
  $C445,$05 Put the meat (#N$0B) back using #R$9445.
  $C44A,$05 Remove the mark of the blow (#N$2D) using #R$9445.
  $C44F,$05 Put the cook (#N$26) back using #R$9445.
  $C454,$03 Jump to #R$9328.
N $C457 The cook hasn't hit anyone, so see whether he should.
@ $C457 label=Update_Cook_TestFlunky
  $C457,$07 Jump to #R$9CCE if the cook is busy.
  $C45E,$0C Jump to #R$C4DE if Flunky isn't in the kitchen (room #N$0C).
  $C46A,$0A Jump to #R$C487 if the Queen hasn't asked for her corgis.
  $C474,$0B Jump to #R$C487 if the meat has been moved sideways.
  $C47F,$08 Jump to #R$C4DE if the meat is still in its place.
N $C487 Go for Flunky, allowing for the way that he is walking.
@ $C487 label=Update_Cook_Attack
  $C487,$04 Show that the cook isn't chopping food.
  $C48B,$04 Point #REGiy at Flunky.
  $C48F,$06 Store Flunky's position in #REGe, and the cook's in #REGd.
  $C495,$03 Fetch Flunky's direction.
  $C498,$02,b$01 Keep only bits 0-1.
  $C49A,$04 Jump to #R$C4AE if Flunky is walking right.
  $C49E,$04 Jump to #R$C4BB if Flunky is walking left.
  $C4A2,$05 Jump to #R$C4CC if Flunky is to the right.
  $C4A7,$05 Jump to #R$C4D2 if Flunky is within reach.
  $C4AC,$02 Jump to #R$C4C6.
N $C4AE Flunky is walking right, so aim ahead of him.
@ $C4AE label=Update_Cook_FlunkyWalkingRight
  $C4AE,$06 Jump to #R$C4D8 if Flunky is about to come within reach, or has gone
. past.
  $C4B4,$05 Jump to #R$C4D2 if Flunky will be within reach when the cleaver
. lands.
  $C4B9,$02 Jump to #R$C4C6.
N $C4BB Flunky is walking left, so aim ahead of him.
@ $C4BB label=Update_Cook_FlunkyWalkingLeft
  $C4BB,$06 Jump to #R$C4CC if Flunky is further to the right.
  $C4C1,$05 Jump to #R$C4D2 if Flunky will be within reach when the cleaver
. lands.
N $C4C6 Flunky is out of reach on the left.
@ $C4C6 label=Update_Cook_StepLeft
  $C4C6,$06 Switch to the script at #R$C405.
N $C4CC Flunky is out of reach on the right.
@ $C4CC label=Update_Cook_StepRight
  $C4CC,$06 Switch to the script at #R$C409.
N $C4D2 Flunky is in the right place to be hit.
@ $C4D2 label=Update_Cook_Swing
  $C4D2,$06 Switch to the script at #R$C40D.
N $C4D8 Let Flunky come closer.
@ $C4D8 label=Update_Cook_Wait
  $C4D8,$06 Switch to the script at #R$C421.
N $C4DE Go back to the table, and chop food.
@ $C4DE label=Update_Cook_GoBack
  $C4DE,$04 Reset the flag that shows the cook has hit Flunky.
  $C4E2,$07 Jump to #R$9CCE if he is already chopping.
  $C4E9,$05 Compare his position with the place where he chops.
  $C4EE,$02 Jump to #R$C4FE if he is there.
  $C4F0,$02 Jump to #R$C4F8 if it is to the right.
  $C4F2,$06 Switch to the script at #R$C405.
N $C4F8 The table is to the right.
@ $C4F8 label=Update_Cook_GoBackRight
  $C4F8,$06 Switch to the script at #R$C409.
N $C4FE The cook is back at the table.
@ $C4FE label=Update_Cook_Chop
  $C4FE,$04 Show that he is chopping food.
  $C502,$06 Switch to the script at #R$C3F3.
N $C508 This entry point is for when the cleaver doesn't hit Flunky.
@ $C508 label=Update_Cook_Miss
  $C508,$06 Switch to the script at #R$C419.

c $C50E Swing Cleaver
@ $C50E label=Script_SwingCleaver
D $C50E Script instruction #N$3E: hits Flunky if he is close in front of the
. cook and is not ducking.
  $C50E,$07 Jump to #R$C508 if Flunky is ducking.
  $C515,$04 Point #REGiy at Flunky.
  $C519,$09 Jump to #R$C508 if Flunky is too far to the right.
  $C522,$07 Jump to #R$C508 if Flunky is too far to the left.
  $C529,$04 Show that the cook has hit Flunky.
  $C52D,$04 Show that Flunky has been hit.
  $C531,$18 Place the mark of the blow (#R$BF5D) at the cleaver.
  $C549,$07 Switch Flunky to the script at #R$8C0B.
N $C550 #HTML(#AUDIO0(hit.wav)(#INCLUDE(Hit)))
  $C550,$05 Request sound #N$06 using #R$D899.
  $C555,$01 Return.

b $C556 Graphic Layout: Cook
@ $C556 label=GraphicLayout_Cook
D $C556 The cook, facing out of the screen (#R$C5CA), into the screen (#R$C63C)
. and to either side (#R$C74E and #R$C791), swinging a cleaver.
N $C556 #UDGTABLE
. { #LAYOUT$56,$C5,$08,$11,$09,$02,$03(layout-c556) }
. UDGTABLE#
  $C556,$02 Set the graphic set to #R$FB4D(#N$08).
  $C558,$03 Move the cursor right by #N$01 and up by #N$03.
  $C55B,$03 Draw tile #N$02 in white ink on black paper (#N$07), then move right
. by #N($01), taking the paper from the background.
  $C55E,$03 Draw tile #N$02 in white ink on black paper, mirrored (#N$87), then
. move left by #N$01 and down by #N($01), taking the paper from the background.
  $C561,$03 Draw tile #N$03 in white ink on black paper (#N$07), then move right
. by #N($01), taking the paper from the background.
  $C564,$03 Draw tile #N$03 in white ink on black paper, mirrored (#N$87), then
. move left by #N$01 and down by #N($01), taking the paper from the background.
  $C567,$03 Draw tile #N$04 in white ink on black paper (#N$07), then move right
. by #N($01), taking the paper from the background.
  $C56A,$03 Draw tile #N$04 in white ink on black paper, mirrored (#N$87), then
. move right by #N($01), taking the paper from the background.
  $C56D,$01 Load the stored coordinates and return.
N $C56E #UDGTABLE
. { #LAYOUT$6E,$C5,$08,$10,$09,$04,$0A(layout-c56e) }
. UDGTABLE#
  $C56E,$03 Process the nested layout at #R$C556, then return to the base
. coordinates.
  $C571,$03 Draw tile #N$05 in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $C574,$03 Draw tile #N$00 in blue ink on blue paper (#N$09), then move right
. by #N$01.
  $C577,$03 Draw tile #N$00 in blue ink on blue paper (#N$09), then move right
. by #N$01.
  $C57A,$03 Draw tile #N$05 in blue ink on black paper, mirrored (#N$81), then
. move left by #N$03 and down by #N($01), taking the paper from the background.
  $C57D,$03 Draw tile #N$07 in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $C580,$03 Draw tile #N$0B in blue ink on yellow paper (#N$31), then move right
. by #N$01.
  $C583,$03 Draw tile #N$0B in blue ink on yellow paper, mirrored (#N$B1), then
. move right by #N$01.
  $C586,$03 Draw tile #N$07 in yellow ink on black paper, mirrored (#N$86), then
. move left by #N$02 and down by #N($01), taking the paper from the background.
  $C589,$03 Draw tile #N$0C in blue ink on cyan paper (#N$29), then move right
. by #N$01.
  $C58C,$03 Draw tile #N$0C in blue ink on cyan paper, mirrored (#N$A9), then
. move left by #N$01 and down by #N$01.
  $C58F,$03 Draw tile #N$0D in blue ink on cyan paper (#N$29), then move right
. by #N$01.
  $C592,$03 Draw tile #N$0D in blue ink on cyan paper, mirrored (#N$A9), then
. move left by #N$01 and down by #N$01.
  $C595,$02 Start a loop of count #N$03.
  $C597,$03 Draw tile #N$00 in cyan ink on cyan paper (#N$2D), then move right
. by #N$01.
  $C59A,$03 Draw tile #N$00 in cyan ink on cyan paper (#N$2D), then move left by
. #N$01 and down by #N$01.
  $C59D,$01 End the current loop.
  $C59E,$01 Load the stored coordinates and return.
N $C59F #UDGTABLE
. { #LAYOUT$9F,$C5,$08,$10,$09,$04,$0A(layout-c59f) }
. UDGTABLE#
  $C59F,$03 Process the nested layout at #R$C556, then return to the base
. coordinates.
  $C5A2,$03 Draw tile #N$05 in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $C5A5,$03 Draw tile #N$06 in blue ink on yellow paper (#N$31), then move right
. by #N$01.
  $C5A8,$03 Draw tile #N$06 in blue ink on yellow paper, mirrored (#N$B1), then
. move right by #N$01.
  $C5AB,$03 Draw tile #N$05 in blue ink on black paper, mirrored (#N$81), then
. move left by #N$03 and down by #N($01), taking the paper from the background.
  $C5AE,$03 Draw tile #N$07 in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $C5B1,$03 Draw tile #N$08 in black ink on yellow paper (#N$30), then move
. right by #N$01.
  $C5B4,$03 Draw tile #N$08 in black ink on yellow paper, mirrored (#N$B0), then
. move right by #N$01.
  $C5B7,$03 Draw tile #N$07 in yellow ink on black paper, mirrored (#N$86), then
. move left by #N$02 and down by #N($01), taking the paper from the background.
  $C5BA,$03 Draw tile #N$09 in yellow ink on cyan paper (#N$2E), then move right
. by #N$01.
  $C5BD,$03 Draw tile #N$09 in yellow ink on cyan paper, mirrored (#N$AE), then
. move left by #N$01 and down by #N$01.
  $C5C0,$02 Start a loop of count #N$04.
  $C5C2,$03 Draw tile #N$00 in cyan ink on cyan paper (#N$2D), then move right
. by #N$01.
  $C5C5,$03 Draw tile #N$0A in black ink on cyan paper (#N$28), then move left
. by #N$01 and down by #N$01.
  $C5C8,$01 End the current loop.
  $C5C9,$01 Load the stored coordinates and return.
N $C5CA #UDGTABLE
. { #LAYOUT$CA,$C5,$05,$0F,$09,$06,$0A(layout-c5ca) }
. UDGTABLE#
  $C5CA,$03 Process the nested layout at #R$C59F, then return to the base
. coordinates.
  $C5CD,$03 Process the nested layout at #R$C67B, then return to the base
. coordinates.
  $C5D0,$03 Jump to the layout at #R$C694.
N $C5D3 #UDGTABLE
. { #LAYOUT$D3,$C5,$05,$0F,$09,$06,$0A(layout-c5d3) }
. UDGTABLE#
  $C5D3,$03 Process the nested layout at #R$C5DC, then return to the base
. coordinates.
  $C5D6,$03 Process the nested layout at #R$C67B, then return to the base
. coordinates.
  $C5D9,$03 Jump to the layout at #R$C59F.
N $C5DC #UDGTABLE
. { #LAYOUT$DC,$C5,$05,$0F,$09,$02,$09(layout-c5dc) }
. UDGTABLE#
  $C5DC,$02 Set the graphic set to #R$FB4D(#N$08).
  $C5DE,$03 Move the cursor up by #N$03.
  $C5E1,$03 Draw tile #N$2C in white ink on black paper (#N$07), then move left
. by #N$01 and down by #N($01), taking the paper from the background.
  $C5E4,$03 Draw tile #N$2D in white ink on black paper (#N$07), then move right
. by #N($01), taking the paper from the background.
  $C5E7,$03 Draw tile #N$2E in white ink on black paper (#N$07), then move left
. by #N$01 and down by #N($01), taking the paper from the background.
  $C5EA,$03 Draw tile #N$0E in yellow ink on black paper (#N$06), then move down
. by #N($01), taking the paper from the background.
  $C5ED,$03 Draw tile #N$14 in bright cyan ink on black paper (#N$45), then move
. down by #N($01), taking the paper from the background.
  $C5F0,$03 Draw tile #N$00 in cyan ink on cyan paper (#N$2D), then move down by
. #N$01.
  $C5F3,$03 Draw tile #N$15 in bright cyan ink on black paper (#N$45), then move
. right by #N($01), taking the paper from the background.
  $C5F6,$03 Draw tile #N$16 in bright cyan ink on black paper (#N$45), then move
. left by #N$01 and down by #N($01), taking the paper from the background.
  $C5F9,$03 Draw tile #N$17 in cyan ink on black paper (#N$05), then move right
. by #N($01), taking the paper from the background.
  $C5FC,$03 Draw tile #N$13 in bright cyan ink on black paper (#N$45), then move
. down by #N($01), taking the paper from the background.
  $C5FF,$03 Draw tile #N$1E in bright cyan ink on black paper (#N$45), then move
. down by #N($01), taking the paper from the background.
  $C602,$03 Draw tile #N$1E in bright cyan ink on black paper (#N$45), then move
. right by #N($01), taking the paper from the background.
  $C605,$01 Load the stored coordinates and return.
N $C606 #UDGTABLE
. { #LAYOUT$06,$C6,$05,$0E,$09,$07,$0A(layout-c606) }
. UDGTABLE#
  $C606,$03 Process the nested layout at #R$C59F, then return to the base
. coordinates.
  $C609,$03 Process the nested layout at #R$C67B, then return to the base
. coordinates.
  $C60C,$03 Jump to the layout at #R$C6AD.
N $C60F #UDGTABLE
. { #LAYOUT$0F,$C6,$05,$0F,$09,$07,$0A(layout-c60f) }
. UDGTABLE#
  $C60F,$03 Process the nested layout at #R$C59F, then return to the base
. coordinates.
  $C612,$03 Process the nested layout at #R$C6E8, then return to the base
. coordinates.
  $C615,$03 Move the cursor left by #N$01 and down by #N$01.
  $C618,$03 Draw tile #N$2F in white ink on black paper (#N$07), then move down
. by #N($01), taking the paper from the background.
  $C61B,$03 Draw tile #N$1F in bright white ink on black paper (#N$47), then
. move right by #N($01), taking the paper from the background.
  $C61E,$03 Draw tile #N$11 in bright cyan ink on black paper (#N$45), then move
. left by #N$01 and down by #N($01), taking the paper from the background.
  $C621,$03 Draw tile #N$0E in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $C624,$03 Draw tile #N$13 in bright cyan ink on black paper (#N$45), then move
. down by #N($01), taking the paper from the background.
  $C627,$03 Draw tile #N$1E in bright cyan ink on black paper (#N$45), then move
. down by #N($01), taking the paper from the background.
  $C62A,$03 Draw tile #N$1E in bright cyan ink on black paper (#N$45), then move
. right by #N($01), taking the paper from the background.
  $C62D,$01 Load the stored coordinates and return.
N $C62E #UDGTABLE
. { #LAYOUT$2E,$C6,$08,$0F,$08,$07,$0A(layout-c62e) }
. UDGTABLE#
N $C62E #HTML(#AUDIO0(cleaver.wav)(#INCLUDE(Cleaver)))
  $C62E,$02 Queue sound #N$0D.
  $C630,$03 Move the cursor up by #N$01 and store it as the base coordinates.
  $C633,$03 Process the nested layout at #R$C59F, then return to the base
. coordinates.
  $C636,$03 Process the nested layout at #R$C6E8, then return to the base
. coordinates.
  $C639,$03 Jump to the layout at #R$C6CF.
N $C63C #UDGTABLE
. { #LAYOUT$3C,$C6,$08,$0F,$09,$06,$0A(layout-c63c) }
. UDGTABLE#
  $C63C,$03 Process the nested layout at #R$C56E, then return to the base
. coordinates.
  $C63F,$03 Process the nested layout at #R$C662, then return to the base
. coordinates.
  $C642,$03 Jump to the layout at #R$C67B.
N $C645 #UDGTABLE
. { #LAYOUT$45,$C6,$08,$0F,$09,$06,$0A(layout-c645) }
. UDGTABLE#
  $C645,$03 Process the nested layout at #R$C56E, then return to the base
. coordinates.
  $C648,$03 Process the nested layout at #R$C662, then return to the base
. coordinates.
  $C64B,$03 Jump to the layout at #R$C704.
N $C64E #UDGTABLE
. { #LAYOUT$4E,$C6,$08,$0F,$09,$07,$0A(layout-c64e) }
. UDGTABLE#
  $C64E,$03 Process the nested layout at #R$C56E, then return to the base
. coordinates.
  $C651,$03 Process the nested layout at #R$C662, then return to the base
. coordinates.
  $C654,$03 Jump to the layout at #R$C72C.
N $C657 #UDGTABLE
. { #LAYOUT$57,$C6,$08,$0F,$09,$06,$0A(layout-c657) }
. UDGTABLE#
N $C657 #HTML(#AUDIO0(cleaver.wav)(#INCLUDE(Cleaver)))
  $C657,$02 Queue sound #N$0D.
  $C659,$03 Process the nested layout at #R$C56E, then return to the base
. coordinates.
  $C65C,$03 Process the nested layout at #R$C694, then return to the base
. coordinates.
  $C65F,$03 Jump to the layout at #R$C738.
N $C662 #UDGTABLE
. { #LAYOUT$62,$C6,$08,$0F,$0E,$02,$04(layout-c662) }
. UDGTABLE#
  $C662,$03 Move the cursor down by #N$02.
  $C665,$03 Draw tile #N$28 in bright cyan ink on black paper (#N$45), then move
. left by #N$01 and down by #N($01), taking the paper from the background.
  $C668,$03 Draw tile #N$1A in cyan ink on black paper (#N$05), then move right
. by #N($01), taking the paper from the background.
  $C66B,$03 Draw tile #N$00 in cyan ink on cyan paper (#N$2D), then move left by
. #N$01 and down by #N$01.
  $C66E,$03 Draw tile #N$1B in cyan ink on black paper (#N$05), then move right
. by #N($01), taking the paper from the background.
  $C671,$03 Draw tile #N$1C in bright cyan ink on black paper (#N$45), then move
. left by #N$01 and down by #N($01), taking the paper from the background.
  $C674,$03 Draw tile #N$1D in cyan ink on black paper (#N$05), then move right
. by #N($01), taking the paper from the background.
  $C677,$03 Draw tile #N$1C in bright cyan ink on black paper (#N$45), then move
. right by #N($01), taking the paper from the background.
  $C67A,$01 Load the stored coordinates and return.
N $C67B #UDGTABLE
. { #LAYOUT$7B,$C6,$08,$13,$0E,$02,$04(layout-c67b) }
. UDGTABLE#
  $C67B,$03 Move the cursor right by #N$03 and down by #N$02.
  $C67E,$03 Draw tile #N$28 in cyan ink on black paper, mirrored (#N$85), then
. move down by #N($01), taking the paper from the background.
  $C681,$03 Draw tile #N$00 in cyan ink on cyan paper (#N$2D), then move right
. by #N$01.
  $C684,$03 Draw tile #N$1A in cyan ink on black paper, mirrored (#N$85), then
. move left by #N$01 and down by #N($01), taking the paper from the background.
  $C687,$03 Draw tile #N$1C in bright cyan ink on black paper, mirrored (#N$C5),
. then move right by #N($01), taking the paper from the background.
  $C68A,$03 Draw tile #N$1B in cyan ink on black paper, mirrored (#N$85), then
. move left by #N$01 and down by #N($01), taking the paper from the background.
  $C68D,$03 Draw tile #N$1C in bright cyan ink on black paper, mirrored (#N$C5),
. then move right by #N($01), taking the paper from the background.
  $C690,$03 Draw tile #N$1D in cyan ink on black paper, mirrored (#N$85), then
. move right by #N($01), taking the paper from the background.
  $C693,$01 Load the stored coordinates and return.
N $C694 #UDGTABLE
. { #LAYOUT$94,$C6,$08,$0F,$0E,$02,$04(layout-c694) }
. UDGTABLE#
  $C694,$03 Move the cursor down by #N$02.
  $C697,$03 Draw tile #N$28 in bright cyan ink on black paper (#N$45), then move
. left by #N$01 and down by #N($01), taking the paper from the background.
  $C69A,$03 Draw tile #N$1A in cyan ink on black paper (#N$05), then move right
. by #N($01), taking the paper from the background.
  $C69D,$03 Draw tile #N$00 in cyan ink on cyan paper (#N$2D), then move left by
. #N$01 and down by #N$01.
  $C6A0,$03 Draw tile #N$1B in cyan ink on black paper (#N$05), then move right
. by #N($01), taking the paper from the background.
  $C6A3,$03 Draw tile #N$1C in bright cyan ink on black paper (#N$45), then move
. left by #N$01 and down by #N($01), taking the paper from the background.
  $C6A6,$03 Draw tile #N$1D in cyan ink on black paper (#N$05), then move right
. by #N($01), taking the paper from the background.
  $C6A9,$03 Draw tile #N$1C in bright cyan ink on black paper (#N$45), then move
. right by #N($01), taking the paper from the background.
  $C6AC,$01 Load the stored coordinates and return.
N $C6AD #UDGTABLE
. { #LAYOUT$AD,$C6,$08,$0E,$0B,$03,$07(layout-c6ad) }
. UDGTABLE#
  $C6AD,$03 Move the cursor left by #N$02 and up by #N$01.
  $C6B0,$03 Draw tile #N$2A in bright white ink on black paper (#N$47), then
. move down by #N($01), taking the paper from the background.
  $C6B3,$03 Draw tile #N$2B in bright white ink on black paper (#N$47), then
. move down by #N($01), taking the paper from the background.
  $C6B6,$03 Draw tile #N$0E in yellow ink on black paper (#N$06), then move down
. by #N($01), taking the paper from the background.
  $C6B9,$03 Draw tile #N$0F in cyan ink on black paper (#N$05), then move right
. by #N($01), taking the paper from the background.
  $C6BC,$03 Draw tile #N$10 in bright cyan ink on black paper (#N$45), then move
. right by #N($01), taking the paper from the background.
  $C6BF,$03 Draw tile #N$11 in bright cyan ink on black paper (#N$45), then move
. left by #N$01 and down by #N($01), taking the paper from the background.
  $C6C2,$03 Draw tile #N$12 in cyan ink on black paper (#N$05), then move right
. by #N($01), taking the paper from the background.
  $C6C5,$03 Draw tile #N$13 in bright cyan ink on black paper (#N$45), then move
. down by #N($01), taking the paper from the background.
  $C6C8,$03 Draw tile #N$1E in bright cyan ink on black paper (#N$45), then move
. down by #N($01), taking the paper from the background.
  $C6CB,$03 Draw tile #N$1E in bright cyan ink on black paper (#N$45), then move
. right by #N($01), taking the paper from the background.
  $C6CE,$01 Load the stored coordinates and return.
N $C6CF #UDGTABLE
. { #LAYOUT$CF,$C6,$08,$0F,$0E,$02,$05(layout-c6cf) }
. UDGTABLE#
  $C6CF,$03 Move the cursor down by #N$02.
  $C6D2,$03 Draw tile #N$28 in bright cyan ink on black paper (#N$45), then move
. left by #N$01 and down by #N($01), taking the paper from the background.
  $C6D5,$03 Draw tile #N$1A in cyan ink on black paper (#N$05), then move right
. by #N($01), taking the paper from the background.
  $C6D8,$03 Draw tile #N$00 in cyan ink on cyan paper (#N$2D), then move left by
. #N$01 and down by #N$01.
  $C6DB,$03 Draw tile #N$1D in cyan ink on black paper (#N$05), then move right
. by #N($01), taking the paper from the background.
  $C6DE,$03 Draw tile #N$1C in bright cyan ink on black paper (#N$45), then move
. down by #N($01), taking the paper from the background.
  $C6E1,$03 Draw tile #N$18 in white ink on black paper (#N$07), then move down
. by #N($01), taking the paper from the background.
  $C6E4,$03 Draw tile #N$26 in white ink on black paper, mirrored (#N$87), then
. move right by #N($01), taking the paper from the background.
  $C6E7,$01 Load the stored coordinates and return.
N $C6E8 #UDGTABLE
. { #LAYOUT$E8,$C6,$08,$13,$0D,$03,$05(layout-c6e8) }
. UDGTABLE#
  $C6E8,$03 Move the cursor right by #N$05 and down by #N$01.
N $C6EB #UDGTABLE
. { #LAYOUT$EB,$C6,$08,$0E,$0C,$03,$05(layout-c6eb) }
. UDGTABLE#
  $C6EB,$03 Draw tile #N$0E in yellow ink on black paper, mirrored (#N$86), then
. move left by #N$02 and down by #N($01), taking the paper from the background.
  $C6EE,$03 Draw tile #N$11 in cyan ink on black paper, mirrored (#N$85), then
. move right by #N($01), taking the paper from the background.
  $C6F1,$03 Draw tile #N$10 in bright cyan ink on black paper, mirrored (#N$C5),
. then move right by #N($01), taking the paper from the background.
  $C6F4,$03 Draw tile #N$0F in cyan ink on black paper, mirrored (#N$85), then
. move left by #N$02 and down by #N($01), taking the paper from the background.
  $C6F7,$03 Draw tile #N$13 in bright cyan ink on black paper, mirrored (#N$C5),
. then move right by #N($01), taking the paper from the background.
  $C6FA,$03 Draw tile #N$12 in bright cyan ink on black paper, mirrored (#N$C5),
. then move left by #N$01 and down by #N($01), taking the paper from the
. background.
  $C6FD,$03 Draw tile #N$1E in bright cyan ink on black paper, mirrored (#N$C5),
. then move down by #N($01), taking the paper from the background.
  $C700,$03 Draw tile #N$1E in bright cyan ink on black paper, mirrored (#N$C5),
. then move right by #N($01), taking the paper from the background.
  $C703,$01 Load the stored coordinates and return.
N $C704 #UDGTABLE
. { #LAYOUT$04,$C7,$08,$13,$09,$02,$09(layout-c704) }
. UDGTABLE#
  $C704,$03 Move the cursor right by #N$03 and up by #N$03.
  $C707,$03 Draw tile #N$2C in white ink on black paper, mirrored (#N$87), then
. move down by #N($01), taking the paper from the background.
  $C70A,$03 Draw tile #N$2E in white ink on black paper, mirrored (#N$87), then
. move right by #N($01), taking the paper from the background.
  $C70D,$03 Draw tile #N$2D in white ink on black paper, mirrored (#N$87), then
. move down by #N($01), taking the paper from the background.
  $C710,$03 Draw tile #N$0E in yellow ink on black paper, mirrored (#N$86), then
. move down by #N($01), taking the paper from the background.
  $C713,$03 Draw tile #N$14 in bright cyan ink on black paper, mirrored (#N$C5),
. then move down by #N($01), taking the paper from the background.
  $C716,$03 Draw tile #N$00 in cyan ink on cyan paper (#N$2D), then move left by
. #N$01 and down by #N$01.
  $C719,$03 Draw tile #N$16 in bright cyan ink on black paper, mirrored (#N$C5),
. then move right by #N($01), taking the paper from the background.
  $C71C,$03 Draw tile #N$15 in bright cyan ink on black paper, mirrored (#N$C5),
. then move left by #N$01 and down by #N($01), taking the paper from the
. background.
  $C71F,$03 Draw tile #N$13 in bright cyan ink on black paper, mirrored (#N$C5),
. then move right by #N($01), taking the paper from the background.
  $C722,$03 Draw tile #N$17 in cyan ink on black paper, mirrored (#N$85), then
. move left by #N$01 and down by #N($01), taking the paper from the background.
  $C725,$03 Draw tile #N$1E in bright cyan ink on black paper, mirrored (#N$C5),
. then move down by #N($01), taking the paper from the background.
  $C728,$03 Draw tile #N$1E in bright cyan ink on black paper, mirrored (#N$C5),
. then move right by #N($01), taking the paper from the background.
  $C72B,$01 Load the stored coordinates and return.
N $C72C #UDGTABLE
. { #LAYOUT$2C,$C7,$08,$13,$0B,$03,$07(layout-c72c) }
. UDGTABLE#
  $C72C,$03 Move the cursor right by #N$05 and up by #N$01.
  $C72F,$03 Draw tile #N$2A in bright white ink on black paper, mirrored
. (#N$C7), then move down by #N($01), taking the paper from the background.
  $C732,$03 Draw tile #N$2B in bright white ink on black paper, mirrored
. (#N$C7), then move down by #N($01), taking the paper from the background.
  $C735,$03 Jump to the layout at #R$C6EB.
N $C738 #UDGTABLE
. { #LAYOUT$38,$C7,$08,$13,$0E,$02,$04(layout-c738) }
. UDGTABLE#
  $C738,$03 Move the cursor right by #N$03 and down by #N$02.
  $C73B,$03 Draw tile #N$28 in bright cyan ink on black paper, mirrored (#N$C5),
. then move down by #N($01), taking the paper from the background.
  $C73E,$03 Draw tile #N$00 in cyan ink on cyan paper (#N$2D), then move right
. by #N$01.
  $C741,$03 Draw tile #N$1A in cyan ink on black paper, mirrored (#N$85), then
. move left by #N$01 and down by #N($01), taking the paper from the background.
  $C744,$03 Draw tile #N$19 in bright cyan ink on black paper (#N$45), then move
. right by #N($01), taking the paper from the background.
  $C747,$03 Draw tile #N$30 in cyan ink on black paper (#N$05), then move left
. by #N$01 and down by #N($01), taking the paper from the background.
  $C74A,$03 Draw tile #N$1E in bright cyan ink on black paper, mirrored (#N$C5),
. then move right by #N($01), taking the paper from the background.
  $C74D,$01 Load the stored coordinates and return.
N $C74E #UDGTABLE
. { #LAYOUT$4E,$C7,$08,$10,$09,$04,$09(layout-c74e) }
. UDGTABLE#
  $C74E,$03 Process the nested layout at #R$C556, then return to the base
. coordinates.
  $C751,$03 Draw tile #N$05 in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $C754,$03 Draw tile #N$00 in blue ink on blue paper (#N$09), then move right
. by #N$01.
  $C757,$03 Draw tile #N$20 in blue ink on yellow paper (#N$31), then move right
. by #N$01.
  $C75A,$03 Draw tile #N$1A in yellow ink on black paper, mirrored (#N$86), then
. move left by #N$03 and down by #N($01), taking the paper from the background.
  $C75D,$03 Draw tile #N$1E in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $C760,$03 Draw tile #N$0B in blue ink on yellow paper, mirrored (#N$B1), then
. move right by #N$01.
  $C763,$03 Draw tile #N$21 in black ink on yellow paper (#N$30), then move
. right by #N$01.
  $C766,$03 Draw tile #N$22 in yellow ink on black paper (#N$06), then move left
. by #N$03 and down by #N($01), taking the paper from the background.
  $C769,$03 Draw tile #N$23 in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $C76C,$03 Draw tile #N$24 in cyan ink on yellow paper (#N$35), then move right
. by #N$01.
  $C76F,$03 Draw tile #N$25 in yellow ink on black paper (#N$06), then move left
. by #N$02 and down by #N($01), taking the paper from the background.
  $C772,$03 Draw tile #N$26 in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $C775,$03 Draw tile #N$27 in bright cyan ink on black paper (#N$45), then move
. right by #N($01), taking the paper from the background.
  $C778,$03 Draw tile #N$28 in bright cyan ink on black paper, mirrored (#N$C5),
. then move left by #N$01 and down by #N($01), taking the paper from the
. background.
  $C77B,$03 Draw tile #N$1C in bright cyan ink on black paper (#N$45), then move
. right by #N($01), taking the paper from the background.
  $C77E,$03 Draw tile #N$00 in cyan ink on cyan paper (#N$2D), then move right
. by #N$01.
  $C781,$03 Draw tile #N$1A in cyan ink on black paper, mirrored (#N$85), then
. move left by #N$03 and down by #N($01), taking the paper from the background.
  $C784,$03 Draw tile #N$1A in cyan ink on black paper (#N$05), then move right
. by #N($01), taking the paper from the background.
  $C787,$03 Draw tile #N$29 in bright cyan ink on black paper (#N$45), then move
. right by #N($01), taking the paper from the background.
  $C78A,$03 Draw tile #N$29 in bright cyan ink on black paper (#N$45), then move
. right by #N($01), taking the paper from the background.
  $C78D,$03 Draw tile #N$1B in cyan ink on black paper, mirrored (#N$85), then
. move right by #N($01), taking the paper from the background.
  $C790,$01 Load the stored coordinates and return.
N $C791 #UDGTABLE
. { #LAYOUT$91,$C7,$08,$10,$09,$04,$09(layout-c791) }
. UDGTABLE#
  $C791,$03 Process the nested layout at #R$C556, then return to the base
. coordinates.
  $C794,$03 Draw tile #N$1A in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $C797,$03 Draw tile #N$20 in blue ink on yellow paper, mirrored (#N$B1), then
. move right by #N$01.
  $C79A,$03 Draw tile #N$00 in blue ink on blue paper (#N$09), then move right
. by #N$01.
  $C79D,$03 Draw tile #N$05 in blue ink on black paper, mirrored (#N$81), then
. move left by #N$03 and down by #N($01), taking the paper from the background.
  $C7A0,$03 Draw tile #N$22 in yellow ink on black paper, mirrored (#N$86), then
. move right by #N($01), taking the paper from the background.
  $C7A3,$03 Draw tile #N$21 in black ink on yellow paper, mirrored (#N$B0), then
. move right by #N$01.
  $C7A6,$03 Draw tile #N$0B in blue ink on yellow paper (#N$31), then move right
. by #N$01.
  $C7A9,$03 Draw tile #N$1E in blue ink on black paper, mirrored (#N$81), then
. move left by #N$02 and down by #N($01), taking the paper from the background.
  $C7AC,$03 Draw tile #N$25 in yellow ink on black paper, mirrored (#N$86), then
. move right by #N($01), taking the paper from the background.
  $C7AF,$03 Draw tile #N$24 in cyan ink on yellow paper, mirrored (#N$B5), then
. move right by #N$01.
  $C7B2,$03 Draw tile #N$23 in blue ink on black paper, mirrored (#N$81), then
. move left by #N$02 and down by #N($01), taking the paper from the background.
  $C7B5,$03 Draw tile #N$28 in bright cyan ink on black paper (#N$45), then move
. right by #N($01), taking the paper from the background.
  $C7B8,$03 Draw tile #N$27 in bright cyan ink on black paper, mirrored (#N$C5),
. then move right by #N($01), taking the paper from the background.
  $C7BB,$03 Draw tile #N$26 in blue ink on black paper, mirrored (#N$81), then
. move left by #N$03 and down by #N($01), taking the paper from the background.
  $C7BE,$03 Draw tile #N$1A in cyan ink on black paper (#N$05), then move right
. by #N($01), taking the paper from the background.
  $C7C1,$03 Draw tile #N$00 in cyan ink on cyan paper (#N$2D), then move right
. by #N$01.
  $C7C4,$03 Draw tile #N$1C in bright cyan ink on black paper, mirrored (#N$C5),
. then move left by #N$02 and down by #N($01), taking the paper from the
. background.
  $C7C7,$03 Draw tile #N$1B in cyan ink on black paper (#N$05), then move right
. by #N($01), taking the paper from the background.
  $C7CA,$03 Draw tile #N$29 in bright cyan ink on black paper, mirrored (#N$C5),
. then move right by #N($01), taking the paper from the background.
  $C7CD,$03 Draw tile #N$29 in bright cyan ink on black paper, mirrored (#N$C5),
. then move right by #N($01), taking the paper from the background.
  $C7D0,$03 Draw tile #N$1A in cyan ink on black paper, mirrored (#N$85), then
. move right by #N($01), taking the paper from the background.
  $C7D3,$01 Load the stored coordinates and return.

b $C7D4 Graphic Layout: Kitchen
@ $C7D4 label=GraphicLayout_Kitchen
D $C7D4 The ovens, the table, the shelves and the saucepans.
N $C7D4 #UDGTABLE
. { #LAYOUT$D4,$C7,$08,$10,$0C,$0F,$06(layout-c7d4) }
. UDGTABLE#
  $C7D4,$02 Set the graphic set to #R$EE4D(#N$05).
  $C7D6,$02 Start a loop of count #N$03.
  $C7D8,$03 Draw tile #N$B0 in white ink on black paper (#N$07), then move right
. by #N($01), keeping black paper.
  $C7DB,$02 Start a loop of count #N$03.
  $C7DD,$03 Draw tile #N$B1 in white ink on black paper (#N$07), then move right
. by #N($01), keeping black paper.
  $C7E0,$01 End the current loop.
  $C7E1,$03 Draw tile #N$B0 in white ink on black paper, mirrored (#N$87), then
. move left by #N$04 and down by #N($01), keeping black paper.
  $C7E4,$03 Draw tile #N$B2 in white ink on black paper (#N$07), then move right
. by #N($01), keeping black paper.
  $C7E7,$02 Start a loop of count #N$03.
  $C7E9,$03 Draw tile #N$B3 in white ink on black paper (#N$07), then move right
. by #N($01), keeping black paper.
  $C7EC,$01 End the current loop.
  $C7ED,$03 Draw tile #N$B4 in white ink on black paper (#N$07), then move left
. by #N$04 and down by #N($01), keeping black paper.
  $C7F0,$03 Draw tile #N$B5 in white ink on black paper (#N$07), then move right
. by #N($01), keeping black paper.
  $C7F3,$03 Draw tile #N$00 in black ink on black paper (#N$00), then move right
. by #N($01), keeping black paper.
  $C7F6,$03 Draw tile #N$B6 in yellow ink on black paper (#N$06), then move
. right by #N($01), keeping black paper.
  $C7F9,$03 Draw tile #N$00 in black ink on black paper (#N$00), then move right
. by #N($01), keeping black paper.
  $C7FC,$03 Draw tile #N$B5 in white ink on black paper, mirrored (#N$87), then
. move left by #N$04 and down by #N($01), keeping black paper.
  $C7FF,$03 Draw tile #N$B5 in white ink on black paper (#N$07), then move right
. by #N($01), keeping black paper.
  $C802,$03 Draw tile #N$B7 in red ink on black paper (#N$02), then move right
. by #N($01), keeping black paper.
  $C805,$03 Draw tile #N$00 in black ink on black paper (#N$00), then move right
. by #N($01), keeping black paper.
  $C808,$03 Draw tile #N$00 in black ink on black paper (#N$00), then move right
. by #N($01), keeping black paper.
  $C80B,$03 Draw tile #N$B5 in white ink on black paper, mirrored (#N$87), then
. move left by #N$04 and down by #N($01), keeping black paper.
  $C80E,$03 Draw tile #N$B8 in white ink on black paper (#N$07), then move right
. by #N($01), keeping black paper.
  $C811,$02 Start a loop of count #N$03.
  $C813,$03 Draw tile #N$BA in white ink on black paper (#N$07), then move right
. by #N($01), keeping black paper.
  $C816,$01 End the current loop.
  $C817,$03 Draw tile #N$B9 in white ink on black paper (#N$07), then move left
. by #N$04 and down by #N($01), keeping black paper.
  $C81A,$03 Draw tile #N$BB in cyan ink on black paper (#N$05), then move right
. by #N($01), keeping black paper.
  $C81D,$02 Start a loop of count #N$03.
  $C81F,$03 Draw tile #N$B3 in cyan ink on black paper (#N$05), then move right
. by #N($01), keeping black paper.
  $C822,$01 End the current loop.
  $C823,$03 Draw tile #N$BB in cyan ink on black paper, mirrored (#N$85), then
. move right by #N($01), keeping black paper.
  $C826,$03 Move the cursor up by #N$05.
  $C829,$01 End the current loop.
  $C82A,$01 Load the stored coordinates and return.
N $C82B #UDGTABLE
. { #LAYOUT$2B,$C8,$05,$10,$0C,$0A,$06(layout-c82b) }
. UDGTABLE#
  $C82B,$02 Set the graphic set to #R$EE4D(#N$05).
  $C82D,$03 Draw tile #N$B0 in white ink on black paper (#N$07), then move right
. by #N($01), keeping black paper.
  $C830,$02 Start a loop of count #N$08.
  $C832,$03 Draw tile #N$B3 in white ink on black paper (#N$07), then move right
. by #N($01), keeping black paper.
  $C835,$01 End the current loop.
  $C836,$03 Draw tile #N$B0 in white ink on black paper, mirrored (#N$87), then
. move left by #N$09 and down by #N($01), keeping black paper.
  $C839,$03 Draw tile #N$B2 in white ink on black paper (#N$07), then move right
. by #N($01), keeping black paper.
  $C83C,$02 Start a loop of count #N$08.
  $C83E,$03 Draw tile #N$B3 in white ink on black paper (#N$07), then move right
. by #N($01), keeping black paper.
  $C841,$01 End the current loop.
  $C842,$03 Draw tile #N$B2 in white ink on black paper, mirrored (#N$87), then
. move left by #N$09 and down by #N($01), keeping black paper.
  $C845,$02 Start a loop of count #N$02.
  $C847,$03 Draw tile #N$B5 in white ink on black paper (#N$07), then move right
. by #N($09), taking the paper from the background.
  $C84A,$03 Draw tile #N$B5 in white ink on black paper, mirrored (#N$87), then
. move left by #N$09 and down by #N($01), taking the paper from the background.
  $C84D,$01 End the current loop.
  $C84E,$03 Draw tile #N$B8 in white ink on black paper (#N$07), then move right
. by #N($01), taking the paper from the background.
  $C851,$02 Start a loop of count #N$08.
  $C853,$03 Draw tile #N$BA in white ink on black paper (#N$07), then move right
. by #N($01), taking the paper from the background.
  $C856,$01 End the current loop.
  $C857,$03 Draw tile #N$B8 in white ink on black paper, mirrored (#N$87), then
. move left by #N$09 and down by #N($01), taking the paper from the background.
  $C85A,$03 Draw tile #N$BB in cyan ink on black paper (#N$05), then move right
. by #N($01), taking the paper from the background.
  $C85D,$02 Start a loop of count #N$08.
  $C85F,$03 Draw tile #N$B3 in white ink on black paper (#N$07), then move right
. by #N($01), taking the paper from the background.
  $C862,$01 End the current loop.
  $C863,$03 Draw tile #N$BB in cyan ink on black paper, mirrored (#N$85), then
. move right by #N($01), taking the paper from the background.
  $C866,$01 Load the stored coordinates and return.
N $C867 #UDGTABLE
. { #LAYOUT$67,$C8,$05,$0F,$0C,$09,$06(layout-c867) }
. UDGTABLE#
  $C867,$03 Move the cursor left by #N$01 and down by #N$02.
  $C86A,$03 Process the nested layout at #R$C896, then return to the base
. coordinates.
  $C86D,$03 Process the nested layout at #R$C886, then return to the base
. coordinates.
  $C870,$03 Move the cursor right by #N$04.
  $C873,$03 Process the nested layout at #R$C886, then return to the base
. coordinates.
  $C876,$03 Move the cursor right by #N$01 and down by #N$03.
  $C879,$03 Process the nested layout at #R$C886, then return to the base
. coordinates.
  $C87C,$03 Move the cursor right by #N$05 and down by #N$04.
  $C87F,$03 Draw tile #N$C0 in cyan ink on black paper (#N$05), then move right
. by #N($01), taking the paper from the background.
  $C882,$03 Draw tile #N$C0 in cyan ink on black paper, mirrored (#N$85), then
. move right by #N($01), taking the paper from the background.
  $C885,$01 Load the stored coordinates and return.
N $C886 #UDGTABLE
. { #LAYOUT$86,$C8,$05,$10,$0C,$03,$02(layout-c886) }
. UDGTABLE#
  $C886,$03 Draw tile #N$BC in white ink on black paper (#N$07), then move right
. by #N($01), taking the paper from the background.
  $C889,$03 Draw tile #N$BD in white ink on black paper (#N$07), then move right
. by #N($01), taking the paper from the background.
  $C88C,$03 Draw tile #N$BE in green ink on black paper (#N$04), then move left
. by #N$02 and down by #N($01), taking the paper from the background.
  $C88F,$03 Draw tile #N$BF in white ink on black paper (#N$07), then move right
. by #N($01), taking the paper from the background.
  $C892,$03 Draw tile #N$BF in white ink on black paper, mirrored (#N$87), then
. move right by #N($01), taking the paper from the background.
  $C895,$01 Load the stored coordinates and return.
N $C896 #UDGTABLE
. { #LAYOUT$96,$C8,$05,$10,$0C,$09,$04(layout-c896) }
. UDGTABLE#
  $C896,$02 Set the graphic set to #R$EE4D(#N$05).
  $C898,$02 Set the current attribute to #COLOUR$04.
  $C89A,$02 Start a loop of count #N$09.
  $C89C,$02 Draw tile #N($07), then move right by #N($01), taking the paper from
. the background.
  $C89E,$01 End the current loop.
  $C89F,$03 Move the cursor left by #N$08 and down by #N$03.
  $C8A2,$02 Start a loop of count #N$08.
  $C8A4,$02 Draw tile #N($07), then move right by #N($01), taking the paper from
. the background.
  $C8A6,$01 End the current loop.
  $C8A7,$01 Load the stored coordinates and return.

g $C8A8 Script Positions: Corgis
@ $C8A8 label=ScriptPositions_Corgis
D $C8A8 The next word of the script to process for each of the two corgis.
W $C8A8,$04

b $C8AC Script Data: Corgis
@ $C8AC label=ScriptData_Corgis
D $C8AC The corgis, which both use the same script. See #R$9C2C for the
. instructions.
N $C8AC Trot to the left.
W $C8AC,$02 Set the direction to left.
W $C8AE,$02 Show the layout at #R$CBF5.
W $C8B0,$02 Bark, or skip the next two frames.
W $C8B2,$02 Show the layout at #R$CBE4.
W $C8B4,$02 Show the layout at #R$CBF5.
W $C8B6,$02 Move left.
W $C8B8,$02 Show the layout at #R$CC1F.
W $C8BA,$02 Show the layout at #R$CC1F.
W $C8BC,$02 Move left, most of the time.
W $C8BE,$04,$04 Jump to #R$C8AC.
N $C8C2 Trot to the right.
W $C8C2,$02 Set the direction to right.
W $C8C4,$02 Show the layout at #R$CD01.
W $C8C6,$02 Bark, or skip the next two frames.
W $C8C8,$02 Show the layout at #R$CCEE.
W $C8CA,$02 Show the layout at #R$CD01.
W $C8CC,$02 Move right.
W $C8CE,$02 Show the layout at #R$CD2B.
W $C8D0,$02 Show the layout at #R$CD2B.
W $C8D2,$02 Move right, most of the time.
W $C8D4,$04,$04 Jump to #R$C8C2.
N $C8D8 Trot into the screen.
W $C8D8,$02 Set the direction to into the screen.
W $C8DA,$02 Show the layout at #R$CC67.
W $C8DC,$02 Move one step into the screen.
W $C8DE,$02 Show the layout at #R$CC40.
W $C8E0,$04,$04 Jump to #R$C8D8.
N $C8E4 Trot out of the screen.
W $C8E4,$02 Set the direction to out of the screen.
W $C8E6,$02 Show the layout at #R$CCC1.
W $C8E8,$02 Move one step out of the screen.
W $C8EA,$02 Show the layout at #R$CC94.
W $C8EC,$04,$04 Jump to #R$C8E4.
N $C8F0 Go through a door at the back of the room.
W $C8F0,$02 Set the busy flag.
W $C8F2,$02 Set the direction to into the screen.
W $C8F4,$02 Show the door half open.
W $C8F6,$02 Show the layout at #R$CC40.
W $C8F8,$02 Show the door fully open.
W $C8FA,$02 Show the layout at #R$CC67.
W $C8FC,$02 Show the door half open.
W $C8FE,$02 Show the layout at #R$796E.
W $C900,$02 Show the door closed.
W $C902,$02 Move one step into the screen.
W $C904,$02 Set the busy flag.
W $C906,$02 Show the door half open.
W $C908,$02 Show the layout at #R$796E.
W $C90A,$02 Show the door fully open.
W $C90C,$02 Show the layout at #R$CC40.
W $C90E,$02 Show the door half open.
W $C910,$02 Show the layout at #R$CC67.
W $C912,$02 Show the door closed, with a sound.
W $C914,$04,$04 Jump to #R$C960.
N $C918 Go through a door at the front of the room.
W $C918,$02 Set the busy flag.
W $C91A,$02 Set the direction to out of the screen.
W $C91C,$02 Show the door half open.
W $C91E,$02 Show the layout at #R$CC94.
W $C920,$02 Show the door fully open.
W $C922,$02 Show the layout at #R$CCC1.
W $C924,$02 Show the door half open.
W $C926,$02 Show the layout at #R$796E.
W $C928,$02 Show the door closed.
W $C92A,$02 Move one step out of the screen.
W $C92C,$02 Set the busy flag.
W $C92E,$02 Show the door half open.
W $C930,$02 Show the layout at #R$CC94.
W $C932,$02 Show the door fully open.
W $C934,$02 Show the layout at #R$CCC1.
W $C936,$02 Show the door half open.
W $C938,$02 Show the layout at #R$CC94.
W $C93A,$02 Show the door closed, with a sound.
W $C93C,$04,$04 Jump to #R$C94A.
N $C940 Eat the meat, facing out of the screen.
W $C940,$02 Set the busy flag.
W $C942,$02 Show the layout at #R$CC94.
W $C944,$02 Show the layout at #R$CC94.
W $C946,$02 Show the layout at #R$CC94.
W $C948,$02 Eat the meat.
N $C94A Stand still, facing out of the screen.
W $C94A,$02 Clear the busy flag.
W $C94C,$02 Set the direction to none.
W $C94E,$02 Show the layout at #R$CC94.
W $C950,$02 Show the layout at #R$CC94.
W $C952,$04,$04 Jump to #R$C94A.
N $C956 Eat the meat, facing into the screen.
W $C956,$02 Set the busy flag.
W $C958,$02 Show the layout at #R$CC40.
W $C95A,$02 Show the layout at #R$CC40.
W $C95C,$02 Show the layout at #R$CC40.
W $C95E,$02 Eat the meat.
N $C960 Stand still, facing into the screen.
W $C960,$02 Clear the busy flag.
W $C962,$02 Set the direction to none.
W $C964,$02 Show the layout at #R$CC40.
W $C966,$02 Show the layout at #R$CC40.
W $C968,$04,$04 Jump to #R$C94A.
N $C96C Run in circles around the Queen's room.
W $C96C,$02 Set the busy flag.
W $C96E,$02 Show the layout at #R$CC94.
W $C970,$02 Show the layout at #R$CBF5.
W $C972,$02 Bark, or skip the next two frames.
W $C974,$02 Show the layout at #R$CBE4.
W $C976,$02 Show the layout at #R$CBF5.
W $C978,$02 Move left.
W $C97A,$02 Show the layout at #R$CC1F.
W $C97C,$02 Show the layout at #R$CC40.
W $C97E,$02 Show the layout at #R$CD01.
W $C980,$02 Bark, or skip the next two frames.
W $C982,$02 Show the layout at #R$CCEE.
W $C984,$02 Show the layout at #R$CD01.
W $C986,$02 Move right.
W $C988,$02 Show the layout at #R$CD2B.
W $C98A,$04,$04 Jump to #R$C96C.

c $C98E Run Script: Corgis
@ $C98E label=Run_Script_Corgis
D $C98E Processes the script up to the next layout, using the positions at
. #R$C8A8. Unless the entity is busy, this may first switch to a different
. script.
  $C98E,$04 Point #REGix at #R$BF15.
  $C992,$03 Call #R$93A4.
  $C995,$06 Continue from the position at #R$C8A8.
  $C99B,$08 Use the first corgi's copies of its target room and its interest in
. the meat.
  $C9A3,$03 Call #R$C9DB.
  $C9A6,$06 Save the new position at #R$C8A8.
  $C9AC,$08 Save the target room and the interest.
N $C9B4 Do the same for the second corgi.
  $C9B4,$04 Point #REGix at #R$BF21.
  $C9B8,$03 Call #R$93A4.
  $C9BB,$06 Continue from the position at *#R$C8A8(#N$C8AA).
  $C9C1,$08 Use the second corgi's copies of its target room and its interest in
. the meat.
  $C9C9,$03 Call #R$C9DB.
  $C9CC,$06 Save the new position at *#R$C8A8(#N$C8AA).
  $C9D2,$08 Save the target room and the interest.
  $C9DA,$01 Return.

c $C9DB Update Corgi
@ $C9DB label=Update_Corgi
D $C9DB Decides what a corgi does next. It wanders between rooms chosen at
. random, until it finds the meat lying in the same room. It then follows the
. meat for a while, even when Flunky carries it away.
R $C9DB IX Address of the state data for the corgi
  $C9DB,$07 Jump to #R$9CCE if the corgi is busy.
  $C9E2,$06 Jump to #R$C9EE if it hasn't been fed in the Queen's room.
  $C9E8,$06 Switch to the script at #R$C96C.
N $C9EE The corgi hasn't been fed yet, so see whether it can find the meat.
@ $C9EE label=Update_Corgi_TestInterest
  $C9EE,$04 Point #REGiy at #R$BF51.
  $C9F2,$06 Jump to #R$CA1A if the corgi isn't interested in the meat.
  $C9F8,$04 Decrease its interest by one.
  $C9FC,$08 Jump to #R$CA72 if the meat is in the kitchen (room #N$0C).
  $CA04,$06 Jump to #R$CA8C if the meat is in a different room, to follow it.
  $CA0A,$07 Jump to #R$CA72 if the meat has been eaten.
  $CA11,$07 Jump to #R$CA38 if Flunky isn't carrying the meat.
  $CA18,$02 Jump to #R$CA46.
N $CA1A The corgi can only notice meat that is lying in the same room.
@ $CA1A label=Update_Corgi_LookForMeat
  $CA1A,$07 Jump to #R$CA72 if the meat has been eaten.
  $CA21,$08 Jump to #R$CA72 if it is in the kitchen.
  $CA29,$06 Jump to #R$CA72 if Flunky is carrying it.
  $CA2F,$09 Jump to #R$CA72 if it is in a different room.
N $CA38 The meat is on the floor.
@ $CA38 label=Update_Corgi_NoticeMeat
  $CA38,$05 Keep the corgi interested for #N$50 more goes.
  $CA3D,$09 Jump to #R$CA8C if the meat is in a different room.
N $CA46 Line the corgi up with the meat first.
@ $CA46 label=Update_Corgi_GoToMeat
  $CA46,$06 Compare the position of the meat with that of the corgi.
  $CA4C,$02 Jump to #R$CA54 if they line up.
  $CA4E,$03 Jump to #R$CB55 if the meat is to the left.
  $CA51,$03 Jump to #R$CB28 to walk right.
N $CA54 The corgi is in line with the meat, so see how deep in the room it is.
@ $CA54 label=Update_Corgi_TestMeatDepth
  $CA54,$08 Jump to #R$CA6C if they are at the same depth.
  $CA5C,$03 Jump to #R$CAF1 if the meat is closer to the front.
  $CA5F,$07 Jump to #R$CAC2 if the meat is more than one step behind.
  $CA66,$06 Switch to the script at #R$C956.
N $CA6C The corgi has reached the meat.
@ $CA6C label=Update_Corgi_EatMeat
  $CA6C,$06 Switch to the script at #R$C940.
N $CA72 Wander from room to room.
@ $CA72 label=Update_Corgi_Wander
  $CA72,$04 Clear the corgi's interest in the meat.
  $CA76,$06 Jump to #R$CA81 if it has no room to go to.
  $CA7C,$05 Jump to #R$CA8C if it isn't there yet.
N $CA81 The corgi also comes here when it finds that something is in the way.
@ $CA81 label=Update_Corgi_ChooseRoom
  $CA81,$09 Pick a room at random, from #N$01 to #N($09), using #R$955A.
  $CA8A,$02 Jump to #R$CA7C.
N $CA8C Head for the room in #REGa.
@ $CA8C label=Update_Corgi_Travel
  $CA8C,$03 Call #R$A221.
  $CA8F,$05 Jump to #R$CB28 if the route is to the right.
  $CA94,$05 Jump to #R$CB55 if the route is to the left.
  $CA99,$04 Jump to #R$CAA1 if the route is through a door at the front.
  $CA9D,$02 Look for a door at the back (#N$81).
  $CA9F,$02 Jump to #R$CAA3.
N $CAA1 The route is through a door at the front.
@ $CAA1 label=Update_Corgi_TravelFrontDoor
  $CAA1,$02 Look for a door at the front (#N$80).
N $CAA3 Line the corgi up with the door before it goes through.
@ $CAA3 label=Update_Corgi_FindDoor
  $CAA3,$03 Call #R$A1C2.
  $CAA6,$0C Jump to #R$CB55 if the middle of the door is to the left.
  $CAB2,$07 Jump to #R$CB28 if it is to the right.
  $CAB9,$06 Jump to #R$CAF1 if the door is at the front.
  $CABF,$03 Jump to #R$CAC2.

c $CAC2 Walk Corgi Away
@ $CAC2 label=Walk_CorgiAway
D $CAC2 Walks a corgi into the screen, through a door if there is one.
R $CAC2 IX Address of the state data for the corgi
  $CAC2,$03 Call #R$96F2.
  $CAC5,$03 Jump to #R$CA81 to go somewhere else if something is in the way.
  $CAC8,$03 Call #R$96F6.
  $CACB,$02 Jump to #R$CAE4 if there is nothing behind it.
  $CACD,$04 Jump to #R$CAE4 if it isn't a door (#N$81).
  $CAD1,$03 Call #R$9763.
  $CAD4,$03 Jump to #R$CB22 if the corgi isn't lined up with the door.
  $CAD7,$04 Set the busy flag, which makes the script use the door.
  $CADB,$03 Call #R$A002.
  $CADE,$06 Switch to the script at #R$C8F0.
N $CAE4 Carry on walking, or start if it isn't already.
@ $CAE4 label=Walk_CorgiAway_SetScript
  $CAE4,$07 Jump to #R$9CCE if it is already walking into the screen.
  $CAEB,$06 Switch to the script at #R$C8D8.

c $CAF1 Walk Corgi Closer
@ $CAF1 label=Walk_CorgiCloser
D $CAF1 Walks a corgi out of the screen, through a door if there is one.
R $CAF1 IX Address of the state data for the corgi
R $CAF1 IY Address of the state data for the entity to start looking from
  $CAF1,$03 Look for something in front using #R$968E.
  $CAF4,$02 Jump to #R$CB09 if there is nothing there.
  $CAF6,$03 Call #R$9763.
  $CAF9,$03 Jump to #R$CB22 if the corgi isn't lined up with it.
  $CAFC,$03 Call #R$A002.
  $CAFF,$04 Set the busy flag, which makes the script use the door.
  $CB03,$06 Switch to the script at #R$C918.
N $CB09 The way is clear, but the corgi can't go past the front of the room.
@ $CB09 label=Walk_CorgiCloser_TestFront
  $CB09,$07 Jump to #R$CA81 to go somewhere else if it is at the front of the
. room.
  $CB10,$05 Jump to #R$CA81 if it has gone past the front of the room.
  $CB15,$07 Jump to #R$9CCE if it is already walking out of the screen.
  $CB1C,$06 Switch to the script at #R$C8E4.

c $CB22 Line Corgi Up With Door
@ $CB22 label=LineUp_CorgiWithDoor
D $CB22 Uses the result of #R$9763 to walk towards the middle of a door.
R $CB22 F Carry flag set if the door is to the left
  $CB22,$03 Jump to #R$CB28 if the door is to the right.
  $CB25,$03 Jump to #R$CB55 to walk left.

c $CB28 Walk Corgi Right
@ $CB28 label=Walk_CorgiRight
D $CB28 Walks a corgi to the right, and into the next room if it reaches the
. edge.
R $CB28 IX Address of the state data for the corgi
  $CB28,$04 Store the right-hand edge of the room in #REGe.
  $CB2C,$08 Jump to #R$CB3C if the player can see this room.
  $CB34,$06 Jump to #R$CB48 if the corgi hasn't reached the edge.
  $CB3A,$02 Jump to #R$CB42.
N $CB3C The player can see this room, so let the corgi walk all the way out of
. view.
@ $CB3C label=Walk_CorgiRight_InView
  $CB3C,$06 Jump to #R$CB48 unless the corgi has gone completely past the edge.
N $CB42 The corgi carries on into the room on the right.
@ $CB42 label=Walk_CorgiRight_NextRoom
  $CB42,$03 Call #R$97F6.
  $CB45,$03 Call #R$9777.
N $CB48 Carry on walking, or start if it isn't already.
@ $CB48 label=Walk_CorgiRight_SetScript
  $CB48,$07 Jump to #R$9CCE if it is already walking right.
  $CB4F,$06 Switch to the script at #R$C8C2.

c $CB55 Walk Corgi Left
@ $CB55 label=Walk_CorgiLeft
D $CB55 Walks a corgi to the left, and into the next room if it reaches the
. edge.
R $CB55 IX Address of the state data for the corgi
  $CB55,$08 Jump to #R$CB64 if the player can't see this room.
  $CB5D,$05 Check whether the corgi has gone completely past the left-hand edge.
  $CB62,$02 Jump to #R$CB69.
N $CB64 The player can't see this room, so the corgi can leave as soon as it
. reaches the edge.
@ $CB64 label=Walk_CorgiLeft_OutOfView
  $CB64,$05 Check whether the corgi has reached the left-hand edge.
N $CB69 The corgi carries on into the room on the left if it has gone far
. enough.
@ $CB69 label=Walk_CorgiLeft_NextRoom
  $CB69,$02 Jump to #R$CB71 if it hasn't.
  $CB6B,$03 Call #R$9818.
  $CB6E,$03 Call #R$9796.
N $CB71 Carry on walking, or start if it isn't already.
@ $CB71 label=Walk_CorgiLeft_SetScript
  $CB71,$07 Jump to #R$9CCE if it is already walking left.
  $CB78,$06 Switch to the script at #R$C8AC.

c $CB7E Feed Corgi
@ $CB7E label=Script_FeedCorgi
D $CB7E Script instruction #N$3C: lets the corgi eat the meat, if it is lying
. within reach. Being fed in the Queen's room makes the corgi stay there.
  $CB7E,$04 Point #REGiy at #R$BF51.
  $CB82,$03 Fetch the second set of flags for the meat.
  $CB85,$02,b$01 Keep only bits 3-4.
  $CB87,$02 Jump to #R$CBA9 if Flunky is carrying the meat, or it is on a
. surface.
  $CB89,$07 Jump to #R$CBA9 if the meat has been eaten already.
  $CB90,$07 Jump to #R$CB9B if this isn't the Queen's room (#N$0B).
  $CB97,$04 Make the corgi stay here from now on.
N $CB9B The corgi eats the meat, and a new piece appears in the kitchen.
@ $CB9B label=Script_FeedCorgi_Eat
  $CB9B,$02 Stash the address of the corgi's state data on the stack.
  $CB9D,$05 Put the meat (#N$0B) back in the kitchen using #R$9445.
  $CBA2,$02 Restore the address of the corgi's state data from the stack.
N $CBA4 #HTML(#AUDIO0(hit.wav)(#INCLUDE(Hit)))
  $CBA4,$05 Request sound #N$06 using #R$D899.
N $CBA9 The corgi forgets about the meat, even if it couldn't eat it.
@ $CBA9 label=Script_FeedCorgi_Finish
  $CBA9,$04 Clear the corgi's interest in the meat.
  $CBAD,$03 Jump to #R$9CCE.

c $CBB0 Make Corgi Bark
@ $CBB0 label=Script_MakeCorgiBark
D $CBB0 Script instruction #N$3D: makes a corgi that has noticed the meat bark,
. one time in four. Otherwise it skips the next two words of the script, which
. hold the bark.
  $CBB0,$06 Jump to #R$CBC6 if the corgi isn't interested in the meat.
  $CBB6,$05 Pick a random number from #N$00 to #N$03 using #R$955A.
  $CBBB,$03 Jump to #R$CBC6 unless it is #N$00.
N $CBBE #HTML(#AUDIO0(bark.wav)(#INCLUDE(Bark)))
  $CBBE,$05 Request sound #N$0E using #R$D899.
  $CBC3,$03 Jump to #R$9CCE.
N $CBC6 The corgi stays quiet this time.
@ $CBC6 label=Script_MakeCorgiBark_Skip
  $CBC6,$04 Skip the next two words of the script.
  $CBCA,$03 Jump to #R$9CCE.

c $CBCD Move Corgi Left
@ $CBCD label=Script_MoveCorgiLeft
D $CBCD Script instruction #N$3A: as #R$9EB8, except that the corgi stays where
. it is one time in five.
  $CBCD,$03 Call #R$CBD9.
  $CBD0,$03 Jump to #R$9EB8.

c $CBD3 Move Corgi Right
@ $CBD3 label=Script_MoveCorgiRight
D $CBD3 Script instruction #N$3B: as #R$9ED2, except that the corgi stays where
. it is one time in five.
  $CBD3,$03 Call #R$CBD9.
  $CBD6,$03 Jump to #R$9ED2.

c $CBD9 Slow Corgi Down
@ $CBD9 label=Slow_CorgiDown
D $CBD9 Returns four times in five. Otherwise the rest of the calling routine is
. abandoned, so that the corgi doesn't move.
  $CBD9,$05 Pick a random number from #N$00 to #N$04 using #R$955A.
  $CBDE,$02 Return unless it is #N$00.
  $CBE0,$01 Discard the return address.
  $CBE1,$03 Jump to #R$9CCE.

b $CBE4 Graphic Layout: Corgis
@ $CBE4 label=GraphicLayout_Corgis
D $CBE4 The corgis on wheels, seen from each side (#R$CBF5 and #R$CD01) and end
. on (#R$CC40 and #R$CC94).
N $CBE4 #UDGTABLE
. { #LAYOUT$E4,$CB,$05,$10,$0C,$05,$04(layout-cbe4) }
. UDGTABLE#
  $CBE4,$02 Set the graphic set to #R$EA9D(#N$04).
  $CBE6,$03 Draw tile #N$74 in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $CBE9,$03 Draw tile #N$75 in bright yellow ink on black paper (#N$46), then
. move left by #N$01 and down by #N($01), taking the paper from the background.
  $CBEC,$03 Draw tile #N$76 in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $CBEF,$03 Draw tile #N$00 in yellow ink on yellow paper (#N$36), then move
. right by #N$01.
  $CBF2,$03 Jump to the layout at #R$CC03.
N $CBF5 #UDGTABLE
. { #LAYOUT$F5,$CB,$05,$10,$0C,$05,$04(layout-cbf5) }
. UDGTABLE#
  $CBF5,$02 Set the graphic set to #R$EA9D(#N$04).
  $CBF7,$03 Move the cursor right by #N$01.
  $CBFA,$03 Draw tile #N$59 in yellow ink on black paper (#N$06), then move left
. by #N$01 and down by #N($01), taking the paper from the background.
  $CBFD,$03 Draw tile #N$5A in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $CC00,$03 Draw tile #N$5B in yellow ink on black paper (#N$06), then move
. right by #N($01), keeping black paper.
N $CC03 #UDGTABLE
. { #LAYOUT$03,$CC,$04,$0F,$0C,$04,$03(layout-cc03) }
. UDGTABLE#
  $CC03,$03 Draw tile #N$5C in bright yellow ink on black paper (#N$46), then
. move right by #N($01), taking the paper from the background.
  $CC06,$03 Draw tile #N$5D in bright yellow ink on black paper (#N$46), then
. move right by #N($01), taking the paper from the background.
  $CC09,$03 Draw tile #N$5E in yellow ink on black paper (#N$06), then move left
. by #N$03 and down by #N($01), taking the paper from the background.
  $CC0C,$03 Draw tile #N$5F in bright yellow ink on black paper (#N$46), then
. move right by #N($01), taking the paper from the background.
  $CC0F,$03 Draw tile #N$60 in bright yellow ink on black paper (#N$46), then
. move right by #N($01), taking the paper from the background.
  $CC12,$03 Draw tile #N$61 in bright yellow ink on black paper (#N$46), then
. move right by #N($01), taking the paper from the background.
  $CC15,$03 Draw tile #N$62 in yellow ink on black paper (#N$06), then move left
. by #N$03 and down by #N($01), taking the paper from the background.
  $CC18,$03 Draw tile #N$63 in red ink on black paper (#N$02), then move right
. by #N($03), taking the paper from the background.
  $CC1B,$03 Draw tile #N$63 in red ink on black paper (#N$02), then move right
. by #N($01), taking the paper from the background.
  $CC1E,$01 Load the stored coordinates and return.
N $CC1F #UDGTABLE
. { #LAYOUT$1F,$CC,$04,$10,$0C,$04,$04(layout-cc1f) }
. UDGTABLE#
  $CC1F,$02 Set the graphic set to #R$EA9D(#N$04).
  $CC21,$03 Move the cursor right by #N$01.
  $CC24,$03 Draw tile #N$59 in yellow ink on black paper (#N$06), then move left
. by #N$01 and down by #N($01), taking the paper from the background.
  $CC27,$03 Draw tile #N$5A in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $CC2A,$03 Draw tile #N$5B in yellow ink on black paper (#N$06), then move
. right by #N($01), keeping black paper.
  $CC2D,$03 Draw tile #N$5C in bright yellow ink on black paper (#N$46), then
. move right by #N($01), taking the paper from the background.
  $CC30,$03 Draw tile #N$66 in bright yellow ink on black paper (#N$46), then
. move left by #N$02 and down by #N($01), taking the paper from the background.
  $CC33,$03 Draw tile #N$5F in bright yellow ink on black paper (#N$46), then
. move right by #N($01), taking the paper from the background.
  $CC36,$03 Draw tile #N$65 in bright yellow ink on black paper (#N$46), then
. move left by #N$01 and down by #N($01), taking the paper from the background.
  $CC39,$03 Draw tile #N$63 in red ink on black paper (#N$02), then move right
. by #N($01), taking the paper from the background.
  $CC3C,$03 Draw tile #N$63 in red ink on black paper (#N$02), then move right
. by #N($01), taking the paper from the background.
  $CC3F,$01 Load the stored coordinates and return.
N $CC40 #UDGTABLE
. { #LAYOUT$40,$CC,$04,$10,$0C,$03,$04(layout-cc40) }
. UDGTABLE#
  $CC40,$02 Set the graphic set to #R$EA9D(#N$04).
  $CC42,$03 Draw tile #N$67 in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $CC45,$03 Draw tile #N$68 in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $CC48,$03 Draw tile #N$67 in yellow ink on black paper, mirrored (#N$86), then
. move left by #N$02 and down by #N($01), taking the paper from the background.
  $CC4B,$03 Draw tile #N$69 in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $CC4E,$03 Draw tile #N$6A in bright yellow ink on black paper (#N$46), then
. move right by #N($01), taking the paper from the background.
  $CC51,$03 Draw tile #N$69 in yellow ink on black paper, mirrored (#N$86), then
. move left by #N$01 and down by #N($01), taking the paper from the background.
  $CC54,$03 Draw tile #N$6B in bright yellow ink on black paper (#N$46), then
. move left by #N$01 and down by #N($01), taking the paper from the background.
  $CC57,$03 Draw tile #N$6C in red ink on black paper (#N$02), then move right
. by #N($01), taking the paper from the background.
  $CC5A,$03 Draw tile #N$72 in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $CC5D,$03 Draw tile #N$6C in red ink on black paper, mirrored (#N$82), then
. move right by #N($01), taking the paper from the background.
  $CC60,$01 Load the stored coordinates and return.
N $CC61 #UDGTABLE
. { #LAYOUT$61,$CC,$04,$10,$0A,$03,$05(layout-cc61) }
. UDGTABLE#
  $CC61,$03 Move the cursor up by #N$02.
  $CC64,$03 Jump to the layout at #R$CC6A.
N $CC67 #UDGTABLE
. { #LAYOUT$67,$CC,$04,$10,$0B,$03,$05(layout-cc67) }
. UDGTABLE#
  $CC67,$03 Move the cursor up by #N$01.
N $CC6A #UDGTABLE
. { #LAYOUT$6A,$CC,$04,$10,$0C,$03,$05(layout-cc6a) }
. UDGTABLE#
  $CC6A,$02 Set the graphic set to #R$EA9D(#N$04).
  $CC6C,$03 Draw tile #N$67 in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $CC6F,$03 Draw tile #N$68 in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $CC72,$03 Draw tile #N$67 in yellow ink on black paper, mirrored (#N$86), then
. move left by #N$02 and down by #N($01), taking the paper from the background.
  $CC75,$03 Draw tile #N$71 in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $CC78,$03 Draw tile #N$6A in bright yellow ink on black paper (#N$46), then
. move right by #N($01), taking the paper from the background.
  $CC7B,$03 Draw tile #N$71 in yellow ink on black paper, mirrored (#N$86), then
. move left by #N$02 and down by #N($01), taking the paper from the background.
  $CC7E,$03 Draw tile #N$6F in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $CC81,$03 Draw tile #N$00 in yellow ink on yellow paper (#N$36), then move
. right by #N$01.
  $CC84,$03 Draw tile #N$6F in yellow ink on black paper, mirrored (#N$86), then
. move left by #N$01 and down by #N($01), taking the paper from the background.
  $CC87,$03 Draw tile #N$6B in bright yellow ink on black paper (#N$46), then
. move left by #N$01 and down by #N($01), taking the paper from the background.
  $CC8A,$03 Draw tile #N$6C in red ink on black paper (#N$02), then move right
. by #N($01), taking the paper from the background.
  $CC8D,$03 Draw tile #N$72 in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $CC90,$03 Draw tile #N$6C in red ink on black paper, mirrored (#N$82), then
. move right by #N($01), taking the paper from the background.
  $CC93,$01 Load the stored coordinates and return.
N $CC94 #UDGTABLE
. { #LAYOUT$94,$CC,$04,$10,$0C,$03,$04(layout-cc94) }
. UDGTABLE#
  $CC94,$02 Set the graphic set to #R$EA9D(#N$04).
  $CC96,$03 Draw tile #N$67 in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $CC99,$03 Draw tile #N$68 in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $CC9C,$03 Draw tile #N$67 in yellow ink on black paper, mirrored (#N$86), then
. move left by #N$02 and down by #N($01), taking the paper from the background.
  $CC9F,$03 Draw tile #N$6D in white ink on black paper (#N$07), then move right
. by #N($01), taking the paper from the background.
  $CCA2,$03 Draw tile #N$6E in yellow ink on black paper (#N$06), then move
. right by #N($01), keeping black paper.
  $CCA5,$03 Draw tile #N$6D in white ink on black paper, mirrored (#N$87), then
. move left by #N$02 and down by #N($01), taking the paper from the background.
  $CCA8,$03 Draw tile #N$6F in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $CCAB,$03 Draw tile #N$70 in bright yellow ink on black paper (#N$46), then
. move right by #N($01), keeping black paper.
  $CCAE,$03 Draw tile #N$6F in yellow ink on black paper, mirrored (#N$86), then
. move left by #N$02 and down by #N($01), taking the paper from the background.
  $CCB1,$03 Draw tile #N$6C in red ink on black paper (#N$02), then move right
. by #N($01), taking the paper from the background.
  $CCB4,$03 Draw tile #N$72 in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $CCB7,$03 Draw tile #N$6C in red ink on black paper, mirrored (#N$82), then
. move right by #N($01), taking the paper from the background.
  $CCBA,$01 Load the stored coordinates and return.
N $CCBB #UDGTABLE
. { #LAYOUT$BB,$CC,$04,$10,$0A,$03,$05(layout-ccbb) }
. UDGTABLE#
  $CCBB,$03 Move the cursor up by #N$02.
  $CCBE,$03 Jump to the layout at #R$CCC4.
N $CCC1 #UDGTABLE
. { #LAYOUT$C1,$CC,$04,$10,$0B,$03,$05(layout-ccc1) }
. UDGTABLE#
  $CCC1,$03 Move the cursor up by #N$01.
N $CCC4 #UDGTABLE
. { #LAYOUT$C4,$CC,$04,$10,$0C,$03,$05(layout-ccc4) }
. UDGTABLE#
  $CCC4,$02 Set the graphic set to #R$EA9D(#N$04).
  $CCC6,$03 Draw tile #N$67 in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $CCC9,$03 Draw tile #N$68 in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $CCCC,$03 Draw tile #N$67 in yellow ink on black paper, mirrored (#N$86), then
. move left by #N$02 and down by #N($01), taking the paper from the background.
  $CCCF,$03 Draw tile #N$6D in white ink on black paper (#N$07), then move right
. by #N($01), taking the paper from the background.
  $CCD2,$03 Draw tile #N$6E in yellow ink on black paper (#N$06), then move
. right by #N($01), keeping black paper.
  $CCD5,$03 Draw tile #N$6D in white ink on black paper, mirrored (#N$87), then
. move left by #N$02 and down by #N($01), taking the paper from the background.
  $CCD8,$03 Draw tile #N$6C in red ink on black paper (#N$02), then move right
. by #N($01), taking the paper from the background.
  $CCDB,$03 Draw tile #N$70 in bright yellow ink on black paper (#N$46), then
. move right by #N($01), keeping black paper.
  $CCDE,$03 Draw tile #N$6C in red ink on black paper, mirrored (#N$82), then
. move left by #N$01 and down by #N($01), taking the paper from the background.
  $CCE1,$03 Draw tile #N$73 in bright yellow ink on black paper (#N$46), then
. move left by #N$01 and down by #N($01), taking the paper from the background.
  $CCE4,$03 Draw tile #N$6C in red ink on black paper (#N$02), then move right
. by #N($01), taking the paper from the background.
  $CCE7,$03 Draw tile #N$72 in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $CCEA,$03 Draw tile #N$6C in red ink on black paper, mirrored (#N$82), then
. move right by #N($01), taking the paper from the background.
  $CCED,$01 Load the stored coordinates and return.
N $CCEE #UDGTABLE
. { #LAYOUT$EE,$CC,$04,$10,$0C,$05,$04(layout-ccee) }
. UDGTABLE#
  $CCEE,$03 Process the nested layout at #R$CD01, then return to the base
. coordinates.
  $CCF1,$03 Move the cursor right by #N$03.
  $CCF4,$03 Draw tile #N$75 in bright yellow ink on black paper, mirrored
. (#N$C6), then move right by #N($01), keeping black paper.
  $CCF7,$03 Draw tile #N$74 in yellow ink on black paper, mirrored (#N$86), then
. move left by #N$01 and down by #N($01), taking the paper from the background.
  $CCFA,$03 Draw tile #N$00 in yellow ink on yellow paper, mirrored (#N$B6),
. then move right by #N$01.
  $CCFD,$03 Draw tile #N$76 in yellow ink on black paper, mirrored (#N$86), then
. move right by #N($01), keeping black paper.
  $CD00,$01 Load the stored coordinates and return.
N $CD01 #UDGTABLE
. { #LAYOUT$01,$CD,$04,$10,$0C,$05,$04(layout-cd01) }
. UDGTABLE#
  $CD01,$02 Set the graphic set to #R$EA9D(#N$04).
  $CD03,$03 Move the cursor right by #N$03.
  $CD06,$03 Draw tile #N$59 in yellow ink on black paper, mirrored (#N$86), then
. move left by #N$03 and down by #N($01), taking the paper from the background.
  $CD09,$03 Draw tile #N$5E in yellow ink on black paper, mirrored (#N$86), then
. move right by #N($01), taking the paper from the background.
  $CD0C,$03 Draw tile #N$5D in bright yellow ink on black paper, mirrored
. (#N$C6), then move right by #N($01), taking the paper from the background.
  $CD0F,$03 Draw tile #N$5C in bright yellow ink on black paper, mirrored
. (#N$C6), then move right by #N($01), taking the paper from the background.
  $CD12,$03 Draw tile #N$5B in bright yellow ink on black paper, mirrored
. (#N$C6), then move right by #N($01), keeping black paper.
  $CD15,$03 Draw tile #N$5A in yellow ink on black paper, mirrored (#N$86), then
. move left by #N$04 and down by #N($01), taking the paper from the background.
  $CD18,$03 Draw tile #N$62 in yellow ink on black paper, mirrored (#N$86), then
. move right by #N($01), taking the paper from the background.
  $CD1B,$03 Draw tile #N$61 in bright yellow ink on black paper, mirrored
. (#N$C6), then move right by #N($01), taking the paper from the background.
  $CD1E,$03 Draw tile #N$60 in bright yellow ink on black paper, mirrored
. (#N$C6), then move right by #N($01), taking the paper from the background.
  $CD21,$03 Draw tile #N$5F in bright yellow ink on black paper, mirrored
. (#N$C6), then move left by #N$03 and down by #N($01), taking the paper from
. the background.
  $CD24,$03 Draw tile #N$63 in red ink on black paper (#N$02), then move right
. by #N($03), taking the paper from the background.
  $CD27,$03 Draw tile #N$63 in red ink on black paper (#N$02), then move right
. by #N($03), taking the paper from the background.
  $CD2A,$01 Load the stored coordinates and return.
N $CD2B #UDGTABLE
. { #LAYOUT$2B,$CD,$04,$11,$0C,$04,$04(layout-cd2b) }
. UDGTABLE#
  $CD2B,$02 Set the graphic set to #R$EA9D(#N$04).
  $CD2D,$03 Move the cursor right by #N$03.
  $CD30,$03 Draw tile #N$59 in yellow ink on black paper, mirrored (#N$86), then
. move left by #N$02 and down by #N($01), taking the paper from the background.
  $CD33,$03 Draw tile #N$66 in yellow ink on black paper, mirrored (#N$86), then
. move right by #N($01), taking the paper from the background.
  $CD36,$03 Draw tile #N$5C in bright yellow ink on black paper, mirrored
. (#N$C6), then move right by #N($01), taking the paper from the background.
  $CD39,$03 Draw tile #N$5B in bright yellow ink on black paper, mirrored
. (#N$C6), then move right by #N($01), keeping black paper.
  $CD3C,$03 Draw tile #N$5A in yellow ink on black paper, mirrored (#N$86), then
. move left by #N$02 and down by #N($01), taking the paper from the background.
  $CD3F,$03 Draw tile #N$65 in bright yellow ink on black paper, mirrored
. (#N$C6), then move right by #N($01), taking the paper from the background.
  $CD42,$03 Draw tile #N$5F in bright yellow ink on black paper, mirrored
. (#N$C6), then move left by #N$01 and down by #N($01), taking the paper from
. the background.
  $CD45,$03 Draw tile #N$63 in red ink on black paper (#N$02), then move right
. by #N($01), taking the paper from the background.
  $CD48,$03 Draw tile #N$63 in red ink on black paper (#N$02), then move right
. by #N($03), taking the paper from the background.
  $CD4B,$01 Load the stored coordinates and return.

b $CD4C Simple State Data: Level 4
@ $CD4C label=SimpleStateData_LevelFour
D $CD4C Six bytes for each entity: the room, the depth, the address of the
. graphic layout, and the y- and x-coordinates.
  $CD4C,$6C,$06
  $CDB8,$01 Terminator.

b $CDB9 Complex State Data: Level 4
@ $CDB9 label=ComplexStateData_LevelFour
D $CDB9 Twelve bytes for each entity: the room, the depth, the address of the
. graphic layout, the positions of the top, left, bottom and right edges, the
. type, two sets of flags, and then one byte for the direction (bits 0-3) and
. the sides that it can be touched from (bits 4-7). For a door, the first set of
. flags is the room that it leads to.
  $CDB9,$0C Fireplace in room #N($02), using the layout at #R$7B48.
  $CDC5,$0C Scenery in room #N($02), using the layout at #R$79BF.
  $CDD1,$0C Fireplace in room #N($06), using the layout at #R$7B48.
  $CDDD,$0C Scenery in room #N($03), using the layout at #R$79BF.
  $CDE9,$0C Scenery in room #N($03), using the layout at #R$79BF.
  $CDF5,$0C Scenery in room #N($04), using the layout at #R$79BF.
  $CE01,$0C Scenery in room #N($04), using the layout at #R$79BF.
  $CE0D,$0C Scenery in room #N($05), using the layout at #R$79BF.
  $CE19,$0C Scenery in room #N($05), using the layout at #R$79BF.
  $CE25,$0C Scenery in room #N($06), using the layout at #R$79BF.
  $CE31,$0C Open autograph book, using the layout at #R$84F0.
@ $CE3D label=StateData_Wig
  $CE3D,$0C Wig in room #N($02), using the layout at #R$D822.
@ $CE49 label=StateData_Diana
  $CE49,$0C Diana in room #N($06), using the layout at #R$D522.
  $CE55,$0C Scenery in room #N($06), using the layout at #R$796E.
  $CE61,$0C Table in front of Diana in room #N($06), using the layout at
. #R$79E5.
@ $CE6D label=StateData_Charles
  $CE6D,$0C Charles in room #N($02), using the layout at #R$D098.
  $CE79,$0C Flunky in room #N($01), using the layout at #R$71B8.
@ $CE85 label=StateData_Guard_LevelFour
  $CE85,$0C Guard in room #N($01), using the layout at #R$A9E8.
@ $CE91 label=StateData_Bat
  $CE91,$0C Bat for the polo balls in room #N($02), using the layout at #R$796F.
  $CE9D,$0C Clock that shows the time left in room #N($02), using the layout at
. #R$79C6.
@ $CEA9 label=StateData_Gun
  $CEA9,$0C Gun in room #N($06), using the layout at #R$7978.
@ $CEB5 label=StateData_FirstPoloBall
  $CEB5,$0C First polo ball in room #N($03), using the layout at #R$79A7.
@ $CEC1 label=StateData_SecondPoloBall
  $CEC1,$0C Second polo ball in room #N($04), using the layout at #R$79B3.
@ $CECD label=StateData_ThirdPoloBall
  $CECD,$0C Third polo ball in room #N($05), using the layout at #R$79AD.
  $CED9,$0C Matches, using the layout at #R$79DC.
@ $CEE5 label=StateData_AutographBook_LevelFour
  $CEE5,$0C Autograph book, using the layout at #R$79D3.
  $CEF1,$0C Mark of a polo ball's blow, using the layout at #R$7F50.
  $CEFD,$0C Door at the front back to room #N$03 of level #N($01), in room #N$01
. using the layout at #R$7CFF.
  $CF09,$01 Terminator.

b $CF0A Room Data: Level 4
@ $CF0A label=RoomData_Level4
D $CF0A Five bytes for each room, copied to #R$6D9F by #R$9394: the
. number of depth levels, then the left, right, top and bottom edges of
. the room in character cells. Each picture is drawn by the game's own
. routines: #R$89A2, #R$9394, #R$93CA, #R$9374, #R$9836 and #R$94A5.
N $CF0A #UDGTABLE { #ROOM$04,$00(level-4-room-00) } UDGTABLE#
  $CF0A,$05 Room #N$00 (the open book).
N $CF0F #UDGTABLE { #ROOM$04,$01(level-4-room-01) } UDGTABLE#
  $CF0F,$05 Room #N$01.
N $CF14 #UDGTABLE { #ROOM$04,$02(level-4-room-02) } UDGTABLE#
  $CF14,$05 Room #N$02.
N $CF19 #UDGTABLE { #ROOM$04,$03(level-4-room-03) } UDGTABLE#
  $CF19,$05 Room #N$03.
N $CF1E #UDGTABLE { #ROOM$04,$04(level-4-room-04) } UDGTABLE#
  $CF1E,$05 Room #N$04.
N $CF23 #UDGTABLE { #ROOM$04,$05(level-4-room-05) } UDGTABLE#
  $CF23,$05 Room #N$05.
N $CF28 #UDGTABLE { #ROOM$04,$06(level-4-room-06) } UDGTABLE#
  $CF28,$05 Room #N$06.

b $CF2D Connected Rooms: Level 4
@ $CF2D label=ConnectedRooms_LevelFour
D $CF2D Pairs of rooms that are next to each other, and then pairs that are
. joined by a door.
  $CF2D,$0E,$02 Rooms on the left and the right.
  $CF3B,$02 Rooms with the door at the back and the front.

g $CF3D Script Position: Charles
@ $CF3D label=ScriptPosition_Charles
D $CF3D The next word of Charles's script to process.
W $CF3D,$02

b $CF3F Script Data: Charles
@ $CF3F label=ScriptData_Charles
D $CF3F Charles, who asks for his polo balls. See #R$9C2C for the instructions.
N $CF3F Rock on the horse, waiting for Flunky.
W $CF3F,$02 Set the busy flag.
W $CF41,$04,$04 Start a loop with #N$12 repeats.
W $CF45,$02 Show the layout at #R$D06E.
W $CF47,$02 End the loop.
W $CF49,$02 Clear the busy flag.
W $CF4B,$02 Show the layout at #R$D06E.
W $CF4D,$02 Decide whether to react.
W $CF4F,$04,$04 Jump to #R$CF3F.
N $CF53 Swing the mallet.
W $CF53,$02 Set the busy flag.
W $CF55,$04,$04 Start a loop with #N$0A repeats.
W $CF59,$02 Show the layout at #R$D06E.
W $CF5B,$02 End the loop.
W $CF5D,$02 Show the layout at #R$D077.
W $CF5F,$02 Show the layout at #R$D077.
W $CF61,$02 Show the layout at #R$D080.
W $CF63,$02 Try to hit the ball.
W $CF65,$04,$04 Jump to #R$CF3F.

c $CF69 Run Script: Charles
@ $CF69 label=Run_Script_Charles
D $CF69 Processes the script up to the next layout, using the position at
. #R$CF3D.
  $CF69,$04 Point #REGix at #R$CE6D.
  $CF6D,$06 Continue from the position at #R$CF3D.
  $CF73,$03 Call #R$CF7D.
  $CF76,$06 Save the new position at #R$CF3D.
  $CF7C,$01 Return.
@ $CF7D label=Run_Script_Charles_Next
  $CF7D,$03 Jump to #R$9CCE.

c $CF80 Update Charles
@ $CF80 label=Script_UpdateCharles
D $CF80 Script instruction #N$47: lets Charles react to Flunky. He asks for his
. polo balls, then asks for one to be placed, and signs the book once he has hit
. all three and it is on the ground in front of him.
  $CF80,$08 Jump to #R$9CCE if Charles is busy.
  $CF88,$03 Return if he has already signed the book.
  $CF8B,$04 Jump to #R$CFA9 if he has already asked for his polo balls.
  $CF8F,$08 Jump to #R$9CCE if Flunky isn't in room #N$02.
  $CF97,$06 Start the timer with #N$0259 using #R$9279.
  $CF9D,$03 Jump to #R$9CCE if another task has already been started.
  $CFA0,$04 Show that he has asked for his polo balls.
  $CFA4,$02 Use message #N$0B ("Flunky get my polo balls").
  $CFA6,$03 Jump to #R$CFC3.
N $CFA9 Charles has asked for his polo balls, so see whether Flunky has brought
. one.
@ $CFA9 label=Script_UpdateCharles_FirstBall
  $CFA9,$06 Jump to #R$CFD1 if he has already asked Flunky to place the ball.
  $CFAF,$07 Jump to #R$CFD1 if Flunky isn't carrying a polo ball (#N$0E).
  $CFB6,$07 Jump to #R$CFD1 if Flunky isn't in room #N$02.
  $CFBD,$04 Show that he has asked Flunky to place the ball.
  $CFC1,$02 Use message #N$0C ("Place the ball for me").
N $CFC3 Every message from Charles is printed in the same place.
@ $CFC3 label=Script_UpdateCharles_Speak
  $CFC3,$01 Stash the script pointer on the stack.
  $CFC4,$09 Print the message at #N$5AC0 (attribute buffer) using #R$DA88.
  $CFCD,$01 Restore the script pointer from the stack.
  $CFCE,$03 Jump to #R$9CCE.
N $CFD1 See whether there is a ball for Charles to hit.
@ $CFD1 label=Script_UpdateCharles_TestBalls
  $CFD1,$07 Jump to #R$CFE5 if he has hit all three polo balls.
  $CFD8,$03 Call #R$D02C.
  $CFDB,$04 Jump to #R$9CCE if there isn't a ball in front of him.
  $CFDF,$06 Switch to the script at #R$CF53.
N $CFE5 Look for the autograph book.
@ $CFE5 label=Script_UpdateCharles_TestBook
  $CFE5,$04 Point #REGiy at #R$CEE5.
  $CFE9,$05 Check whether it is in front of him using #R$D047, with only one
. object to look at.
  $CFEE,$04 Jump to #R$9CCE if it isn't.
  $CFF2,$03 Call #R$928D.
  $CFF5,$08 Sign autograph #N$04 using #R$8003.
  $CFFD,$04 Show that he has signed the book.
  $D001,$03 Jump to #R$9CCE.

c $D004 Hit Polo Ball
@ $D004 label=Script_HitPoloBall
D $D004 Script instruction #N$48: gives Charles an even chance of hitting a polo
. ball that is in front of him. Otherwise he swings again.
  $D004,$03 Call #R$D02C.
  $D007,$04 Jump to #R$9CCE if the ball has gone.
  $D00B,$05 Pick a random number from #N$00 to #N$01 using #R$955A.
  $D010,$03 Jump to #R$D019 if it is #N$00.
  $D013,$06 Switch to the script at #R$CF53 to swing again.
N $D019 Charles has hit the ball.
@ $D019 label=Script_HitPoloBall_Hit
  $D019,$04 Send the ball flying to the left.
  $D01D,$07 Add one to the number of balls hit at *#R$6DB2.
N $D024 #HTML(#AUDIO0(polo-ball-hit.wav)(#INCLUDE(PoloBallHit)))
  $D024,$05 Request sound #N$07 using #R$D899.
  $D029,$03 Jump to #R$9CCE.

c $D02C Find Placed Ball
@ $D02C label=Find_PlacedBall
D $D02C Looks for a polo ball on the ground where Charles can hit it. #R$D047
. can be used to look for another object there.
R $D02C O:A Non-zero if one was found
R $D02C O:IY Address of the state data for the object that was found
  $D02C,$0B Jump to #R$D06C if Flunky is standing at the same depth.
  $D037,$07 Jump to #R$D06C if Flunky isn't in room #N$02.
  $D03E,$02 There are three polo balls to check.
  $D040,$04 Point #REGiy at #R$CEB5.
  $D044,$03 Each entity uses #N($000C,$04,$04) bytes.
N $D047 This entry point looks at #REGb objects, starting from the one at
. #REGiy.
@ $D047 label=Find_PlacedBall_Loop
  $D047,$06 Jump to #R$D068 if this one is being carried.
  $D04D,$07 Jump to #R$D068 if it isn't in room #N$02.
  $D054,$07 Jump to #R$D068 if it is too far to the right.
  $D05B,$07 Jump to #R$D068 if it is too far to the left.
  $D062,$06 Return if it is at depth #N$03.
@ $D068 label=Find_PlacedBall_Next
  $D068,$02 Move on to the next entity.
  $D06A,$02 Decrease the counter by one and loop back to #R$D047 until all of
. them have been checked.
N $D06C There is nothing for Charles to hit.
@ $D06C label=Find_PlacedBall_Fail
  $D06C,$01 Show that nothing was found.
  $D06D,$01 Return.

b $D06E Graphic Layout: Charles
@ $D06E label=GraphicLayout_Charles
D $D06E Charles on his rocking horse, with the mallet raised to either side
. (#R$D06E and #R$D077) and lowered (#R$D080). The portrait at #R$7A9D uses
. #R$D0D0, and he signs the book at #R$8443.
N $D06E #UDGTABLE
. { #LAYOUT$6E,$D0,$05,$0D,$06,$0A,$0B(layout-d06e) }
. UDGTABLE#
  $D06E,$03 Process the nested layout at #R$D089, then return to the base
. coordinates.
  $D071,$03 Process the nested layout at #R$D121, then return to the base
. coordinates.
  $D074,$03 Jump to the layout at #R$D173.
N $D077 #UDGTABLE
. { #LAYOUT$77,$D0,$05,$0F,$06,$0C,$0B(layout-d077) }
. UDGTABLE#
  $D077,$03 Process the nested layout at #R$D089, then return to the base
. coordinates.
  $D07A,$03 Process the nested layout at #R$D121, then return to the base
. coordinates.
  $D07D,$03 Jump to the layout at #R$D18F.
N $D080 #UDGTABLE
. { #LAYOUT$80,$D0,$05,$0F,$05,$08,$0C(layout-d080) }
. UDGTABLE#
  $D080,$03 Process the nested layout at #R$D089, then return to the base
. coordinates.
  $D083,$03 Process the nested layout at #R$D10C, then return to the base
. coordinates.
  $D086,$03 Jump to the layout at #R$D1A8.
N $D089 #UDGTABLE
. { #LAYOUT$89,$D0,$05,$0F,$0B,$08,$06(layout-d089) }
. UDGTABLE#
  $D089,$0F,$0F Increment the index and jump to one of #R$D098, #R$D0BB,
. #R$D0BB, #R$D098, #R$D0A7, #R$D0A9.
N $D098 #UDGTABLE
. { #LAYOUT$98,$D0,$05,$10,$0C,$08,$05(layout-d098) }
. UDGTABLE#
  $D098,$03 Process the nested layout at #R$D1BB, then return to the base
. coordinates.
  $D09B,$03 Move the cursor right by #N$05.
  $D09E,$03 Process the nested layout at #R$D1D0, then return to the base
. coordinates.
  $D0A1,$03 Move the cursor right by #N$03 and down by #N$01.
  $D0A4,$03 Jump to the layout at #R$D1E3.
N $D0A7 #UDGTABLE
. { #LAYOUT$A7,$D0,$05,$11,$0B,$08,$06(layout-d0a7) }
. UDGTABLE#
N $D0A7 #HTML(#AUDIO0(open-door.wav)(#INCLUDE(OpenDoor)))
  $D0A7,$02 Queue sound #N$11.
N $D0A9 #UDGTABLE
. { #LAYOUT$A9,$D0,$05,$11,$0B,$08,$06(layout-d0a9) }
. UDGTABLE#
  $D0A9,$03 Move the cursor right by #N$01 and up by #N$01 and store it as the
. base coordinates.
  $D0AC,$03 Process the nested layout at #R$D1BB, then return to the base
. coordinates.
  $D0AF,$03 Move the cursor right by #N$05 and down by #N$02.
  $D0B2,$03 Process the nested layout at #R$D1D0, then return to the base
. coordinates.
  $D0B5,$03 Move the cursor right by #N$03 and down by #N$01.
  $D0B8,$03 Jump to the layout at #R$D25A.
N $D0BB #UDGTABLE
. { #LAYOUT$BB,$D0,$05,$0F,$0B,$08,$06(layout-d0bb) }
. UDGTABLE#
  $D0BB,$03 Move the cursor left by #N$01 and up by #N$01 and store it as the
. base coordinates.
  $D0BE,$03 Move the cursor down by #N$02.
  $D0C1,$03 Process the nested layout at #R$D1BB, then return to the base
. coordinates.
  $D0C4,$03 Move the cursor right by #N$05.
  $D0C7,$03 Process the nested layout at #R$D1D0, then return to the base
. coordinates.
  $D0CA,$03 Move the cursor right by #N$03 and down by #N$01.
  $D0CD,$03 Jump to the layout at #R$D21A.
N $D0D0 #UDGTABLE
. { #LAYOUT$D0,$D0,$05,$10,$0C,$04,$05(layout-d0d0) }
. UDGTABLE#
  $D0D0,$02 Set the graphic set to #R$FE8D(#N$0A).
  $D0D2,$03 Draw tile #N$01 in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $D0D5,$03 Draw tile #N$02 in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $D0D8,$03 Draw tile #N$03 in blue ink on black paper (#N$01), then move left
. by #N$02 and down by #N($01), taking the paper from the background.
  $D0DB,$03 Draw tile #N$04 in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $D0DE,$03 Draw tile #N$06 in black ink on yellow paper (#N$30), then move
. right by #N$01.
  $D0E1,$03 Draw tile #N$06 in black ink on yellow paper, mirrored (#N$B0), then
. move right by #N$01.
  $D0E4,$03 Draw tile #N$04 in yellow ink on black paper, mirrored (#N$86), then
. move left by #N$03 and down by #N($01), taking the paper from the background.
  $D0E7,$03 Draw tile #N$05 in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $D0EA,$03 Draw tile #N$07 in black ink on yellow paper (#N$30), then move
. right by #N$01.
  $D0ED,$03 Draw tile #N$07 in black ink on yellow paper, mirrored (#N$B0), then
. move right by #N$01.
  $D0F0,$03 Draw tile #N$05 in yellow ink on black paper, mirrored (#N$86), then
. move left by #N$03 and down by #N($01), taking the paper from the background.
  $D0F3,$03 Draw tile #N$08 in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $D0F6,$03 Draw tile #N$09 in blue ink on yellow paper (#N$31), then move right
. by #N$01.
  $D0F9,$03 Draw tile #N$09 in blue ink on yellow paper, mirrored (#N$B1), then
. move right by #N$01.
  $D0FC,$03 Draw tile #N$08 in blue ink on black paper, mirrored (#N$81), then
. move left by #N$03 and down by #N($01), taking the paper from the background.
  $D0FF,$03 Draw tile #N$0D in yellow ink on black paper, mirrored (#N$86), then
. move right by #N($01), taking the paper from the background.
  $D102,$03 Draw tile #N$0C in bright blue ink on black paper (#N$41), then move
. right by #N($01), keeping black paper.
  $D105,$03 Draw tile #N$18 in bright blue ink on black paper (#N$41), then move
. right by #N($01), keeping black paper.
  $D108,$03 Draw tile #N$0A in blue ink on black paper, mirrored (#N$81), then
. move right by #N($01), taking the paper from the background.
  $D10B,$01 Load the stored coordinates and return.
N $D10C #UDGTABLE
. { #LAYOUT$0C,$D1,$0A,$12,$06,$04,$09(layout-d10c) }
. UDGTABLE#
  $D10C,$03 Move the cursor up by #N$01 and store it as the base coordinates.
  $D10F,$03 Move the cursor right by #N$03 and down by #N$01.
  $D112,$03 Draw tile #N$00 in green ink on green paper (#N$24), then move down
. by #N$01.
  $D115,$03 Draw tile #N$10 in bright green ink on black paper (#N$44), then
. move down by #N($01), taking the paper from the background.
  $D118,$03 Draw tile #N$2D in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $D11B,$03 Move the cursor left by #N$02 and up by #N$08.
  $D11E,$03 Jump to the layout at #R$D130.
N $D121 #UDGTABLE
. { #LAYOUT$21,$D1,$0A,$12,$07,$04,$08(layout-d121) }
. UDGTABLE#
  $D121,$03 Move the cursor right by #N$02 and down by #N$01.
  $D124,$03 Draw tile #N$14 in green ink on black paper (#N$04), then move right
. by #N($01), taking the paper from the background.
  $D127,$03 Draw tile #N$15 in green ink on black paper (#N$04), then move down
. by #N($01), taking the paper from the background.
  $D12A,$03 Draw tile #N$17 in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $D12D,$03 Move the cursor left by #N$02 and up by #N$07.
N $D130 #UDGTABLE
. { #LAYOUT$30,$D1,$0A,$10,$0C,$04,$07(layout-d130) }
. UDGTABLE#
  $D130,$03 Draw tile #N$01 in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $D133,$03 Draw tile #N$02 in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $D136,$03 Draw tile #N$03 in blue ink on black paper (#N$01), then move left
. by #N$02 and down by #N($01), taking the paper from the background.
  $D139,$03 Draw tile #N$04 in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $D13C,$03 Draw tile #N$06 in black ink on yellow paper (#N$30), then move
. right by #N$01.
  $D13F,$03 Draw tile #N$06 in black ink on yellow paper, mirrored (#N$B0), then
. move right by #N$01.
  $D142,$03 Draw tile #N$04 in yellow ink on black paper, mirrored (#N$86), then
. move left by #N$03 and down by #N($01), taking the paper from the background.
  $D145,$03 Draw tile #N$05 in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $D148,$03 Draw tile #N$07 in black ink on yellow paper (#N$30), then move
. right by #N$01.
  $D14B,$03 Draw tile #N$07 in black ink on yellow paper, mirrored (#N$B0), then
. move right by #N$01.
  $D14E,$03 Draw tile #N$05 in yellow ink on black paper, mirrored (#N$86), then
. move left by #N$03 and down by #N($01), taking the paper from the background.
  $D151,$03 Draw tile #N$08 in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $D154,$03 Draw tile #N$09 in blue ink on yellow paper (#N$31), then move right
. by #N$01.
  $D157,$03 Draw tile #N$09 in blue ink on yellow paper, mirrored (#N$B1), then
. move right by #N$01.
  $D15A,$03 Draw tile #N$08 in blue ink on black paper, mirrored (#N$81), then
. move left by #N$03 and down by #N($01), taking the paper from the background.
  $D15D,$03 Draw tile #N$0A in blue ink on black paper (#N$01), then move right
. by #N($01), taking the paper from the background.
  $D160,$03 Draw tile #N$00 in blue ink on blue paper (#N$09), then move right
. by #N$01.
  $D163,$03 Draw tile #N$00 in blue ink on blue paper (#N$09), then move right
. by #N$01.
  $D166,$03 Draw tile #N$0A in blue ink on black paper, mirrored (#N$81), then
. move left by #N$02 and down by #N($01), taking the paper from the background.
  $D169,$03 Draw tile #N$00 in blue ink on blue paper (#N$09), then move right
. by #N$01.
  $D16C,$03 Draw tile #N$00 in blue ink on blue paper (#N$09), then move down by
. #N$01.
  $D16F,$03 Draw tile #N$16 in blue ink on red paper (#N$11), then move right by
. #N$01.
  $D172,$01 Load the stored coordinates and return.
N $D173 #UDGTABLE
. { #LAYOUT$73,$D1,$0A,$0E,$07,$07,$05(layout-d173) }
. UDGTABLE#
  $D173,$03 Move the cursor left by #N$02 and up by #N$05.
  $D176,$03 Draw tile #N$0F in yellow ink on black paper, mirrored (#N$86), then
. move right by #N($01), taking the paper from the background.
  $D179,$03 Move the cursor down by #N$01.
  $D17C,$02 Start a loop of count #N$03.
  $D17E,$03 Draw tile #N$0E in yellow ink on black paper, mirrored (#N$86), then
. move right by #N($01), taking the paper from the background.
  $D181,$03 Move the cursor down by #N$01.
  $D184,$01 End the current loop.
  $D185,$03 Draw tile #N$0D in yellow ink on black paper, mirrored (#N$86), then
. move right by #N($01), taking the paper from the background.
  $D188,$03 Draw tile #N$0C in bright blue ink on black paper (#N$41), then move
. right by #N($01), keeping black paper.
  $D18B,$03 Draw tile #N$18 in bright blue ink on black paper (#N$41), then move
. right by #N($01), keeping black paper.
  $D18E,$01 Load the stored coordinates and return.
N $D18F #UDGTABLE
. { #LAYOUT$8F,$D1,$0A,$15,$07,$07,$05(layout-d18f) }
. UDGTABLE#
  $D18F,$03 Move the cursor right by #N$0B and up by #N$05.
  $D192,$03 Draw tile #N$0F in yellow ink on black paper (#N$06), then move left
. by #N$01 and down by #N($01), taking the paper from the background.
  $D195,$02 Start a loop of count #N$02.
  $D197,$03 Draw tile #N$0E in yellow ink on black paper (#N$06), then move left
. by #N$01 and down by #N($01), taking the paper from the background.
  $D19A,$01 End the current loop.
  $D19B,$03 Draw tile #N$0E in yellow ink on black paper (#N$06), then move left
. by #N$03 and down by #N($01), taking the paper from the background.
  $D19E,$03 Draw tile #N$0B in bright blue ink on black paper (#N$41), then move
. right by #N($01), taking the paper from the background.
  $D1A1,$03 Draw tile #N$0C in bright blue ink on black paper (#N$41), then move
. right by #N($01), taking the paper from the background.
  $D1A4,$03 Draw tile #N$0D in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $D1A7,$01 Load the stored coordinates and return.
N $D1A8 #UDGTABLE
. { #LAYOUT$A8,$D1,$0A,$14,$0C,$01,$07(layout-d1a8) }
. UDGTABLE#
  $D1A8,$03 Move the cursor right by #N$04.
  $D1AB,$03 Draw tile #N$10 in bright blue ink on black paper (#N$41), then move
. down by #N($01), keeping black paper.
  $D1AE,$03 Draw tile #N$11 in yellow ink on black paper (#N$06), then move down
. by #N($01), taking the paper from the background.
  $D1B1,$02 Start a loop of count #N$04.
  $D1B3,$03 Draw tile #N$12 in yellow ink on black paper (#N$06), then move down
. by #N($01), taking the paper from the background.
  $D1B6,$01 End the current loop.
  $D1B7,$03 Draw tile #N$13 in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $D1BA,$01 Load the stored coordinates and return.
N $D1BB #UDGTABLE
. { #LAYOUT$BB,$D1,$05,$10,$0C,$03,$02(layout-d1bb) }
. UDGTABLE#
  $D1BB,$02 Set the graphic set to #R$FE8D(#N$0A).
  $D1BD,$03 Draw tile #N$19 in red ink on black paper (#N$02), then move right
. by #N($01), taking the paper from the background.
  $D1C0,$03 Draw tile #N$1A in bright red ink on black paper (#N$42), then move
. right by #N($01), taking the paper from the background.
  $D1C3,$03 Draw tile #N$1B in bright red ink on black paper (#N$42), then move
. left by #N$02 and down by #N($01), taking the paper from the background.
  $D1C6,$03 Draw tile #N$1C in bright red ink on black paper (#N$42), then move
. right by #N($01), taking the paper from the background.
  $D1C9,$03 Draw tile #N$1D in bright red ink on black paper (#N$42), then move
. right by #N($01), taking the paper from the background.
  $D1CC,$03 Draw tile #N$00 in red ink on red paper (#N$12), then move right by
. #N$01.
  $D1CF,$01 Load the stored coordinates and return.
N $D1D0 #UDGTABLE
. { #LAYOUT$D0,$D1,$0A,$10,$0C,$03,$02(layout-d1d0) }
. UDGTABLE#
  $D1D0,$03 Draw tile #N$1B in bright red ink on black paper, mirrored (#N$C2),
. then move right by #N($01), taking the paper from the background.
  $D1D3,$03 Draw tile #N$1A in bright red ink on black paper, mirrored (#N$C2),
. then move right by #N($01), taking the paper from the background.
  $D1D6,$03 Draw tile #N$19 in red ink on black paper, mirrored (#N$82), then
. move left by #N$02 and down by #N($01), taking the paper from the background.
  $D1D9,$03 Draw tile #N$00 in red ink on red paper (#N$12), then move right by
. #N$01.
  $D1DC,$03 Draw tile #N$1D in bright red ink on black paper, mirrored (#N$C2),
. then move right by #N($01), taking the paper from the background.
  $D1DF,$03 Draw tile #N$1C in bright red ink on black paper, mirrored (#N$C2),
. then move right by #N($01), taking the paper from the background.
  $D1E2,$01 Load the stored coordinates and return.
N $D1E3 #UDGTABLE
. { #LAYOUT$E3,$D1,$0A,$0E,$0C,$06,$04(layout-d1e3) }
. UDGTABLE#
  $D1E3,$03 Draw tile #N$00 in red ink on red paper (#N$12), then move right by
. #N$01.
  $D1E6,$03 Draw tile #N$00 in red ink on red paper (#N$12), then move left by
. #N$03 and down by #N$01.
  $D1E9,$03 Draw tile #N$1E in red ink on black paper (#N$02), then move right
. by #N($01), taking the paper from the background.
  $D1EC,$03 Draw tile #N$00 in red ink on red paper (#N$12), then move right by
. #N$01.
  $D1EF,$03 Draw tile #N$00 in red ink on red paper (#N$12), then move right by
. #N$01.
  $D1F2,$03 Draw tile #N$00 in red ink on red paper (#N$12), then move right by
. #N$01.
  $D1F5,$03 Draw tile #N$00 in red ink on red paper (#N$12), then move right by
. #N$01.
  $D1F8,$03 Draw tile #N$1E in red ink on black paper, mirrored (#N$82), then
. move left by #N$04 and down by #N($01), taking the paper from the background.
  $D1FB,$03 Draw tile #N$1F in bright red ink on black paper (#N$42), then move
. right by #N($01), taking the paper from the background.
  $D1FE,$03 Draw tile #N$20 in bright red ink on black paper (#N$42), then move
. right by #N($01), taking the paper from the background.
  $D201,$03 Draw tile #N$20 in bright red ink on black paper, mirrored (#N$C2),
. then move right by #N($01), taking the paper from the background.
  $D204,$03 Draw tile #N$1F in bright red ink on black paper, mirrored (#N$C2),
. then move left by #N$04 and down by #N($01), taking the paper from the
. background.
  $D207,$03 Draw tile #N$21 in red ink on black paper (#N$02), then move right
. by #N($01), taking the paper from the background.
  $D20A,$03 Draw tile #N$22 in red ink on black paper (#N$02), then move right
. by #N($01), taking the paper from the background.
  $D20D,$03 Draw tile #N$23 in red ink on black paper (#N$02), then move right
. by #N($01), taking the paper from the background.
  $D210,$03 Draw tile #N$23 in red ink on black paper, mirrored (#N$82), then
. move right by #N($01), taking the paper from the background.
  $D213,$03 Draw tile #N$22 in red ink on black paper, mirrored (#N$82), then
. move right by #N($01), taking the paper from the background.
  $D216,$03 Draw tile #N$21 in red ink on black paper, mirrored (#N$82), then
. move right by #N($01), taking the paper from the background.
  $D219,$01 Load the stored coordinates and return.
N $D21A #UDGTABLE
. { #LAYOUT$1A,$D2,$0A,$0E,$0C,$07,$05(layout-d21a) }
. UDGTABLE#
  $D21A,$03 Draw tile #N$00 in red ink on red paper (#N$12), then move right by
. #N$01.
  $D21D,$03 Draw tile #N$00 in red ink on red paper (#N$12), then move left by
. #N$01 and down by #N$01.
  $D220,$03 Draw tile #N$00 in red ink on red paper (#N$12), then move right by
. #N$01.
  $D223,$03 Draw tile #N$00 in red ink on red paper (#N$12), then move right by
. #N$01.
  $D226,$03 Draw tile #N$00 in red ink on red paper (#N$12), then move right by
. #N$01.
  $D229,$03 Draw tile #N$24 in bright red ink on black paper, mirrored (#N$C2),
. then move left by #N$03 and down by #N($01), taking the paper from the
. background.
  $D22C,$02 Start a loop of count #N$03.
  $D22E,$03 Draw tile #N$00 in red ink on red paper (#N$12), then move right by
. #N$01.
  $D231,$01 End the current loop.
  $D232,$03 Draw tile #N$25 in red ink on black paper, mirrored (#N$82), then
. move left by #N$05 and down by #N($01), taking the paper from the background.
  $D235,$03 Draw tile #N$29 in red ink on black paper, mirrored (#N$82), then
. move right by #N($01), taking the paper from the background.
  $D238,$03 Draw tile #N$2A in bright red ink on black paper, mirrored (#N$C2),
. then move right by #N($01), taking the paper from the background.
  $D23B,$03 Draw tile #N$20 in bright red ink on black paper (#N$42), then move
. right by #N($01), taking the paper from the background.
  $D23E,$03 Draw tile #N$20 in bright red ink on black paper, mirrored (#N$C2),
. then move right by #N($01), taking the paper from the background.
  $D241,$03 Draw tile #N$28 in red ink on black paper, mirrored (#N$82), then
. move right by #N($01), taking the paper from the background.
  $D244,$03 Draw tile #N$27 in red ink on black paper, mirrored (#N$82), then
. move right by #N($01), taking the paper from the background.
  $D247,$03 Draw tile #N$26 in red ink on black paper, mirrored (#N$82), then
. move left by #N$05 and down by #N($01), taking the paper from the background.
  $D24A,$03 Draw tile #N$2C in red ink on black paper, mirrored (#N$82), then
. move right by #N($01), taking the paper from the background.
  $D24D,$03 Draw tile #N$23 in red ink on black paper (#N$02), then move right
. by #N($01), taking the paper from the background.
  $D250,$03 Draw tile #N$23 in red ink on black paper, mirrored (#N$82), then
. move right by #N($01), taking the paper from the background.
  $D253,$03 Draw tile #N$22 in red ink on black paper, mirrored (#N$82), then
. move right by #N($01), taking the paper from the background.
  $D256,$03 Draw tile #N$2B in red ink on black paper, mirrored (#N$82), then
. move right by #N($01), taking the paper from the background.
  $D259,$01 Load the stored coordinates and return.
N $D25A #UDGTABLE
. { #LAYOUT$5A,$D2,$0A,$0D,$0C,$07,$05(layout-d25a) }
. UDGTABLE#
  $D25A,$03 Draw tile #N$00 in red ink on red paper (#N$12), then move right by
. #N$01.
  $D25D,$03 Draw tile #N$00 in red ink on red paper (#N$12), then move left by
. #N$03 and down by #N$01.
  $D260,$03 Draw tile #N$24 in bright red ink on black paper (#N$42), then move
. right by #N($01), taking the paper from the background.
  $D263,$03 Draw tile #N$00 in red ink on red paper (#N$12), then move right by
. #N$01.
  $D266,$03 Draw tile #N$00 in red ink on red paper (#N$12), then move right by
. #N$01.
  $D269,$03 Draw tile #N$00 in red ink on red paper (#N$12), then move left by
. #N$03 and down by #N$01.
  $D26C,$03 Draw tile #N$25 in red ink on black paper (#N$02), then move right
. by #N($01), taking the paper from the background.
  $D26F,$03 Draw tile #N$00 in red ink on red paper (#N$12), then move right by
. #N$01.
  $D272,$03 Draw tile #N$00 in red ink on red paper (#N$12), then move right by
. #N$01.
  $D275,$03 Draw tile #N$00 in red ink on red paper (#N$12), then move left by
. #N$04 and down by #N$01.
  $D278,$03 Draw tile #N$26 in red ink on black paper (#N$02), then move right
. by #N($01), taking the paper from the background.
  $D27B,$03 Draw tile #N$27 in red ink on black paper (#N$02), then move right
. by #N($01), taking the paper from the background.
  $D27E,$03 Draw tile #N$28 in bright red ink on black paper (#N$42), then move
. right by #N($01), taking the paper from the background.
  $D281,$03 Draw tile #N$20 in bright red ink on black paper (#N$42), then move
. right by #N($01), taking the paper from the background.
  $D284,$03 Draw tile #N$20 in bright red ink on black paper, mirrored (#N$C2),
. then move right by #N($01), taking the paper from the background.
  $D287,$03 Draw tile #N$2A in bright red ink on black paper (#N$42), then move
. right by #N($01), taking the paper from the background.
  $D28A,$03 Draw tile #N$29 in red ink on black paper (#N$02), then move left by
. #N$05 and down by #N($01), taking the paper from the background.
  $D28D,$03 Draw tile #N$2B in red ink on black paper (#N$02), then move right
. by #N($01), taking the paper from the background.
  $D290,$03 Draw tile #N$22 in red ink on black paper (#N$02), then move right
. by #N($01), taking the paper from the background.
  $D293,$03 Draw tile #N$23 in red ink on black paper (#N$02), then move right
. by #N($01), taking the paper from the background.
  $D296,$03 Draw tile #N$23 in red ink on black paper, mirrored (#N$82), then
. move right by #N($01), taking the paper from the background.
  $D299,$03 Draw tile #N$2C in red ink on black paper (#N$02), then move right
. by #N($01), taking the paper from the background.
  $D29C,$01 Load the stored coordinates and return.

b $D29D Polo Ball Bounce Data
@ $D29D label=PoloBallBounceData
D $D29D Pairs of vertical and horizontal movements for the polo balls. #N$80
. starts the rise, #N$81 starts the fall, #N$83 makes a sound and #N$82 goes
. back to the beginning.
  $D29D,$16 A whole bounce.
  $D2B3,$04 The end of a bounce, when it goes on down to the ground.

c $D2B7 Update Polo Balls
@ $D2B7 label=Update_PoloBalls
D $D2B7 Moves each of the three polo balls.
  $D2B7,$07 Point #REGix at #R$CEB5, and #REGhl at its flags.
  $D2BE,$0B Move it using #R$D2EE, with its position in the bounce data at
. *#R$6DB3.
  $D2C9,$07 Point #REGix at #R$CEC1, and #REGhl at its flags.
  $D2D0,$0B Move it using #R$D2EE, with its position in the bounce data at
. *#R$6DB3(#N$6DB5).
  $D2DB,$07 Point #REGix at #R$CECD, and #REGhl at its flags.
  $D2E2,$0B Move it using #R$D2EE, with its position in the bounce data at
. *#R$6DB3(#N$6DB7).
  $D2ED,$01 Return.

c $D2EE Move Polo Ball
@ $D2EE label=Move_PoloBall
D $D2EE Bounces a polo ball around rooms #N$02 to #N$05. It goes through to the
. next room if it gets there high enough, and otherwise it bounces off the wall.
. It kills Flunky if it lands on him, and comes to rest once it is back in room
. #N$02.
R $D2EE DE Position in the bounce data at #R$D29D
R $D2EE HL Address of the ball's flags
R $D2EE IX Address of the state data for the ball
R $D2EE O:DE New position in the bounce data
  $D2EE,$02 Stash the flags address and the bounce position on the stack.
  $D2F0,$03 Call #R$93A4.
  $D2F3,$02 Restore the bounce position and the flags address from the stack.
  $D2F5,$05 Store the right-hand edge of the room in #REGb.
  $D2FA,$03 Return if the ball has been hit and has gone.
  $D2FD,$05 Jump to #R$D44D if Charles has hit it.
  $D302,$03 Return if it has come to rest.
  $D305,$05 Jump to #R$D442 if it hit Flunky last time.
N $D30A Read the bounce data.
  $D30A,$05 Jump to #R$D312 if this isn't the start of the rise (#N$80).
  $D30F,$02 Show that the ball is rising.
  $D311,$01 Move on to the next byte.
N $D312 The bounce data has markers in it for the changes of direction and the
. sound.
@ $D312 label=Move_PoloBall_TestFall
  $D312,$04 Jump to #R$D319 if this isn't the start of the fall (#N$81).
  $D316,$02 Show that the ball is falling.
  $D318,$01 Move on to the next byte.
N $D319 The last marker is for the sound of the bounce.
@ $D319 label=Move_PoloBall_TestSound
  $D319,$04 Jump to #R$D323 if this isn't the point where it reaches the ground
. (#N$83).
N $D31D #HTML(#AUDIO0(polo-ball-bounce.wav)(#INCLUDE(PoloBallBounce)))
  $D31D,$05 Request sound #N$08 using #R$D47F.
  $D322,$01 Move on to the next byte.
N $D323 After any markers, there are two bytes: the distance to move up or down,
. and the distance to move sideways.
@ $D323 label=Move_PoloBall_Position
  $D323,$07 Move the ball up or down by the first byte of the pair, using
. #R$D471.
  $D32A,$01 Move on to the next byte.
  $D32B,$01 Fetch the distance to move sideways.
  $D32C,$04 Jump to #R$D332 if the ball is moving right.
  $D330,$02 Reverse the distance, to move left.
N $D332 The distance is in the right direction now.
@ $D332 label=Move_PoloBall_Sideways
  $D332,$06 Move the ball using #R$D478.
  $D338,$01 Move on to the next byte.
  $D339,$05 Jump to #R$D341 if this isn't the end of the bounce (#N$82).
  $D33E,$03 Start the bounce again from #R$D29D.
N $D341 Check whether the ball has reached a wall.
@ $D341 label=Move_PoloBall_TestRight
  $D341,$07 Jump to #R$D370 if it is moving left.
  $D348,$03 Jump to #R$D370 if it hasn't reached the right-hand edge of the
. room.
  $D34B,$07 Jump to #R$D365 if it is too low to go through.
  $D352,$04 Jump to #R$D365 if it is rising.
  $D356,$07 Jump to #R$D365 if it is in the last room (#N$05).
  $D35D,$03 Move it into the next room.
  $D360,$05 Place it at the left-hand edge using #R$D478.
N $D365 The ball bounces off the wall on the right.
@ $D365 label=Move_PoloBall_BounceLeft
  $D365,$02 Make it move left from now on.
N $D367 #HTML(#AUDIO0(polo-ball-hit.wav)(#INCLUDE(PoloBallHit)))
  $D367,$05 Request sound #N$07 using #R$D47F.
  $D36C,$04 Place it at the right-hand edge using #R$D478.
N $D370 Check the left-hand side in the same way.
@ $D370 label=Move_PoloBall_TestLeft
  $D370,$04 Jump to #R$D3B2 if it hasn't reached the left-hand edge of the room.
  $D374,$07 Jump to #R$D38D if it is too low to go through.
  $D37B,$04 Jump to #R$D38D if it is rising.
  $D37F,$03 Move it into the previous room.
  $D382,$07 Jump to #R$D39B if this is room #N$02.
  $D389,$04 Place it at the right-hand edge using #R$D478.
N $D38D The ball bounces off the wall on the left.
N $D38D #HTML(#AUDIO0(polo-ball-hit.wav)(#INCLUDE(PoloBallHit)))
@ $D38D label=Move_PoloBall_BounceRight
  $D38D,$05 Request sound #N$07 using #R$D47F.
  $D392,$05 Place it at the left-hand edge using #R$D478.
  $D397,$02 Make it move right from now on.
  $D399,$02 Jump to #R$D3B2.
N $D39B The ball is back with Charles, so it comes to rest.
@ $D39B label=Move_PoloBall_Rest
  $D39B,$05 Place it on the ground using #R$D471.
  $D3A0,$0A Pick a column at random using #R$955A, and move it there using
. #R$D478.
  $D3AA,$05 Turn it into an object that Flunky can carry (#N$0E).
  $D3AF,$02 Show that it has come to rest.
  $D3B1,$01 Return.
N $D3B2 See what the ball has landed on.
@ $D3B2 label=Move_PoloBall_TestLanding
  $D3B2,$03 Return if the ball is rising.
  $D3B5,$07 Jump to #R$D3F9 if it isn't at row #N$75.
  $D3BC,$04 Point #REGiy at #R$CE91.
  $D3C0,$07 Jump to #R$D3F0 if it isn't at depth #N$02.
  $D3C7,$08 Jump to #R$D3F0 if it is in a different room.
  $D3CF,$06 Jump to #R$D3F0 if Flunky isn't holding it.
  $D3D5,$08 Jump to #R$D3F0 if the ball is too far to the left.
  $D3DD,$08 Jump to #R$D3F0 if the ball is too far to the right.
  $D3E5,$02 Show that the ball has been bounced.
N $D3E7 #HTML(#AUDIO0(bark.wav)(#INCLUDE(Bark)))
  $D3E7,$05 Request sound #N$0E using #R$D47F.
  $D3EC,$03 Start the bounce again from #R$D29D, at this height.
  $D3EF,$01 Return.
N $D3F0 The ball has missed the bat.
@ $D3F0 label=Move_PoloBall_MissedBat
  $D3F0,$03 Return if the ball was last bounced off the ground.
  $D3F3,$02 Show that it is about to bounce off the ground.
  $D3F5,$03 Let it fall the rest of the way, with the data at #R$D29D(#N$D2B3).
  $D3F8,$01 Return.
N $D3F9 The ball is lower down, so it might hit Flunky.
@ $D3F9 label=Move_PoloBall_TestFlunky
  $D3F9,$03 Return if the ball isn't at row #N$71.
  $D3FC,$0A Return if Flunky is too far back.
  $D406,$07 Return if he is in a different room.
  $D40D,$06 Fetch the column of the ball, and store the left edge of Flunky in
. #REGc.
  $D413,$04 Jump to #R$D418 if the ball is moving left.
  $D417,$01 Allow for one more column.
N $D418 Compare the ball with the columns that Flunky covers.
@ $D418 label=Move_PoloBall_TestFlunky_Columns
  $D418,$02 There are three columns to check.
@ $D41A label=Move_PoloBall_TestFlunky_Loop
  $D41A,$04 Jump to #R$D421 if the ball is in this column.
  $D41E,$02 Decrease the column counter by one and loop back to #R$D41A until
. all three have been checked.
  $D420,$01 Return.
N $D421 The ball has landed on Flunky.
@ $D421 label=Move_PoloBall_HitFlunky
  $D421,$02 Show that the ball has hit Flunky.
  $D423,$17 Place the mark of the blow (#R$CEF1) at the ball.
N $D43A #HTML(#AUDIO0(hit.wav)(#INCLUDE(Hit)))
  $D43A,$05 Request sound #N$06 using #R$D899.
  $D43F,$03 Jump to #R$9311 to make Flunky react.
N $D442 Flunky loses a life.
@ $D442 label=Move_PoloBall_LoseLife
  $D442,$02 Show that the blow is over.
  $D444,$05 Remove the mark of the blow (#N$2E) using #R$9445.
  $D449,$01 Discard the return address.
  $D44A,$03 Jump to #R$9328.
N $D44D The ball flies off to the left after Charles has hit it.
@ $D44D label=Move_PoloBall_Hit
  $D44D,$07 Jump to #R$D465 if it hasn't gone far enough yet.
  $D454,$02 Show that the ball has gone.
  $D456,$06 Return if the guard isn't in room #N$01.
N $D45C #HTML(#AUDIO0(hit.wav)(#INCLUDE(Hit)))
  $D45C,$05 Request sound #N$06 using #R$D899.
  $D461,$03 Call #R$92F7, because the ball has hit him.
  $D464,$01 Return.
N $D465 The ball is still flying.
@ $D465 label=Move_PoloBall_Fly
  $D465,$08 Move the ball left by four characters using #R$D478.
  $D46D,$04 Move the ball up by one character.
N $D471 This entry point only changes the row.
@ $D471 label=Set_PoloBallRow
  $D471,$06 Write the new row to the state data for the ball.
  $D477,$01 Return.
N $D478 This entry point only changes the column.
@ $D478 label=Set_PoloBallColumn
  $D478,$06 Write the new column to the state data for the ball.
  $D47E,$01 Return.

c $D47F Make Polo Ball Sound
@ $D47F label=Make_PoloBallSound
D $D47F Requests a sound, if the player can see the room that the ball is in.
R $D47F A Sound to make
R $D47F IX Address of the state data for the ball
  $D47F,$01 Store the sound in #REGc.
  $D480,$07 Return if the ball is in a different room from Flunky.
  $D487,$04 Request the sound using #R$D899.
  $D48B,$01 Return.

g $D48C Script Position: Diana
@ $D48C label=ScriptPosition_Diana
D $D48C The next word of Diana's script to process.
W $D48C,$02

b $D48E Script Data: Diana
@ $D48E label=ScriptData_Diana
D $D48E Diana, who asks for her wig. See #R$9C2C for the instructions.
N $D48E Wait, without the wig.
W $D48E,$02 Set the busy flag.
W $D490,$04,$04 Start a loop with #N$28 repeats.
W $D494,$02 Show the layout at #R$D522.
W $D496,$02 End the loop.
W $D498,$02 Clear the busy flag.
W $D49A,$02 Show the layout at #R$D522.
W $D49C,$04,$04 Jump to #R$D48E.
N $D4A0 Ask for the wig.
W $D4A0,$04,$04 Start a loop with #N$14 repeats.
W $D4A4,$02 Show the layout at #R$D52E.
W $D4A6,$02 End the loop.
W $D4A8,$04,$04 Jump to #R$D48E.
N $D4AC Enjoy wearing the wig.
W $D4AC,$02 Set the busy flag.
W $D4AE,$04,$04 Start a loop with #N$32 repeats.
W $D4B2,$02 Show the layout at #R$D559.
W $D4B4,$02 End the loop.
W $D4B6,$02 Clear the busy flag.
W $D4B8,$02 Show the layout at #R$D559.
W $D4BA,$04,$04 Jump to #R$D4AC.

c $D4BE Run Script: Diana
@ $D4BE label=Run_Script_Diana
D $D4BE Processes the script up to the next layout, using the position at
. #R$D48C.
  $D4BE,$04 Point #REGix at #R$CE49.
  $D4C2,$06 Continue from the position at #R$D48C.
  $D4C8,$03 Call #R$D4D2.
  $D4CB,$06 Save the new position at #R$D48C.
  $D4D1,$01 Return.

c $D4D2 Update Diana
@ $D4D2 label=Update_Diana
D $D4D2 Lets Diana react to Flunky. She asks for her wig, waits for it to land
. on her head, and then signs the book.
R $D4D2 IX Address of Diana's state data
  $D4D2,$07 Jump to #R$9CCE if Diana is busy.
  $D4D9,$06 Return if she has already signed the book.
  $D4DF,$04 Jump to #R$D503 if she has already asked for her wig.
  $D4E3,$08 Jump to #R$9CCE if Flunky isn't in room #N$06.
  $D4EB,$06 Start the timer with #N$0191 using #R$9279.
  $D4F1,$03 Jump to #R$9CCE if another task has already been started.
  $D4F4,$05 Print message #N$0D ("Flunky darling, get my wig") using #R$DA7C.
  $D4F9,$04 Show that she has asked for her wig.
  $D4FD,$06 Switch to the script at #R$D4A0.
N $D503 Diana is waiting for her wig.
@ $D503 label=Update_Diana_TestWig
  $D503,$05 Jump to #R$9CCE if she isn't wearing the wig yet.
  $D508,$08 Jump to #R$9CCE if the autograph book (#N$02) isn't on the table in
. front of her.
  $D510,$03 Call #R$928D.
  $D513,$08 Sign autograph #N$03 using #R$8003.
  $D51B,$04 Show that she has signed the book.
  $D51F,$03 Jump to #R$9CCE.

b $D522 Graphic Layout: Diana
@ $D522 label=GraphicLayout_Diana
D $D522 Diana, who asks for her wig, without it (#R$D522) and wearing it
. (#R$D559). The portrait at #R$7A94 uses #R$D53A, and she signs the book at
. #R$84D0.
N $D522 #UDGTABLE
. { #LAYOUT$22,$D5,$05,$0D,$06,$06,$0C,$00,$06,$0E(layout-d522) }
. UDGTABLE#
  $D522,$03 Process the nested layout at #R$D565, then return to the base
. coordinates.
  $D525,$03 Process the nested layout at #R$D587, then return to the base
. coordinates.
  $D528,$03 Process the nested layout at #R$D5A5, then return to the base
. coordinates.
  $D52B,$03 Jump to the layout at #R$D5C1.
N $D52E #UDGTABLE
. { #LAYOUT$2E,$D5,$05,$0D,$06,$06,$0C,$00,$06,$0E(layout-d52e) }
. UDGTABLE#
  $D52E,$03 Process the nested layout at #R$D565, then return to the base
. coordinates.
  $D531,$03 Process the nested layout at #R$D581, then return to the base
. coordinates.
  $D534,$03 Process the nested layout at #R$D5A5, then return to the base
. coordinates.
  $D537,$03 Jump to the layout at #R$D5C1.
N $D53A #UDGTABLE
. { #LAYOUT$3A,$D5,$05,$10,$0C,$04,$06(layout-d53a) }
. UDGTABLE#
  $D53A,$03 Process the nested layout at #R$D565, then return to the base
. coordinates.
  $D53D,$03 Process the nested layout at #R$D59B, then return to the base
. coordinates.
  $D540,$03 Process the nested layout at #R$D61C, then return to the base
. coordinates.
  $D543,$03 Move the cursor right by #N$01 and down by #N$04.
  $D546,$03 Draw tile #N$33 in bright yellow ink on black paper (#N$46), then
. move right by #N($01), taking the paper from the background.
  $D549,$03 Draw tile #N$33 in bright yellow ink on black paper, mirrored
. (#N$C6), then move left by #N$02 and down by #N($01), taking the paper from
. the background.
  $D54C,$03 Draw tile #N$5D in bright magenta ink on black paper (#N$43), then
. move right by #N($01), taking the paper from the background.
  $D54F,$03 Draw tile #N$34 in bright magenta ink on yellow paper (#N$73), then
. move right by #N$01.
  $D552,$03 Draw tile #N$34 in bright magenta ink on yellow paper, mirrored
. (#N$F3), then move right by #N$01.
  $D555,$03 Draw tile #N$5D in bright magenta ink on black paper, mirrored
. (#N$C3), then move right by #N($01), taking the paper from the background.
  $D558,$01 Load the stored coordinates and return.
N $D559 #UDGTABLE
. { #LAYOUT$59,$D5,$05,$0D,$06,$06,$0C,$00,$06,$0E(layout-d559) }
. UDGTABLE#
  $D559,$03 Process the nested layout at #R$D565, then return to the base
. coordinates.
  $D55C,$03 Process the nested layout at #R$D59B, then return to the base
. coordinates.
  $D55F,$03 Process the nested layout at #R$D61C, then return to the base
. coordinates.
  $D562,$03 Jump to the layout at #R$D5C1.
N $D565 #UDGTABLE
. { #LAYOUT$65,$D5,$05,$11,$0E,$02,$01(layout-d565) }
. UDGTABLE#
  $D565,$02 Set the graphic set to #R$F6F5(#N$07).
  $D567,$03 Move the cursor right by #N$01 and down by #N$02.
  $D56A,$02 Set the current attribute to #COLOUR$30.
  $D56C,$0B,$0B Jump to a time-weighted random layout address (#R$D577,
. #R$D57C).
N $D577 #UDGTABLE
. { #LAYOUT$77,$D5,$07,$10,$0C,$02,$01,$30(layout-d577) }
. UDGTABLE#
  $D577,$02 Draw tile #N($7A), then move right by #N$01.
  $D579,$02 Draw tile #N($7B), then move right by #N$01.
  $D57B,$01 Load the stored coordinates and return.
N $D57C #UDGTABLE
. { #LAYOUT$7C,$D5,$07,$10,$0C,$02,$01,$30(layout-d57c) }
. UDGTABLE#
  $D57C,$02 Draw tile #N($7C), then move right by #N$01.
  $D57E,$02 Draw tile #N($7D), then move right by #N$01.
  $D580,$01 Load the stored coordinates and return.
N $D581 #UDGTABLE
. { #LAYOUT$81,$D5,$07,$11,$0F,$02,$01(layout-d581) }
. UDGTABLE#
  $D581,$06 Jump to one of #R$D587, #R$D591 at random.
N $D587 #UDGTABLE
. { #LAYOUT$87,$D5,$07,$11,$0F,$02,$01(layout-d587) }
. UDGTABLE#
  $D587,$03 Move the cursor right by #N$01 and down by #N$03.
  $D58A,$03 Draw tile #N$7E in black ink on yellow paper (#N$30), then move
. right by #N$01.
  $D58D,$03 Draw tile #N$7E in black ink on yellow paper, mirrored (#N$B0), then
. move right by #N$01.
  $D590,$01 Load the stored coordinates and return.
N $D591 #UDGTABLE
. { #LAYOUT$91,$D5,$07,$11,$0F,$02,$01(layout-d591) }
. UDGTABLE#
  $D591,$03 Move the cursor right by #N$01 and down by #N$03.
  $D594,$03 Draw tile #N$7F in black ink on yellow paper (#N$30), then move
. right by #N$01.
  $D597,$03 Draw tile #N$7F in black ink on yellow paper, mirrored (#N$B0), then
. move right by #N$01.
  $D59A,$01 Load the stored coordinates and return.
N $D59B #UDGTABLE
. { #LAYOUT$9B,$D5,$07,$11,$0F,$02,$01(layout-d59b) }
. UDGTABLE#
  $D59B,$03 Move the cursor right by #N$01 and down by #N$03.
  $D59E,$03 Draw tile #N$80 in black ink on yellow paper (#N$30), then move
. right by #N$01.
  $D5A1,$03 Draw tile #N$80 in black ink on yellow paper, mirrored (#N$B0), then
. move right by #N$01.
  $D5A4,$01 Load the stored coordinates and return.
N $D5A5 #UDGTABLE
. { #LAYOUT$A5,$D5,$07,$10,$0C,$04,$03(layout-d5a5) }
. UDGTABLE#
  $D5A5,$03 Move the cursor right by #N$01.
  $D5A8,$03 Draw tile #N$76 in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $D5AB,$03 Draw tile #N$76 in yellow ink on black paper, mirrored (#N$86), then
. move left by #N$02 and down by #N($01), taking the paper from the background.
  $D5AE,$03 Draw tile #N$77 in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $D5B1,$03 Draw tile #N$78 in black ink on yellow paper (#N$30), then move
. right by #N$01.
  $D5B4,$03 Draw tile #N$78 in black ink on yellow paper, mirrored (#N$B0), then
. move right by #N$01.
  $D5B7,$03 Draw tile #N$77 in yellow ink on black paper, mirrored (#N$86), then
. move left by #N$03 and down by #N($01), taking the paper from the background.
  $D5BA,$03 Draw tile #N$79 in yellow ink on black paper (#N$06), then move
. right by #N($03), taking the paper from the background.
  $D5BD,$03 Draw tile #N$79 in yellow ink on black paper, mirrored (#N$86), then
. move right by #N($01), taking the paper from the background.
  $D5C0,$01 Load the stored coordinates and return.
N $D5C1 #UDGTABLE
. { #LAYOUT$C1,$D5,$07,$0D,$08,$06,$08,$00,$04,$0E(layout-d5c1) }
. UDGTABLE#
  $D5C1,$03 Move the cursor right by #N$01 and down by #N$04.
  $D5C4,$03 Draw tile #N$33 in bright yellow ink on black paper (#N$46), then
. move right by #N($01), taking the paper from the background.
  $D5C7,$03 Draw tile #N$33 in bright yellow ink on black paper, mirrored
. (#N$C6), then move left by #N$02 and down by #N($01), taking the paper from
. the background.
  $D5CA,$03 Draw tile #N$5D in bright cyan ink on black paper (#N$45), then move
. right by #N($01), taking the paper from the background.
  $D5CD,$03 Draw tile #N$34 in bright cyan ink on yellow paper (#N$75), then
. move right by #N$01.
  $D5D0,$03 Draw tile #N$34 in bright cyan ink on yellow paper, mirrored
. (#N$F5), then move right by #N$01.
  $D5D3,$03 Draw tile #N$5D in bright cyan ink on black paper, mirrored (#N$C5),
. then move left by #N$04 and down by #N($01), taking the paper from the
. background.
  $D5D6,$03 Draw tile #N$69 in cyan ink on black paper (#N$05), then move right
. by #N($01), taking the paper from the background.
  $D5D9,$03 Draw tile #N$6A in bright cyan ink on black paper (#N$45), then move
. right by #N($01), keeping black paper.
  $D5DC,$03 Draw tile #N$6B in bright cyan ink on yellow paper (#N$75), then
. move right by #N$01.
  $D5DF,$03 Draw tile #N$6B in bright cyan ink on yellow paper, mirrored
. (#N$F5), then move right by #N$01.
  $D5E2,$03 Draw tile #N$6A in bright cyan ink on black paper, mirrored (#N$C5),
. then move right by #N($01), keeping black paper.
  $D5E5,$03 Draw tile #N$69 in cyan ink on black paper, mirrored (#N$85), then
. move right by #N($01), taking the paper from the background.
  $D5E8,$03 Move the cursor left by #N$05 and down by #N$02.
  $D5EB,$03 Draw tile #N$51 in bright cyan ink on black paper (#N$45), then move
. right by #N($01), taking the paper from the background.
  $D5EE,$03 Draw tile #N$00 in cyan ink on cyan paper (#N$2D), then move right
. by #N$01.
  $D5F1,$03 Draw tile #N$00 in cyan ink on cyan paper (#N$2D), then move right
. by #N$01.
  $D5F4,$03 Draw tile #N$51 in bright cyan ink on black paper, mirrored (#N$C5),
. then move left by #N$03 and down by #N($01), taking the paper from the
. background.
  $D5F7,$03 Draw tile #N$4B in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $D5FA,$03 Draw tile #N$4C in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $D5FD,$03 Draw tile #N$4C in yellow ink on black paper, mirrored (#N$86), then
. move right by #N($01), taking the paper from the background.
  $D600,$03 Draw tile #N$4B in yellow ink on black paper, mirrored (#N$86), then
. move left by #N$04 and down by #N($01), taking the paper from the background.
  $D603,$03 Draw tile #N$4D in cyan ink on black paper (#N$05), then move right
. by #N($01), taking the paper from the background.
  $D606,$03 Draw tile #N$4E in yellow ink on black paper (#N$06), then move
. right by #N($03), taking the paper from the background.
  $D609,$03 Draw tile #N$4E in yellow ink on black paper, mirrored (#N$86), then
. move right by #N($01), taking the paper from the background.
  $D60C,$03 Draw tile #N$4D in cyan ink on black paper, mirrored (#N$85), then
. move left by #N$05 and down by #N($01), taking the paper from the background.
  $D60F,$03 Draw tile #N$4F in cyan ink on black paper (#N$05), then move right
. by #N($01), taking the paper from the background.
  $D612,$03 Draw tile #N$50 in cyan ink on black paper (#N$05), then move right
. by #N($03), taking the paper from the background.
  $D615,$03 Draw tile #N$50 in cyan ink on black paper, mirrored (#N$85), then
. move right by #N($01), taking the paper from the background.
  $D618,$03 Draw tile #N$4F in cyan ink on black paper, mirrored (#N$85), then
. move right by #N($01), taking the paper from the background.
  $D61B,$01 Load the stored coordinates and return.
N $D61C #UDGTABLE
. { #LAYOUT$1C,$D6,$07,$10,$0C,$04,$04(layout-d61c) }
. UDGTABLE#
  $D61C,$02 Set the current attribute to #COLOUR$06.
  $D61E,$02 Draw tile #N($81), then move right by #N($01), taking the paper from
. the background.
  $D620,$02 Draw tile #N($82), then move right by #N($01), taking the paper from
. the background.
  $D622,$02 Draw tile #N($83), then move right by #N($01), taking the paper from
. the background.
  $D624,$02 Draw tile #N($84), then move left by #N$03 and down by #N($01),
. taking the paper from the background.
  $D626,$02 Draw tile #N($85), then move right by #N($01), taking the paper from
. the background.
  $D628,$02 Draw tile #N($8A), then move right by #N($01), keeping black paper.
  $D62A,$02 Draw tile #N($8B), then move right by #N($01), keeping black paper.
  $D62C,$02 Draw tile #N($86), then move left by #N$03 and down by #N($01),
. taking the paper from the background.
  $D62E,$02 Draw tile #N($87), then move right by #N($03), taking the paper from
. the background.
  $D630,$02 Draw tile #N($88), then move down by #N($01), taking the paper from
. the background.
  $D632,$02 Clear the current attribute (#N$00).
  $D634,$03 Draw tile #N$89 in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $D637,$01 Load the stored coordinates and return.

g $D638 Script Position: Wig
@ $D638 label=ScriptPosition_Wig
D $D638 The next word of the wig's script to process.
W $D638,$02

b $D63A Script Data: Wig
@ $D63A label=ScriptData_Wig
D $D63A The wig, which starts to move when the shots at it miss or hit. See
. #R$9C2C for the instructions.
N $D63A Sit still.
W $D63A,$02 Clear the busy flag.
W $D63C,$02 Show the layout at #R$D822.
W $D63E,$04,$04 Jump to #R$D63A.
N $D642 Hop to the right.
W $D642,$04,$04 Start a loop with #N$08 repeats.
W $D646,$02 Show the layout at #R$D7E1.
W $D648,$02 Show the layout at #R$D7CF.
W $D64A,$02 Move up.
W $D64C,$02 Move right.
W $D64E,$02 Show the layout at #R$D7F7.
W $D650,$02 Show the layout at #R$D7CF.
W $D652,$02 Move down.
W $D654,$02 Move right.
W $D656,$02 End the loop.
N $D658 Hop to the left.
W $D658,$04,$04 Start a loop with #N$08 repeats.
W $D65C,$02 Show the layout at #R$D7E1.
W $D65E,$02 Show the layout at #R$D7CF.
W $D660,$02 Move up.
W $D662,$02 Move left.
W $D664,$02 Show the layout at #R$D7F7.
W $D666,$02 Show the layout at #R$D7CF.
W $D668,$02 Move down.
W $D66A,$02 Move left.
W $D66C,$02 End the loop.
W $D66E,$04,$04 Jump to #R$D642.
N $D672 Fall to the ground after being shot, and then hop away.
W $D672,$02 Set the busy flag.
W $D674,$04,$04 Start a loop with #N$0A repeats.
W $D678,$02 Show the layout at #R$D809.
W $D67A,$02 Move down.
W $D67C,$02 End the loop.
W $D67E,$04,$04 Start a loop with #N$0A repeats.
W $D682,$02 Show the layout at #R$D7C4.
W $D684,$02 Move up.
W $D686,$02 End the loop.
W $D688,$02 Clear the busy flag.
W $D68A,$02 Hop in a random direction.
N $D68C Slide to the right after a near miss.
W $D68C,$04,$04 Start a loop with #N$0A repeats.
W $D690,$02 Show the layout at #R$D7C4.
W $D692,$02 Move right.
W $D694,$02 End the loop.
W $D696,$04,$04 Jump to #R$D642.
N $D69A Slide to the left after a near miss.
W $D69A,$04,$04 Start a loop with #N$0A repeats.
W $D69E,$02 Show the layout at #R$D7C4.
W $D6A0,$02 Move left.
W $D6A2,$02 End the loop.
W $D6A4,$04,$04 Jump to #R$D658.

c $D6A8 Run Script: Wig
@ $D6A8 label=Run_Script_Wig
D $D6A8 Processes the script up to the next layout, using the position at
. #R$D638.
  $D6A8,$04 Point #REGix at #R$CE3D.
  $D6AC,$06 Return if Diana is wearing it.
  $D6B2,$03 Call #R$93A4.
  $D6B5,$06 Continue from the position at #R$D638.
  $D6BB,$03 Call #R$D6C5.
  $D6BE,$06 Save the new position at #R$D638.
  $D6C4,$01 Return.

c $D6C5 Update Wig
@ $D6C5 label=Update_Wig
D $D6C5 Makes the wig react to the last shot from the gun.
R $D6C5 IX Address of the state data for the wig
  $D6C5,$07 Jump to #R$9CCE if the wig is busy.
  $D6CC,$08 Jump to #R$9CCE if it hasn't been shot at.
  $D6D4,$04 Jump to #R$D6E2 if it wasn't hit.
  $D6D8,$04 Show that the wig has reacted.
  $D6DC,$06 Switch to the script at #R$D672.
N $D6E2 The shot didn't hit the wig, but it might have been close.
@ $D6E2 label=Update_Wig_TestRight
  $D6E2,$04 Jump to #R$D6F0 if it isn't to be pushed right.
  $D6E6,$04 Show that the wig has reacted.
  $D6EA,$06 Switch to the script at #R$D68C.
N $D6F0 The shot could have passed on the other side.
@ $D6F0 label=Update_Wig_TestLeft
  $D6F0,$05 Jump to #R$9CCE if it isn't to be pushed left.
  $D6F5,$04 Show that the wig has reacted.
  $D6F9,$06 Switch to the script at #R$D69A.

c $D6FF Choose Hop Direction
@ $D6FF label=Script_ChooseHopDirection
D $D6FF Script instruction #N$4E: picks at random between hopping to the right
. (#R$D642) and hopping to the left (#R$D658).
  $D6FF,$05 Pick a random number from #N$00 to #N$01 using #R$955A.
  $D704,$03 Jump to #R$D70C if it is #N$00.
  $D707,$05 Carry on from the script at #R$D642, to hop right.
  $D70C,$06 Carry on from the script at #R$D658, to hop left.

c $D712 Move Wig Up
@ $D712 label=Script_MoveWigUp
D $D712 Script instruction #N$4B: moves the wig up by one character, unless it
. has reached the top.
  $D712,$08 Jump to #R$9CCE if the wig is at the top of its range.
  $D71A,$06 Move it up by one character.
  $D720,$03 Jump to #R$9CCE.

c $D723 Move Wig Down
@ $D723 label=Script_MoveWigDown
D $D723 Script instruction #N$4A: moves the wig down by one character, and
. checks whether it has landed on Diana.
  $D723,$08 Jump to #R$9CCE if the wig is on the ground.
  $D72B,$06 Move it down by one character.
  $D731,$03 Call #R$D737.
  $D734,$03 Jump to #R$9CCE.

c $D737 Test Wig On Diana
@ $D737 label=Test_WigOnDiana
D $D737 Puts the wig on Diana if it has just landed on her head.
R $D737 IX Address of the state data for the wig
  $D737,$04 Point #REGiy at #R$CE49.
  $D73B,$06 Return if the wig isn't in room #N$06.
  $D741,$07 Return if it isn't in the same column as her.
  $D748,$07 Return if it isn't level with the top of her head.
  $D74F,$04 Show that Diana is wearing the wig.
  $D753,$04 Hide the wig, by setting its depth to #N$00.
  $D757,$04 Show that she has asked for the wig and is wearing it.
  $D75B,$04 Reset her busy flag.
  $D75F,$06 Switch Diana to the script at #R$D4AC.
  $D765,$01 Return.

c $D766 Move Wig Right
@ $D766 label=Script_MoveWigRight
D $D766 Script instruction #N$4C: moves the wig one character to the right, and
. on to the next room if it has reached the edge.
  $D766,$04 Store the right-hand edge of the room in #REGe.
  $D76A,$08 Jump to #R$D77A if the player can see this room.
  $D772,$06 Jump to #R$D78E if the wig hasn't reached the edge.
  $D778,$02 Jump to #R$D780.
N $D77A The player can see this room, so let the wig go all the way out of view.
@ $D77A label=Script_MoveWigRight_InView
  $D77A,$06 Jump to #R$D78E unless the wig has gone completely past the edge.
N $D780 The wig carries on into the room on the right, unless there isn't one.
@ $D780 label=Script_MoveWigRight_NextRoom
  $D780,$08 Jump to #R$9CCE if this is the last room (#N$06).
  $D788,$03 Call #R$97F6.
  $D78B,$03 Call #R$9781.
N $D78E The wig still moves when it has just changed rooms.
@ $D78E label=Script_MoveWigRight_Move
  $D78E,$06 Move the wig right by one character.
  $D794,$03 Jump to #R$9CCE.

c $D797 Move Wig Left
@ $D797 label=Script_MoveWigLeft
D $D797 Script instruction #N$4D: moves the wig one character to the left, and
. on to the next room if it has reached the edge.
  $D797,$08 Jump to #R$D7A6 if the player can't see this room.
  $D79F,$05 Check whether the wig has gone completely past the left-hand edge.
  $D7A4,$02 Jump to #R$D7AB.
N $D7A6 The player can't see this room, so the wig can leave as soon as it
. reaches the edge.
@ $D7A6 label=Script_MoveWigLeft_OutOfView
  $D7A6,$05 Check whether the wig has reached the left-hand edge.
N $D7AB The wig carries on into the room on the left if it has gone far enough.
@ $D7AB label=Script_MoveWigLeft_NextRoom
  $D7AB,$02 Jump to #R$D7BB if it hasn't.
  $D7AD,$08 Jump to #R$9CCE if this is the first room (#N$02).
  $D7B5,$03 Call #R$9818.
  $D7B8,$03 Call #R$97A0.
N $D7BB The wig still moves when it has just changed rooms.
@ $D7BB label=Script_MoveWigLeft_Move
  $D7BB,$06 Move the wig left by one character.
  $D7C1,$03 Jump to #R$9CCE.

b $D7C4 Graphic Layout: Runaway Wig
@ $D7C4 label=GraphicLayout_RunawayWig
D $D7C4 The wig that hops around, whose eyes follow the character at #R$CE3D.
N $D7C4 #UDGTABLE
. { #LAYOUT$C4,$D7,$03,$0F,$0C,$06,$03(layout-d7c4) }
. UDGTABLE#
  $D7C4,$0B,$0B Increment the index and jump to one of #R$D7E1, #R$D7CF,
. #R$D7F7, #R$D7CF.
N $D7CF #UDGTABLE
. { #LAYOUT$CF,$D7,$03,$0F,$0C,$06,$03(layout-d7cf) }
. UDGTABLE#
  $D7CF,$03 Process the nested layout at #R$D834, then return to the base
. coordinates.
  $D7D2,$03 Process the nested layout at #R$D88D, then return to the base
. coordinates.
N $D7D5 #UDGTABLE
. { #LAYOUT$D5,$D7,$03,$0F,$0D,$02,$02(layout-d7d5) }
. UDGTABLE#
  $D7D5,$03 Move the cursor down by #N$01.
  $D7D8,$02 Set the current attribute to #COLOUR$06.
  $D7DA,$02 Draw tile #N($64), then move left by #N$01 and down by #N($01),
. taking the paper from the background.
  $D7DC,$02 Draw tile #N($65), then move right by #N($01), taking the paper from
. the background.
  $D7DE,$02 Draw tile #N($66), then move right by #N($01), taking the paper from
. the background.
  $D7E0,$01 Load the stored coordinates and return.
N $D7E1 #UDGTABLE
. { #LAYOUT$E1,$D7,$03,$0F,$0B,$06,$04(layout-d7e1) }
. UDGTABLE#
  $D7E1,$03 Process the nested layout at #R$D834, then return to the base
. coordinates.
  $D7E4,$03 Process the nested layout at #R$D87D, then return to the base
. coordinates.
N $D7E7 #UDGTABLE
. { #LAYOUT$E7,$D7,$03,$13,$0B,$02,$04(layout-d7e7) }
. UDGTABLE#
  $D7E7,$03 Move the cursor right by #N$04 and up by #N$01.
  $D7EA,$02 Set the current attribute to yellow ink on black paper, mirrored
. (#N$86).
  $D7EC,$02 Draw tile #N($68), then move down by #N($01), taking the paper from
. the background.
  $D7EE,$02 Draw tile #N($69), then move left by #N$01 and down by #N($01),
. taking the paper from the background.
  $D7F0,$02 Draw tile #N($6B), then move right by #N($01), taking the paper from
. the background.
  $D7F2,$02 Draw tile #N($6A), then move left by #N$01 and down by #N($01),
. taking the paper from the background.
  $D7F4,$02 Draw tile #N($6C), then move right by #N($01), taking the paper from
. the background.
  $D7F6,$01 Load the stored coordinates and return.
N $D7F7 #UDGTABLE
. { #LAYOUT$F7,$D7,$03,$10,$0C,$04,$04(layout-d7f7) }
. UDGTABLE#
  $D7F7,$03 Process the nested layout at #R$D834, then return to the base
. coordinates.
  $D7FA,$03 Process the nested layout at #R$D828, then return to the base
. coordinates.
N $D7FD #UDGTABLE
. { #LAYOUT$FD,$D7,$03,$13,$0D,$01,$03(layout-d7fd) }
. UDGTABLE#
  $D7FD,$03 Move the cursor right by #N$03 and down by #N$01.
  $D800,$02 Set the current attribute to yellow ink on black paper, mirrored
. (#N$86).
  $D802,$02 Draw tile #N($6D), then move down by #N($01), taking the paper from
. the background.
  $D804,$02 Draw tile #N($6E), then move down by #N($01), taking the paper from
. the background.
  $D806,$02 Draw tile #N($6F), then move right by #N($01), taking the paper from
. the background.
  $D808,$01 Load the stored coordinates and return.
N $D809 #UDGTABLE
. { #LAYOUT$09,$D8,$03,$10,$0B,$05,$05(layout-d809) }
. UDGTABLE#
  $D809,$03 Process the nested layout at #R$D839, then return to the base
. coordinates.
  $D80C,$03 Process the nested layout at #R$D851, then return to the base
. coordinates.
  $D80F,$03 Process the nested layout at #R$D81A, then return to the base
. coordinates.
  $D812,$08 Jump to one of #R$D7E7, #R$D88D, #R$D7FD at random.
N $D81A #UDGTABLE
. { #LAYOUT$1A,$D8,$03,$0F,$0B,$02,$04(layout-d81a) }
. UDGTABLE#
  $D81A,$08 Jump to one of #R$D87D, #R$D7D5, #R$D828 at random.
N $D822 #UDGTABLE
. { #LAYOUT$22,$D8,$0A,$10,$0C,$04,$04(layout-d822) }
. UDGTABLE#
  $D822,$03 Process the nested layout at #R$D834, then return to the base
. coordinates.
  $D825,$03 Process the nested layout at #R$D7FD, then return to the base
. coordinates.
N $D828 #UDGTABLE
. { #LAYOUT$28,$D8,$03,$10,$0D,$01,$03(layout-d828) }
. UDGTABLE#
  $D828,$03 Move the cursor down by #N$01.
  $D82B,$02 Set the current attribute to #COLOUR$06.
  $D82D,$02 Draw tile #N($6D), then move down by #N($01), taking the paper from
. the background.
  $D82F,$02 Draw tile #N($6E), then move down by #N($01), taking the paper from
. the background.
  $D831,$02 Draw tile #N($6F), then move right by #N($01), taking the paper from
. the background.
  $D833,$01 Load the stored coordinates and return.
N $D834 #UDGTABLE
. { #LAYOUT$34,$D8,$0A,$10,$0C,$04,$03(layout-d834) }
. UDGTABLE#
  $D834,$02 Set the graphic set to #R$E855(#N$03).
  $D836,$03 Process the nested layout at #R$D85E, then return to the base
. coordinates.
N $D839 #UDGTABLE
. { #LAYOUT$39,$D8,$03,$10,$0C,$04,$03(layout-d839) }
. UDGTABLE#
  $D839,$02 Set the graphic set to #R$E855(#N$03).
  $D83B,$03 Draw tile #N$62 in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $D83E,$03 Draw tile #N$63 in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $D841,$03 Draw tile #N$63 in yellow ink on black paper, mirrored (#N$86), then
. move right by #N($01), taking the paper from the background.
  $D844,$03 Draw tile #N$62 in yellow ink on black paper, mirrored (#N$86), then
. move right by #N($01), taking the paper from the background.
  $D847,$03 Move the cursor left by #N$03 and down by #N$02.
  $D84A,$03 Draw tile #N$67 in yellow ink on black paper (#N$06), then move
. right by #N($01), taking the paper from the background.
  $D84D,$03 Draw tile #N$67 in yellow ink on black paper, mirrored (#N$86), then
. move right by #N($01), taking the paper from the background.
  $D850,$01 Load the stored coordinates and return.
N $D851 #UDGTABLE
. { #LAYOUT$51,$D8,$03,$11,$0D,$02,$01(layout-d851) }
. UDGTABLE#
  $D851,$03 Move the cursor right by #N$01 and down by #N$01.
  $D854,$0A,$0A Jump to one of #R$D868, #R$D876, #R$D876, #R$D86F at random.
N $D85E #UDGTABLE
. { #LAYOUT$5E,$D8,$03,$11,$0D,$02,$01(layout-d85e) }
. UDGTABLE#
  $D85E,$03 Move the cursor right by #N$01 and down by #N$01.
  $D861,$07 Jump to #R$D876, #R$D868 or #R$D86F if the character at #R$CE3D is
. level with, to the right of, or to the left of this one.
N $D868 #UDGTABLE
. { #LAYOUT$68,$D8,$03,$10,$0C,$02,$01(layout-d868) }
. UDGTABLE#
  $D868,$03 Draw tile #N$70 in black ink on yellow paper (#N$30), then move
. right by #N$01.
  $D86B,$03 Draw tile #N$70 in black ink on yellow paper (#N$30), then move
. right by #N$01.
  $D86E,$01 Load the stored coordinates and return.
N $D86F #UDGTABLE
. { #LAYOUT$6F,$D8,$03,$10,$0C,$02,$01(layout-d86f) }
. UDGTABLE#
  $D86F,$03 Draw tile #N$70 in black ink on yellow paper, mirrored (#N$B0), then
. move right by #N$01.
  $D872,$03 Draw tile #N$70 in black ink on yellow paper, mirrored (#N$B0), then
. move right by #N$01.
  $D875,$01 Load the stored coordinates and return.
N $D876 #UDGTABLE
. { #LAYOUT$76,$D8,$03,$10,$0C,$02,$01(layout-d876) }
. UDGTABLE#
  $D876,$03 Draw tile #N$71 in black ink on yellow paper (#N$30), then move
. right by #N$01.
  $D879,$03 Draw tile #N$71 in black ink on yellow paper (#N$30), then move
. right by #N$01.
  $D87C,$01 Load the stored coordinates and return.
N $D87D #UDGTABLE
. { #LAYOUT$7D,$D8,$03,$0F,$0B,$02,$04(layout-d87d) }
. UDGTABLE#
  $D87D,$03 Move the cursor left by #N$01 and up by #N$01.
  $D880,$02 Set the current attribute to #COLOUR$06.
  $D882,$02 Draw tile #N($68), then move down by #N($01), taking the paper from
. the background.
  $D884,$02 Draw tile #N($69), then move down by #N($01), taking the paper from
. the background.
  $D886,$02 Draw tile #N($6A), then move right by #N($01), taking the paper from
. the background.
  $D888,$02 Draw tile #N($6B), then move down by #N($01), taking the paper from
. the background.
  $D88A,$02 Draw tile #N($6C), then move right by #N($01), taking the paper from
. the background.
  $D88C,$01 Load the stored coordinates and return.
N $D88D #UDGTABLE
. { #LAYOUT$8D,$D8,$03,$13,$0D,$02,$02(layout-d88d) }
. UDGTABLE#
  $D88D,$03 Move the cursor right by #N$03 and down by #N$01.
  $D890,$02 Set the current attribute to yellow ink on black paper, mirrored
. (#N$86).
  $D892,$02 Draw tile #N($64), then move down by #N($01), taking the paper from
. the background.
  $D894,$02 Draw tile #N($66), then move right by #N($01), taking the paper from
. the background.
  $D896,$02 Draw tile #N($65), then move right by #N($01), taking the paper from
. the background.
  $D898,$01 Load the stored coordinates and return.

c $D899 Set Pending Sound
@ $D899 label=Set_PendingSound
D $D899 Requests a sound, which #R$D956 plays once the room has been drawn. Only
. one sound can be waiting, and sounds with lower numbers are more important.
E $D899 View the equivalent code in;
. #LIST
. { #TRAPDOOR$F8F9 }
. LIST#
  $D899,$02 Return if no sound has been requested.
  $D89B,$01 Stash #REGde on the stack.
  $D89C,$01 Store the requested sound in #REGe.
  $D89D,$06 Jump to #R$D8A8 if there is no sound waiting at *#R$6D9B.
N $D8A3 A sound is already waiting, so keep whichever one has the lower number.
  $D8A3,$03 Jump to #R$D8A8 if the requested sound is at least as important.
  $D8A6,$01 Restore #REGde from the stack.
  $D8A7,$01 Return.
N $D8A8 The requested sound replaces any other.
@ $D8A8 label=Set_PendingSound_Replace
  $D8A8,$04 Write the requested sound to *#R$6D9B.
  $D8AC,$01 Restore #REGde from the stack.
  $D8AD,$01 Return.

b $D8AE Sound Data
@ $D8AE label=SoundData
D $D8AE Eight bytes for each sound: the number of passes, the number of pulses
. in each pass, the lengths of the second and first halves of a pulse, the
. change in each of these lengths after a pulse (first half, then second half),
. the high byte of the address of some noise (or #N$80 for none), and one that
. is not used.
E $D8AE View the equivalent code in;
. #LIST
. { #TRAPDOOR$F90F }
. LIST#
  $D8AE,$01
  $D8AF,$A7,$08

c $D956 Play Pending Sound
@ $D956 label=Play_PendingSound
D $D956 Plays the sound at *#R$6D9B, if there is one, using its entry in the
. table at #R$D8AF.
E $D956 View the equivalent code in;
. #LIST
. { #TRAPDOOR$F9AF }
. LIST#
  $D956,$05 Return if no sound has been requested.
  $D95B,$01 Sounds are numbered from #N$01.
  $D95C,$02 Stash #REGix on the stack.
  $D95E,$0C Point #REGix at the entry for the sound, which uses eight bytes.
  $D96A,$04 Clear *#R$6D9B.
  $D96E,$03 Fetch the number of passes.
N $D971 Every pass starts with the same length of pulse.
@ $D971 label=Play_PendingSound_Pass_Loop
  $D971,$03 Fetch the number of pulses in each pass.
  $D974,$06 Fetch the starting lengths of the two halves of a pulse.
  $D97A,$03 Fetch the high byte of the noise address.
N $D97D One pulse turns the speaker on for a while, and then off again.
@ $D97D label=Play_PendingSound_Pulse_Loop
  $D97D,$01 Stash the two counters on the stack.
  $D97E,$03 Use the current text attribute as the colour of the border.
  $D981,$04 Turn on the speaker.
  $D985,$04 Wait for the first half of the pulse.
  $D989,$04 Jump to #R$D99B if this sound has no noise.
  $D98D,$0E Wait for a time taken from one byte of the ROM, which makes the
. sound rough.
N $D99B The speaker is off for the second half of the pulse.
@ $D99B label=Play_PendingSound_SecondHalf
  $D99B,$04 Turn off the speaker.
  $D99F,$04 Wait for the second half of the pulse.
  $D9A3,$05 Change the length of the first half.
  $D9A8,$05 Change the length of the second half.
  $D9AD,$01 Restore the two counters from the stack.
  $D9AE,$02 Decrease the pulse counter by one and loop back to #R$D97D until
. this pass is complete.
  $D9B0,$03 Decrease the pass counter by one and loop back to #R$D971 until the
. sound is complete.
  $D9B3,$02 Restore #REGix from the stack.
  $D9B5,$01 Return.

g $D9B6 Key Definitions
@ $D9B6 label=KeyDefinitions
D $D9B6 The keys for right, left, down, up and fire.
E $D9B6 View the equivalent code in;
. #LIST
. { #TRAPDOOR$F5FB }
. LIST#
T $D9B6,$05,$01

c $D9BB Read Keyboard
@ $D9BB label=Read_Keyboard
D $D9BB Finds the first key that is being pressed, apart from CAPS SHIFT and
. SYMBOL SHIFT.
R $D9BB O:A Character for the key, from the table at #R$D9FC, or zero if there isn't one
E $D9BB View the equivalent code in;
. #LIST
. { #TRAPDOOR$F640 }
. LIST#
  $D9BB,$01 Switch to the shadow registers.
  $D9BC,$03 Start from the bottom-left half row of the keyboard (port #N$FEFE).
  $D9BF,$03 Point #REGhl' at the characters at #R$D9FC.
  $D9C2,$02 Read the keys in this half row.
  $D9C4,$02 Ignore CAPS SHIFT.
  $D9C6,$02,b$01 Keep only bits 0-4.
  $D9C8,$02,b$01 Flip these, so that a set bit is a key that is being pressed.
  $D9CA,$02 Jump to #R$D9F2 if there is one.
  $D9CC,$04 Move on to the characters for the next half row.
  $D9D0,$02 There are #N$06 half rows between the ones with the shift keys.
N $D9D2 The shift keys are in the first and last half rows, so these can all be
. treated the same.
@ $D9D2 label=Read_Keyboard_Loop
  $D9D2,$04 Read the keys in the next half row.
  $D9D6,$02,b$01 Keep only bits 0-4.
  $D9D8,$02,b$01 Flip these, so that a set bit is a key that is being pressed.
  $D9DA,$02 Jump to #R$D9F2 if there is one.
  $D9DC,$05 Move on to the characters for the next half row.
  $D9E1,$03 Decrease the counter by one and loop back to #R$D9D2 until all of
. them have been read.
  $D9E4,$04 Read the keys in the bottom-right half row (port #N$7FFE).
  $D9E8,$02 Ignore SYMBOL SHIFT.
  $D9EA,$02,b$01 Keep only bits 0-4.
  $D9EC,$02,b$01 Flip these, so that a set bit is a key that is being pressed.
  $D9EE,$02 Jump to #R$D9F2 if there is one.
  $D9F0,$01 Switch back to the normal registers.
  $D9F1,$01 Return.
N $D9F2 A key is being pressed, so shift the bits along to find out which one it
. is.
@ $D9F2 label=Read_Keyboard_Found
  $D9F2,$04 Jump to #R$D9F9 if this is the key that is being pressed.
  $D9F6,$01 Move on to the next character.
  $D9F7,$02 Jump to #R$D9F2.
@ $D9F9 label=Read_Keyboard_Return
  $D9F9,$01 Fetch the character for the key.
  $D9FA,$01 Switch back to the normal registers.
  $D9FB,$01 Return.

b $D9FC Keyboard Characters
@ $D9FC label=KeyboardCharacters
D $D9FC The character for each key, in the order that #R$D9BB reads them.
E $D9FC View the equivalent code in;
. #LIST
. { #TRAPDOOR$F67E }
. LIST#
  $D9FC,$28,$05

c $DA24 Read Controls
@ $DA24 label=Read_Controls
D $DA24 Works out which controls are being pressed, from the joystick or the
. keyboard, and writes them to *#R$6D89. It also prints the menu when it is
. needed.
E $DA24 View the equivalent code in;
. #LIST
. { #TRAPDOOR$F603 }
. LIST#
  $DA24,$07 Jump to #R$DA30 if the menu doesn't need to be printed.
  $DA2B,$02 Show that it has been printed.
  $DA2D,$03 Call #R$8679.
N $DA30 See whether the joystick is being used.
@ $DA30 label=Read_Controls_Joystick
  $DA30,$04 Clear *#R$6D89.
  $DA34,$06 Jump to #R$DA40 if the joystick isn't in use.
  $DA3A,$02 Read the Kempston joystick port.
  $DA3C,$02,b$01 Keep only bits 0-4.
  $DA3E,$02 Jump to #R$DA5C if the joystick is being used.
N $DA40 The joystick isn't being used, so try the keyboard.
@ $DA40 label=Read_Controls_Keyboard
  $DA40,$03 Call #R$D9BB.
  $DA43,$02 Return if no keys are being pressed.
  $DA45,$02 Start with bit 0, for right.
  $DA47,$02 There are #N$05 keys to check.
  $DA49,$03 Point #REGhl at #R$D9B6.
N $DA4C Compare the key with the one for each control.
@ $DA4C label=Read_Controls_Loop
  $DA4C,$03 Jump to #R$DA57 if this is the key that is being pressed.
  $DA4F,$03 Move on to the next key, and the next bit.
  $DA52,$02 Decrease the key counter by one and loop back to #R$DA4C until all
. of them have been checked.
  $DA54,$01 The key isn't used, so there are no controls to write.
  $DA55,$02 Jump to #R$DA5C.
N $DA57 The bit for the control is in #REGe.
@ $DA57 label=Read_Controls_Found
  $DA57,$05 Jump to #R$DA60 if this is the sixth key. There are only five, so
. this never happens.
N $DA5C The joystick uses the same bits as the keyboard.
@ $DA5C label=Read_Controls_Write
  $DA5C,$03 Write the controls to *#R$6D89.
  $DA5F,$01 Return.
N $DA60 This unused code pauses the game until another key is pressed.
@ $DA60 label=Read_Controls_Pause
  $DA60,$06 Jump to #R$DA60 until #R$D9BB finds that the key has been released.
N $DA66 The pause ends when another key is pressed.
@ $DA66 label=Read_Controls_WaitForKey
  $DA66,$06 Jump to #R$DA66 until #R$D9BB finds another key.
  $DA6C,$01 Return.

c $DA6D Colourise Background
@ $DA6D label=ColouriseBackground
D $DA6D Clears the two rows of the screen that hold the message.
R $DA6D O:HL The attribute buffer address for the messaging area
  $DA6D,$03 Fetch the address of the messaging area from *#R$6DC2.
  $DA70,$01 Stash this address on the stack.
  $DA71,$02 Set a counter of #N$40 which will set two rows of character blocks
. (messaging is double-height, so this is a single message).
  $DA73,$03 Fetch the current text attribute from *#R$6DA5.
N $DA76 Clear one cell at a time.
@ $DA76 label=ColouriseBackground_Loop
  $DA76,$01 Write the attribute to the cell.
  $DA77,$01 Move on to the next cell.
  $DA78,$02 Decrease the counter by one and loop back to #R$DA76 until both rows
. are clear.
  $DA7A,$01 Restore #REGhl from the stack.
  $DA7B,$01 Return.

c $DA7C Set Messaging Area
@ $DA7C label=SetMessagingArea
D $DA7C Prints a message at the bottom of the screen.
  $DA7C,$01 Stash #REGhl on the stack.
  $DA7D,$06 Write #N$5AC0 (attribute buffer) to *#R$6DC2.
  $DA83,$03 Call #R$DA88.
  $DA86,$01 Restore #REGhl from the stack.
  $DA87,$01 Return.

c $DA88 Handler: Messaging
@ $DA88 label=Handler_Messaging
D $DA88 Prints a message in the current language, in the middle of the line at
. *#R$6DC2. #R$DAD5 prints any text, with the attribute in #REGa.
R $DA88 B Message ID
  $DA88,$05 Write #N$28 to *#R$6D8B.
  $DA8D,$01 Stash the message ID on the stack.
  $DA8E,$04 Point #REGiy at #R$DB22.
  $DA92,$03 Fetch the selected language from *#R$85EA.
N $DA95 Keep doubling the *#R$85EA value until it equals #N$0100.
@ $DA95 label=FindLanguage
  $DA95,$02 Double the value in #REGa.
  $DA97,$02 Jump to #R$DA9F when #REGa crosses the #N$FF/ #N$00 boundary.
  $DA99,$04 Increment the language pointer by two, to point to the next
. language.
  $DA9D,$02 Loop back to #R$DA95.
N $DA9F Found the desired language.
@ $DA9F label=FoundLanguage
  $DA9F,$0B Point #REGiy at the messages for this language.
  $DAAA,$03 Call #R$DA6D.
  $DAAD,$01 Restore the message ID from the stack.
N $DAAE The messages are separated by terminators, so count them to find the
. right one.
@ $DAAE label=LocateMessage_Loop
  $DAAE,$03 Load the current character from the message pointer.
  $DAB1,$02 Check for a terminator character.
  $DAB3,$02 Increment the message pointer by one.
  $DAB5,$02 Loop back to #R$DAAE if the character is not a terminator character.
  $DAB7,$02 Decrease the message number by one, and loop back to #R$DAAE until
. it is zero (and so the correct message has been located).
N $DAB9 The correct message has now been found. Now work out how many
. characters it is in length.
  $DAB9,$03 Start the message length at zero.
  $DABC,$02 Stash the start of the message on the stack.
N $DABE The length is needed to put the message in the middle of the line.
@ $DABE label=FindLengthOfMessage_Loop
  $DABE,$03 Read the next character in the message string.
  $DAC1,$04 If this is a terminator character, jump to #R$DACA.
  $DAC5,$02 Increment the message pointer by one.
  $DAC7,$01 Increment the message length by one.
  $DAC8,$02 Loop back to #R$DABE.
N $DACA #REGe contains the message length. Now print the message string to the
. screen but centre it first.
@ $DACA label=CalculatePrintPosition
  $DACA,$07 Subtract the message length from the maximum width of the screen
. (#N$20 characters), and divide the result by two.
. Add this left padding to #REGhl to set the print position.
  $DAD1,$02 Restore the message string pointer from the stack.
  $DAD3,$02 Use #N$4F for the text (bright white ink on blue paper).
N $DAD5 This entry point prints any text with the attribute in #REGa, at the
. position in #REGhl.
@ $DAD5 label=PrintMessage
  $DAD5,$03 Write the attribute to *#R$6D96.
N $DAD8 Print one character at a time, until the terminator.
@ $DAD8 label=PrintMessage_Loop
  $DAD8,$03 Read the next character in the message string.
  $DADB,$03 Return if this is the terminator character.
  $DADE,$03 Set the character to print in #REGde.
  $DAE1,$03 Call #R$DAE9.
  $DAE4,$01 Increment the attribute buffer position by one.
  $DAE5,$02 Increment the message pointer by one.
  $DAE7,$02 Loop back round to #R$DAD8.

c $DAE9 Print Double-Height Text Character
@ $DAE9 label=PrintDoubleHeightCharacter
D $DAE9 Prints one character, which covers two cells.
R $DAE9 HL Attribute buffer address at which to print the character
R $DAE9 DE Character to print
  $DAE9,$03 Each row of the attribute buffer uses #N($0020,$04,$04) bytes.
  $DAEC,$01 Stash the attribute buffer address on the stack.
  $DAED,$04 Multiply the character by eight.
N $DAF1 The address in this instruction is set by #R$8679 and #R$874C.
  $DAF1,$05 Add the address of the font, and store the result in #REGde.
  $DAF6,$01 Restore the attribute buffer address from the stack.
  $DAF7,$03 Call #R$DB02 for the top half.
  $DAFA,$01 Move down by one row.
  $DAFB,$03 Call #R$DB02 for the bottom half.
  $DAFE,$03 Move back up by one row.
  $DB01,$01 Return.

c $DB02 Print Half A Double-Height Text Character
@ $DB02 label=PrintHalfDoubleHeightTextCharacter
D $DB02 Draws four rows of a character, each one twice, with a bold effect.
R $DB02 DE #HTML(<a rel="noopener nofollow" href="https://skoolkit.ca/disassemblies/rom/hex/asm/3D00.html">#N$3C00</a> + #N$08 × character index [+#N$04 for second run-through] (i.e. points to ROM graphic data for the character of interest))
R $DB02 HL Attribute buffer address at which to print character
  $DB02,$02 Stash #REGhl and #REGbc on the stack.
  $DB04,$03 Load #R$6D96 into #REGa.
  $DB07,$01 Write this to attribute buffer.
  $DB08,$04 Multiply the most significant byte (MSB) of the attribute buffer
. address by #N$08 to put it on the same scale as the MSB of the display buffer
. address MSB (see notes).
  $DB0C,$02,b$01 Drop the most significant bit to point to the correct location
. in the display buffer.
  $DB0E,$01 Load back into #REGhl (#REGl is unaffected, as it should be).
  $DB0F,$02 Set #REGb to #N$04 (loop counter).
N $DB11 Merging each row with a shifted copy of itself makes the character bold.
@ $DB11 label=PrintHalfDoubleHeightTextCharacter_Loop
  $DB11,$02 Load a byte from the graphic data into #REGc.
  $DB13,$02 Shift bitmap data left one pixel in #REGc.
  $DB15,$01 Merge this into bitmap data already in #REGa to give a "bold"
. typeface appearance.
  $DB16,$02,b$01 Drop the leftmost bit to prevent one character touching the
. next (space between letters).
  $DB18,$04 Load the bitmap data into two consecutive rows to provide
. double-height (#N$02 chars) text.
  $DB1C,$01 Advance to next byte of graphic data.
  $DB1D,$02 Loop back to #R$DB11 to repeat for next row of graphic data.
  $DB1F,$02 Restore #REGbc and #REGhl from the stack.
  $DB21,$01 Return.

w $DB22 Table: Messaging
@ $DB22 label=Table_Messaging
D $DB22 Addresses of the messages for each language, in the order German,
. Spanish, French, Italian and English.
  $DB22,$02 #N((#PC-$DB22)/$02): #D(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
L $DB22,$02,$05

t $DB2C Messaging: Spanish
@ $DB2C label=Messaging_Spanish
D $DB2C The Spanish messages, which #R$DA88 finds by counting terminators.
B $DB2C,$01 Terminator.
  $DB2D,$20 #N$01: "#STR#(#PC),$0C,($b==$24)".
B $DB4D,$01 Terminator.
  $DB4E,$0F #N$02: "#STR#(#PC),$0C,($b==$24)".
B $DB5D,$01 Terminator.
  $DB5E,$01 #N$03: "#STR#(#PC),$0C,($b==$24)".
B $DB5F,$01 Terminator.
  $DB60,$15 #N$04: "#STR#(#PC),$0C,($b==$24)".
B $DB75,$01 Terminator.
  $DB76,$1B #N$05: "#STR#(#PC),$0C,($b==$24)".
B $DB91,$01 Terminator.
  $DB92,$14 #N$06: "#STR#(#PC),$0C,($b==$24)".
B $DBA6,$01 Terminator.
  $DBA7,$18 #N$07: "#STR#(#PC),$0C,($b==$24)".
B $DBBF,$01 Terminator.
  $DBC0,$01 #N$08: "#STR#(#PC),$0C,($b==$24)".
B $DBC1,$01 Terminator.
  $DBC2,$18 #N$09: "#STR#(#PC),$0C,($b==$24)".
B $DBDA,$01 Terminator.
  $DBDB,$12 #N$0A: "#STR#(#PC),$0C,($b==$24)".
B $DBED,$01 Terminator.
  $DBEE,$18 #N$0B: "#STR#(#PC),$0C,($b==$24)".
B $DC06,$01 Terminator.
  $DC07,$10 #N$0C: "#STR#(#PC),$0C,($b==$24)".
B $DC17,$01 Terminator.
  $DC18,$16 #N$0D: "#STR#(#PC),$0C,($b==$24)".
B $DC2E,$01 Terminator.

t $DC2F Messaging: French
@ $DC2F label=Messaging_French
D $DC2F The French messages, which #R$DA88 finds by counting terminators.
B $DC2F,$01 Terminator.
  $DC30,$1D #N$01: "#STR#(#PC),$0C,($b==$24)".
B $DC4D,$01 Terminator.
  $DC4E,$18 #N$02: "#STR#(#PC),$0C,($b==$24)".
B $DC66,$01 Terminator.
  $DC67,$01 #N$03: "#STR#(#PC),$0C,($b==$24)".
B $DC68,$01 Terminator.
  $DC69,$10 #N$04: "#STR#(#PC),$0C,($b==$24)".
B $DC79,$01 Terminator.
  $DC7A,$19 #N$05: "#STR#(#PC),$0C,($b==$24)".
B $DC93,$01 Terminator.
  $DC94,$1E #N$06: "#STR#(#PC),$0C,($b==$24)".
B $DCB2,$01 Terminator.
  $DCB3,$18 #N$07: "#STR#(#PC),$0C,($b==$24)".
B $DCCB,$01 Terminator.
  $DCCC,$01 #N$08: "#STR#(#PC),$0C,($b==$24)".
B $DCCD,$01 Terminator.
  $DCCE,$1F #N$09: "#STR#(#PC),$0C,($b==$24)".
B $DCED,$01 Terminator.
  $DCEE,$12 #N$0A: "#STR#(#PC),$0C,($b==$24)".
B $DD00,$01 Terminator.
  $DD01,$1C #N$0B: "#STR#(#PC),$0C,($b==$24)".
B $DD1D,$01 Terminator.
  $DD1E,$16 #N$0C: "#STR#(#PC),$0C,($b==$24)".
B $DD34,$01 Terminator.
  $DD35,$1D #N$0D: "#STR#(#PC),$0C,($b==$24)".
B $DD52,$01 Terminator.

t $DD53 Messaging: German
@ $DD53 label=Messaging_German
D $DD53 The German messages, which #R$DA88 finds by counting terminators.
B $DD53,$01 Terminator.
  $DD54,$1C #N$01: "#STR#(#PC),$0C,($b==$24)".
B $DD70,$01 Terminator.
  $DD71,$0F #N$02: "#STR#(#PC),$0C,($b==$24)".
B $DD80,$01 Terminator.
  $DD81,$01 #N$03: "#STR#(#PC),$0C,($b==$24)".
B $DD82,$01 Terminator.
  $DD83,$16 #N$04: "#STR#(#PC),$0C,($b==$24)".
B $DD99,$01 Terminator.
  $DD9A,$1A #N$05: "#STR#(#PC),$0C,($b==$24)".
B $DDB4,$01 Terminator.
  $DDB5,$1F #N$06: "#STR#(#PC),$0C,($b==$24)".
B $DDD4,$01 Terminator.
  $DDD5,$1C #N$07: "#STR#(#PC),$0C,($b==$24)".
B $DDF1,$01 Terminator.
  $DDF2,$01 #N$08: "#STR#(#PC),$0C,($b==$24)".
B $DDF3,$01 Terminator.
  $DDF4,$19 #N$09: "#STR#(#PC),$0C,($b==$24)".
B $DE0D,$01 Terminator.
  $DE0E,$13 #N$0A: "#STR#(#PC),$0C,($b==$24)".
B $DE21,$01 Terminator.
  $DE22,$16 #N$0B: "#STR#(#PC),$0C,($b==$24)".
B $DE38,$01 Terminator.
  $DE39,$10 #N$0C: "#STR#(#PC),$0C,($b==$24)".
B $DE49,$01 Terminator.
  $DE4A,$1C #N$0D: "#STR#(#PC),$0C,($b==$24)".
B $DE66,$01 Terminator.

t $DE67 Messaging: Italian
@ $DE67 label=Messaging_Italian
D $DE67 The Italian messages, which #R$DA88 finds by counting terminators.
B $DE67,$01 Terminator.
  $DE68,$1D #N$01: "#STR#(#PC),$0C,($b==$24)".
B $DE85,$01 Terminator.
  $DE86,$0B #N$02: "#STR#(#PC),$0C,($b==$24)".
B $DE91,$01 Terminator.
  $DE92,$01 #N$03: "#STR#(#PC),$0C,($b==$24)".
B $DE93,$01 Terminator.
  $DE94,$10 #N$04: "#STR#(#PC),$0C,($b==$24)".
B $DEA4,$01 Terminator.
  $DEA5,$16 #N$05: "#STR#(#PC),$0C,($b==$24)".
B $DEBB,$01 Terminator.
  $DEBC,$1F #N$06: "#STR#(#PC),$0C,($b==$24)".
B $DEDB,$01 Terminator.
  $DEDC,$1F #N$07: "#STR#(#PC),$0C,($b==$24)".
B $DEFB,$01 Terminator.
  $DEFC,$01 #N$08: "#STR#(#PC),$0C,($b==$24)".
B $DEFD,$01 Terminator.
  $DEFE,$1B #N$09: "#STR#(#PC),$0C,($b==$24)".
B $DF19,$01 Terminator.
  $DF1A,$0E #N$0A: "#STR#(#PC),$0C,($b==$24)".
B $DF28,$01 Terminator.
  $DF29,$1F #N$0B: "#STR#(#PC),$0C,($b==$24)".
B $DF48,$01 Terminator.
  $DF49,$1E #N$0C: "#STR#(#PC),$0C,($b==$24)".
B $DF67,$01 Terminator.
  $DF68,$1B #N$0D: "#STR#(#PC),$0C,($b==$24)".
B $DF83,$01 Terminator.

t $DF84 Messaging: English
@ $DF84 label=Messaging_English
D $DF84 The English messages, which #R$DA88 finds by counting terminators.
B $DF84,$01 Terminator.
  $DF85,$1F #N$01: "#STR#(#PC),$0C,($b==$24)".
B $DFA4,$01 Terminator.
  $DFA5,$0F #N$02: "#STR#(#PC),$0C,($b==$24)".
B $DFB4,$01 Terminator.
  $DFB5,$01 #N$03: "#STR#(#PC),$0C,($b==$24)".
B $DFB6,$01 Terminator.
  $DFB7,$17 #N$04: "#STR#(#PC),$0C,($b==$24)".
B $DFCE,$01 Terminator.
  $DFCF,$1B #N$05: "#STR#(#PC),$0C,($b==$24)".
B $DFEA,$01 Terminator.
  $DFEB,$1D #N$06: "#STR#(#PC),$0C,($b==$24)".
B $E008,$01 Terminator.
  $E009,$1A #N$07: "#STR#(#PC),$0C,($b==$24)".
B $E023,$01 Terminator.
  $E024,$01 #N$08: "#STR#(#PC),$0C,($b==$24)".
B $E025,$01 Terminator.
  $E026,$17 #N$09: "#STR#(#PC),$0C,($b==$24)".
B $E03D,$01 Terminator.
  $E03E,$11 #N$0A: "#STR#(#PC),$0C,($b==$24)".
B $E04F,$01 Terminator.
  $E050,$1A #N$0B: "#STR#(#PC),$0C,($b==$24)".
B $E06A,$01 Terminator.
  $E06B,$15 #N$0C: "#STR#(#PC),$0C,($b==$24)".
B $E080,$01 Terminator.
  $E081,$1A #N$0D: "#STR#(#PC),$0C,($b==$24)".
B $E09B,$01 Terminator.

b $E09C Saved Entities
@ $E09C label=SavedEntities
D $E09C Copies of the state data for everything that can change, made by
. #R$88DA.
  $E09C,$04AA

w $E546 Table: Graphic Set Addresses
@ $E546 label=Table_GraphicSets
D $E546 Base address of each graphic set, indexed by the set number held in
. each display buffer cell (see #R$950C). A tile's bitmap is at the base
. address plus eight times the tile index. The sets overlap: a tile index
. past the end of one set's own block reads from the next set's block.
. #TABLE(default,centre,centre)
. { =h Set | =h Graphics }
. { #N$00 | None (only the attribute is drawn) }
. { #N$01 | ROM bytes from #N$02D6 }
. { #N$02 | #R$E662(#N$E65A) }
. { #N$03 | #R$E855 }
. { #N$04 | #R$EA9D }
. { #N$05 | #R$EE4D }
. { #N$06 | #R$F44D }
. { #N$07 | #R$F6F5 }
. { #N$08 | #R$FB4D }
. { #N$09 | #R$FD05 }
. { #N$0A | #R$FE8D }
. { #N$0B | The ROM character set (#N$3C00) }
. { #N$0C-#N$0D | Unused }
. TABLE#
E $E546 View the equivalent code in;
. #LIST
. { #TRAPDOOR$730B }
. LIST#
  $E546,$02 Set #N$00: none.
  $E548,$02 Set #N$01: ROM bytes.
  $E54A,$02 Set #N$02.
  $E54C,$02 Set #N$03.
  $E54E,$02 Set #N$04.
  $E550,$02 Set #N$05.
  $E552,$02 Set #N$06.
  $E554,$02 Set #N$07.
  $E556,$02 Set #N$08.
  $E558,$02 Set #N$09.
  $E55A,$02 Set #N$0A.
  $E55C,$02 Set #N$0B: the ROM character set.
  $E55E,$04,$02 Sets #N$0C and #N$0D: unused.

b $E562 Bitmap Mirror Image Lookup Table
@ $E562 label=BitmapMirrorLookup
D $E562 Entry n holds n with its eight bits in reverse order. #R$953E passes
. each of a tile's eight bitmap bytes through it when bit 7 of the cell's
. attribute is set, which draws the tile mirrored left to right, so one copy
. of the graphics serves both facing directions.
E $E562 View the equivalent code in;
. #LIST
. { #TRAPDOOR$7319 }
. LIST#
  $E562,$0100,b8

b $E662 Graphics: Set #N$02
@ $E662 label=Graphics_Set02
D $E662 Selected by graphic set index #N$02. Its base address is at #R$E54A.
. Tile #N$00 would overlap #R$E562, so the set's graphics start at tile
. #N$01.
  $E662,$08 #UDGTABLE(default,centre,centre)
. { #N((#PC-$E65A)/$08) | #UDG(#PC) }
. UDGTABLE#
L $E662,$08,$3E
  $E852,$03

b $E855 Graphics: Set #N$03
@ $E855 label=Graphics_Set03
D $E855 Selected by graphic set index #N$03. Its base address is at #R$E54C.
  $E855,$08 #UDGTABLE(default,centre,centre)
. { #N((#PC-$E855)/$08) | #UDG(#PC) }
. UDGTABLE#
L $E855,$08,$49

b $EA9D Graphics: Set #N$04
@ $EA9D label=Graphics_Set04
D $EA9D Selected by graphic set index #N$04. Its base address is at #R$E54E.
  $EA9D,$08 #UDGTABLE(default,centre,centre)
. { #N((#PC-$EA9D)/$08) | #UDG(#PC) }
. UDGTABLE#
L $EA9D,$08,$76

b $EE4D Graphics: Set #N$05
@ $EE4D label=Graphics_Set05
D $EE4D Selected by graphic set index #N$05. Its base address is at #R$E550.
  $EE4D,$08 #UDGTABLE(default,centre,centre)
. { #N((#PC-$EE4D)/$08) | #UDG(#PC) }
. UDGTABLE#
L $EE4D,$08,$C0

b $F44D Graphics: Set #N$06
@ $F44D label=Graphics_Set06
D $F44D Selected by graphic set index #N$06. Its base address is at #R$E552.
  $F44D,$08 #UDGTABLE(default,centre,centre)
. { #N((#PC-$F44D)/$08) | #UDG(#PC) }
. UDGTABLE#
L $F44D,$08,$55

b $F6F5 Graphics: Set #N$07
@ $F6F5 label=Graphics_Set07
D $F6F5 Selected by graphic set index #N$07. Its base address is at #R$E554.
  $F6F5,$08 #UDGTABLE(default,centre,centre)
. { #N((#PC-$F6F5)/$08) | #UDG(#PC) }
. UDGTABLE#
L $F6F5,$08,$8B

b $FB4D Graphics: Set #N$08
@ $FB4D label=Graphics_Set08
D $FB4D Selected by graphic set index #N$08. Its base address is at #R$E556.
  $FB4D,$08 #UDGTABLE(default,centre,centre)
. { #N((#PC-$FB4D)/$08) | #UDG(#PC) }
. UDGTABLE#
L $FB4D,$08,$37

b $FD05 Graphics: Set #N$09
@ $FD05 label=Graphics_Set09
D $FD05 Selected by graphic set index #N$09. Its base address is at #R$E558.
  $FD05,$08 #UDGTABLE(default,centre,centre)
. { #N((#PC-$FD05)/$08) | #UDG(#PC) }
. UDGTABLE#
L $FD05,$08,$31

b $FE8D Graphics: Set #N$0A
@ $FE8D label=Graphics_Set10
D $FE8D Selected by graphic set index #N$0A. Its base address is at #R$E55A.
  $FE8D,$08 #UDGTABLE(default,centre,centre)
. { #N((#PC-$FE8D)/$08) | #UDG(#PC) }
. UDGTABLE#
L $FE8D,$08,$2E
  $FFFD,$03
