;Update VRAM tiles in yoshis house credits cutscene (UVR, Credits: Mister Man)
.org 0x800076E
	bne DownVRAMUpdate

.org 0x8000780
	bhi 80007BCh
	
.org 0x8000794
DownVRAMUpdate:
	ldr r0,=3002340h
	ldr r1,=0CE8h
	add r0,r0,r1
	ldrb r0,[r0]
	lsl r0,r0,18h
	asr r0,r0,18h
	cmp r0,10h
	bne 80007BCh
	bl FreeSpaceUVR
	bl 80021C4h
	b 80007C4h
	.pool
	.word 0x00000000

;Makes Mario/Luigi use palette 9 instead of 0 when on the Overworld
;to fix a graphical issue with yellow yoshi (MPM);;;;;;;;;;;;;;;;;;
.org 0x80021F8
	ldrb r6,[r0]
	cmp r6,0h

.org 0x8002202
	ldr r5,=500020Ch
	bl FreeSpaceMPM1

.org 0x80022A4
	.pool
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;Puts the trigger of the found all Yoshi Coins Cutscene on a better place and prevent it
;from overwritting the castle cutscene trigger; Also adds some sanity checks for the;;;;
;Yoshi Coins Counter and the Exit Counter (YCC);;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
.org 0x80038BE
	b DownSkipStateChange

.org 0x8003A8C
	ldr r0,=3002340h
	
.org 0x8003A98
	ldr r3,=842h

.org 0x8003A9E
	ldr r4,=3002340h
	ldr r1,=886h
	add r5,r4,r1
	bl CheckTriggerCutscene
DownSkipStateChange:
	pop r4-r7
	pop r0
	bx r0
	.pool
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;Update the Framecounter during the "Welcome to dinosaurland" and yoshis house credit cutscene to animate the berries (UFC, Credits: Mister Man)
.org 0x80044A6	;Welcome to dinosaurland cutscene
	bl FreeSpaceUFC
	
.org 0x8004F3A	;Yoshis house credits cutscene
	bl FreeSpaceUFC
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;Prevents extra lifes from beeing omited when exiting the level not at a goal (ELO)
.org 0x8004704
	bl FreeSpaceELO1
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;Makes auto save prompt only appear, when beating a castle, a switch palace or bowser for the
;first time or after seeing the 96 exits cutscene or the found all Yoshi Coins cutscene and;;
;sets both the main entrance and the side entrance to beaten if bowser was beaten (SPR);;;;;;
.org 0x80054BE
	b 8005524h
	.word 0x00000000
	.word 0x00000000
	
.org 0x80054E8
	.word 0x00000000
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;Resets Checkpointflags when reloading the savefile or getting a game over (RCS)
;Also contains a expansion of the level default value table to make it possible;
;to save+back from yoshis house and top secret area (LDT);;;;;;;;;;;;;;;;;;;;;;;
.org 0x8007F36
	bl FreeSpaceRCS1	;800555Ch Orig.

.org 0x8008014
	bl FreeSpaceRCS1	;800555Ch Orig.

.org 0x800804A
	bl FreeSpaceRCS1	;800555Ch Orig.
	
.org 0x8008210	;(LDT)
	mov r3,14h

.org 0x8008214
	ldr r4,=FreeSpaceLDT

.org 0x80082F8
	.pool
	
.org 0x80082AE
	bl FreeSpaceRCS1	;800555Ch Orig.
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;Change Yoshi Coins in intro level in Peach Coins when they are unlocked (CYC)
.org 0x8008312
	ldr r4,=3002340h
	ldr r2,=88Fh
	add r0,r4,r2
	sub r2,4h

.org 0x8008336
	ldr r6,=3002340h
	ldr r1,=888h
	add r4,r6,r1
	mov r2,0h
	strb r2,[r4]
	add r1,18h	;r1=8A0h
	add r7,r6,r1
	strb r2,[r7]
	sub r1,1h	;r1=89Fh
	add r0,r6,r1
	strb r2,[r0]
	add r1,8h	;r1=8A7h
	add r0,r6,r1
	strb r2,[r0]
	sub r1,18h	;r1=88Fh
	add r5,r6,r1
CYCLoopStart:
	mov r0,0h
	strb r0,[r5]
	bl 8007DA0h
	mov r0,0h
	ldsb r0,[r4,r0]
	add r0,r6,r0
	ldr r1,=88Ch
	add r0,r0,r1
	ldrb r1,[r5]
	strb r1,[r0]
	bl 8008058h
	mov r0,0h
	ldsb r0,[r4,r0]
	ldrb r1,[r6,16h]
	cmp r0,r1
	bne CYCLoopIncrement
	ldr r0,[r6,20h]
	add r0,0D5h
	ldrb r0,[r0]
	cmp r0,60h
	bne CYCDown1
	mov r0,1h
	strb r0,[r7]
CYCDown1:
	ldr r0,[r6,20h]
	add r0,37h
	ldrb r0,[r0]
	mov r1,80h
	and r0,r1
	cmp r0,0h
	beq CYCDown2
	ldr r3,=89Fh
	add r1,r6,r3
	mov r0,1h
	strb r0,[r1]
CYCDown2:
	bl FreeSpaceCYC1
CYCLoopIncrement:
	ldrb r0,[r4]
	add r0,1h
	strb r0,[r4]
	mov r0,0h
	ldsb r0,[r4,r0]
	cmp r0,3h
	bne CYCLoopStart
	ldr r1,=888h
	add r0,r6,r1
	mov r5,0h
	strb r5,[r0]
	ldr r2,=88Fh
	add r0,r6,r2
	strb r5,[r0]
	ldr r1,[r6,20h]
	cmp r1,0h
	beq CYCDown3
	mov r3,0EDh
	lsl r3,r3,5h
	add r0,r6,r3
	bl 8007174h
CYCDown3:
	str r5,[r6,20h]
	ldr r2,=889h
	add r1,r6,r2
	ldrb r0,[r6,15h]
	strb r0,[r1]
	pop r4-r7
	pop r0
	bx r0
	.pool
	.word 0x00000000
	.word 0x00000000
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;Part 2 of Mario Palette Move (MPM)
.org 0x80092FE
	bl FreeSpaceMPM2

.org 0x80094C6
	bl FreeSpaceMPM3
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;Prevent peach coin graphics from getting loaded when entering the overworld,
;starting the credits and after the 96 exit cutscene (FCR);;;;;;;;;;;;;;;;;;;
.org 0x8009110
	bl FreeSpaceFCR
	cmp r0,0FFh
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;Part 3 of Mario Palette Move (MPM)
.org 0x800BBDE	;Fix potential endless loop
	b 800BBCAh

.org 0x800BC12
	add r3,1h
	add r1,r1,r3
	ldrb r0,[r0]
	strb r0,[r1]
	ldr r0,[r4,20h]
	add r0,0E0h
	mov r5,1h
	strb r5,[r0]
	ldr r0,[r4,20h]
	add r0,0DCh
	mov r3,r9
	strb r3,[r0]
	ldr r0,[r4,20h]
	mov r1,r0
	add r1,0DEh
	ldrb r1,[r1]
	str r1,[sp,4h]
	mov r1,r0
	add r1,0E9h
	ldrb r1,[r1]
	str r1,[sp,8h]
	mov r1,r0
	add r1,0A0h
	mov r0,4Dh
	strh r0,[r1]
	ldr r0,[r4,20h]
	add r0,0E9h
	mov r1,36h
	strb r1,[r0]
	ldr r0,[r4,20h]
	add r0,0DEh
	strb r5,[r0]
	bl 8004080h
	ldr r3,=1C58h
	add r2,r4,r3
	mov r8,r2
	ldr r0,[r2]
	ldr r1,=115Eh
	add r0,r0,r1
	mov r1,5h
	strb r1,[r0]
	ldr r0,[r2]
	ldr r1,=11B3h
	add r0,r0,r1
	mov r1,r9
	strb r1,[r0]
	add r3,0C0h
	add r0,r4,r3
	mov r1,0Ah
	strb r1,[r0]
	bl 80043CCh
	ldr r2,=838h
	add r0,r4,r2
	ldr r1,=3C44h
	strh r1,[r0]
	ldr r3,=83Ah
	add r0,r4,r3
	strh r1,[r0]
	ldr r1,=400000Ah
	ldr r0,=0D442h
	strh r0,[r1]
	add r1,2h
	ldr r0,=0D843h

.org 0x800BE58
	.pool
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;Part 2 of Save Prompt (SPR)
.org 0x800CDAC
	bne NotFirstTime
	bl 800CC64h
	bl FreeSpaceSPR
NotFirstTime:
	ldr r0,[r5,20h]
	add r0,37h
	ldrb r1,[r0]
	orr r1,r4
	mov r2,0BFh
	and r1,r2
	strb r1,[r0]
	add r0,1h
	ldrb r1,[r0]
	orr r1,r4
	and r1,r2
	strb r1,[r0]
;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;Part 2 of ChangeYoshiCoins (CYC)
.org 0x800CF50
	add r2,r4,r1
	ldrb r0,[r2]

.org 0x800CF60
	mov r5,80h
	lsl r5,r5,3h
	mov r2,r5

.org 0x800CF6E
	mov r2,r5

.org 0x800CF78
	bl FreeSpaceCYC2
	ldr r2,=899h
	add r0,r4,r2
	mov r5,0h
	strb r5,[r0]
	sub r2,1h
	add r0,r4,r2
	strb r5,[r0]
	bl 8009438h
	bl 8005694h
	mov r0,83h
	lsl r0,r0,4h
	add r2,r4,r0
	ldrh r0,[r2]
	mov r1,80h
	lsl r1,r1,1h
	
.org 0x800D004
	.pool
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;Fix the graphic of the checkpoint after taking it (CPG)
.org 0x800E872
	ldrh r3,[r0,2Ch]
	mov r0,0F8h
	lsl r0,r0,1h
	and r3,r0
	
.org 0x800E87E
	strh r3,[r0]
	ldr r1,[r6]
	ldrh r4,[r1,30h]
	lsr r4,r4,4h
	mov r0,0Fh
	and r4,r0

.org 0x800E890
	orr r4,r3

.org 0x800E898
	add r1,r1,r4

.org 0x800E8AA
	add r1,r1,r4

.org 0x800E8AE
	add r2,r5,r0
	ldrb r0,[r2]
	ldrb r5,[r1]
	strb r0,[r1]
	bl FreeSpaceCPG
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;Fix the draw priority of several sprites in the enemy roll credits (CEO)
.org 0x80150A6
	bne DownEnemyRollCredits2
	
.org 0x80150B0
	bne DownEnemyRollCredits2
	
.org 0x80150BA
	b DownEnemyRollCredits1
	
.org 0x80150C8
	cmp r0,0h
	bne DownEnemyRollCredits2
	ldr r0,[r1,20h]
	add r0,0D5h
	ldrb r0,[r0]
	cmp r0,60h
	bne DownEnemyRollCredits2
	ldrb r0,[r5,2h]
	cmp r0,0D8h
	bne DownEnemyRollCredits2
	ldrb r0,[r3,5h]
	mov r1,0Fh
	and r0,r1
	mov r1,20h
DownEnemyRollCredits1:
	orr r0,r1
	strb r0,[r3,5h]
DownEnemyRollCredits2:
	bl FreeSpaceCEO
	cmp r0,0h
	bne DownEnemyRollCredits3
	ldrb r1,[r3,5h]
	mov r0,0F3h
	and r1,r0
	mov r0,8h
	orr r1,r0
	strb r1,[r3,5h]
DownEnemyRollCredits3:
	ldrb r1,[r5,3h]
	mov r0,10h
	and r1,r0
	lsl r1,r1,18h
	lsr r1,r1,1Ch
	lsl r1,r1,6h
	ldrb r0,[r3,3h]
	mov r2,3Fh
	and r0,r2
	orr r0,r1
	strb r0,[r3,3h]
	sub r3,8h
	add r5,4h
	b 8014F70h
	.word 0x00000000
	.word 0x00000000
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;Make star road level show up on the level list after beeing unlocked like other levels (SRL)
.org 0x801EB7C
	ldr r1,=20144E4h

.org 0x801EB88
	ldr r0,=20144E4h
	
.org 0x801EB8E
	ldr r3,=2003000h

.org 0x801EB94
	ldr r4,=3002340h

.org 0x801EB9C
	ldr r5,=80FDBEAh
	add r1,r1,r5

.org 0x801EBA8
	ldr r1,=1C5Ch
	add r0,r4,r1
	ldr r0,[r0]
	ldrb r3,[r0,1Fh]
	bl FreeSpaceSRL
	cmp r2,0h
	beq ContinueLevelChecks
	orr r0,r1
	strb r0,[r2]
	b EndOfLevelChecks
	.pool
ContinueLevelChecks:
	cmp r3,5Bh
	beq SetLevelBowserStar5
	cmp r3,3Fh
	bne CheckDonutSecret2
SetLevelBowserStar5:
	ldr r2,[r4,20h]
	add r2,36h
	ldrb r0,[r2]
	ldrb r1,[r5,3h]
	orr r0,r1
	strb r0,[r2]
	ldr r2,[r4,20h]
	add r2,37h
	ldrb r0,[r2]
	ldrb r1,[r5,2h]
	orr r0,r1
	strb r0,[r2]
	ldr r2,[r4,20h]
	add r2,60h
	ldrb r0,[r2]
	ldrb r1,[r5,3h]
	orr r0,r1
	strb r0,[r2]
	b EndOfLevelChecks
CheckDonutSecret2:
	cmp r3,14h
	bne CheckChocoSecret
	ldr r2,[r4,20h]
	ldrb r0,[r2,0Bh]
	ldrb r1,[r5,1h]
	orr r0,r1
	strb r0,[r2,0Bh]
	b EndOfLevelChecks
CheckChocoSecret:
	cmp r3,4Fh
	bne EndOfLevelChecks
	ldr r2,[r4,20h]
	add r2,20h
	ldrb r0,[r2]
	ldrb r1,[r5,2h]
	orr r0,r1
	strb r0,[r2]
EndOfLevelChecks:
	pop r4-r6
	pop r0
	bx r0
	.word 0x00000000
	.word 0x00000000
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;Part 3 of Save Prompt (SPR);;;;;;;;;;;;;;;;;;;;;;
;Also contains a fix for an oversight that causes the SNES symbol in the special world to not appear after beating the special world without reloading the overworld map
;Also contains parts of Yoshi Coins Cutscene (YCC)
.org 0x801EC38	;(SPR)
	ldr r6,=3002340h
	ldr r0,=1C5Ch
	add r5,r6,r0
	ldr r7,=3002BC7h
SPRFct1:
	ldr r0,[r6,20h]
	mov r3,85h
	lsl r3,r3,1h
	add r1,r0,r3
	ldr r0,=80FE25Ch
	add r0,r2,r0
	ldrh r1,[r1]
	ldrb r0,[r0]
	cmp r1,r0
	bne SPRFct3
	ldr r0,[r5]
	add r0,2Bh
	mov r4,0h
	ldsb r0,[r0,r4]
	cmp r0,0h
	ble SPRFct3
SPRFct2:
	ldr r0,[r6,20h]
	add r3,7h
	add r1,r0,r3
	mov r0,2h
	strb r0,[r1]
	b SPRFct4
	.pool
SPRFct3:
	sub r2,1h
	cmp r2,0h
	bge SPRFct1
	ldr r1,[r6,20h]
	add r1,0EBh
	ldrb r0,[r1]
	cmp r0,1h
	bne SPRFct5
	ldr r0,[r5]
	add r0,2Bh
	ldrb r0,[r0]
	cmp r0,0E0h
	bne SPRFct2
	ldr r2,=89Ah
	add r4,r6,r2
	ldrb r0,[r4]
	sub r0,1h
	strb r0,[r4]
	mov r0,0h
	ldsb r0,[r4,r0]
	cmp r0,0h
	bge SPRFct6
	ldr r0,[r6,20h]
	add r3,7h
	add r0,r0,r3
	mov r1,2h
	strb r1,[r0]
	bl 801E97Ch
	mov r0,2h
	strb r0,[r4]
	mov r0,6h
	strb r0,[r7]
SPRFct4:
	ldr r1,[r6,20h]
	add r1,0EBh
	ldrb r0,[r1]
	cmp r0,1h
	bne SPRFCt5
	mov r0,2h
	strb r0,[r1]
SPRFct5:
	ldr r2,[r6,20h]
	ldr r0,[r5]
	add r0,2Ch
	ldrb r1,[r0]
	lsl r0,r1,1h
	add r2,8Ch
	add r0,r2,r0
	mov r3,0h
	ldsh r0,[r0,r3]
	add r1,2h
	lsl r1,r1,1h
	add r2,r2,r1
	mov r3,0h
	ldsh r1,[r2,r3]
	asr r0,r0,4h
	asr r1,r1,4h
	bl 801E654h
	lsl r0,r0,10h
	asr r0,r0,10h
	ldr r1,[r6,20h]
	ldr r2,=2002800h
	add r0,r0,r2
	ldrb r0,[r0]
	mov r3,85h
	lsl r3,r3,1h
	add r1,r1,r3
	strh r0,[r1]
	ldrb r0,[r7]
	add r0,1h
	strb r0,[r7]
	ldr r1,[r6,20h]
	mov r2,r1
	add r2,0EAh
	ldrb r0,[r2]
	cmp r0,0h
	bne SPRFct6
	add r1,0D5h
	ldrb r0,[r1]
	cmp r0,60h
	bne SPRFct6
	mov r0,1h
	strb r0,[r2]
SPRFct6:
	pop r4-r7
	pop r0
	bx r0
	.pool
	
.org 0x80231EA	;Fixed an oversight that causes the SNES symbol on the special world map to not appear after completing the world without reloading the overworld map
	ldr r0,=3002340h
	ldr r1,=1C58h

.org 0x80231F2
	ldr r1,=8102784h

.org 0x8023202
	ldr r7,=115Eh

.org 0x8023216
	ldr r0,=2006000h

.org 0x8023220
	ldr r4,=80F94F0h
	ldr r3,=80F9B10h
	mov r2,0h
	ldr r6,=1FFh
	ldr r5,=3003F98h

.org 0x802324A
	ldr r0,=2002800h
	ldr r1,=8101F84h

.org 0x8023256
	ldr r2,=3002340h
	ldr r0,[r2,20h]
	add r0,4Fh
	ldrb r0,[r0]
	mov r1,80h
	and r0,r1
	cmp r0,0h
	bne DrawSNESSymbol
	ldr r0,[r2,20h]
	add r0,0A0h
	ldrh r0,[r0]
	cmp r0,49h
	bne NoSNESSymbol
	ldr r1,=1C5Ch
	add r0,r2,r1
	ldr r0,[r0]
	add r0,2Bh
	mov r2,0h
	ldsb r0,[r0,r2]
	cmp r0,0h
	ble NoSNESSymbol
DrawSNESSymbol:
	ldr r1,=2002DA2h
	bl FreeSpaceSWS
NoSNESSymbol:
	bl 802316Ch
	pop r4-r7
	pop r0
	bx r0
	.pool

.org 0x8023904	;(SPR)
	push r4,r5,r14
	ldr r0,=3002340h
	ldr r1,=1C5Ch
	add r0,r0,r1
	ldr r1,[r0]
	add r0,r1,0
	add r0,2Bh
	ldrb r0,[r0]
	lsl r0,r0,18h
	asr r0,r0,18h
	cmp r0,2h
	bne DownSPR1
	ldrb r0,[r1,1Fh]
	add r0,1h
	strb r0,[r1,1Fh]
DownSPR1:
	ldr r2,=3002340h
	ldr r1,=1C5Ch
	add r0,r2,r1
	ldr r1,[r0]
	ldrb r0,[r1,1Eh]
	cmp r0,0h
	beq DownSPR3
	ldrb r0,[r1,1Fh]
	cmp r0,0FFh
	beq DownSPR3
	ldr r2,[r2,20h]
	lsr r0,r0,3h
	add r2,0B2h
	add r2,r2,r0
	ldr r3,=8101AE8h
	ldrb r1,[r1,1Fh]
	mov r0,7h
	and r1,r0
	add r1,r1,r3
	ldrb r0,[r2]
	ldrb r1,[r1]
	and r0,r1
	cmp r0,0h
	beq DownSPR3
	ldr r3,=3002340h
	ldr r0,[r3,20h]
	add r0,0EBh
	ldrb r0,[r0]
	cmp r0,1h
	beq DownSPR2
	ldr r0,=3002340h
	ldr r1,=887h
	add r2,r0,r1
	mov r1,7h
	strb r1,[r2]
	ldr r2,=1C5Ch
	add r0,r0,r2
	ldr r0,[r0]
	add r0,2Bh
	mov r1,80h
	strb r1,[r0]
	b DownSPR5
DownSPR2:
	ldr r0,=887h
	add r1,r3,r0
	ldrb r0,[r1]
	add r0,1h
	strb r0,[r1]
	ldr r1,=1C5Ch
	add r0,r3,r1
	ldr r0,[r0]
	add r0,2Bh
	mov r1,0E0h
	strb r1,[r0]
	ldr r2,=89Ah
	add r1,r3,r2
	mov r0,0Fh
	strb r0,[r1]
	b DownSPR5
DownSPR3:
	ldr r4,=3002340h
	ldr r0,=1C5Ch
	add r5,r4,r0
	ldr r1,[r5]
	add r1,4Eh
	ldrb r0,[r1]
	add r0,1h
	strb r0,[r1]
	ldr r0,[r5]
	ldrb r0,[r0,1Fh]
	bl 8022F94h
	ldr r1,[r5]
	lsl r2,r0,4h
	add r1,4Ch
	strb r2,[r1]
	ldr r1,[r5]
	mov r2,0Fh
	bic r0,r2
	add r1,4Dh
	strb r0,[r1]
	ldr r0,[r5]
	add r0,4Ah
	mov r1,28h
	strh r1,[r0]
	ldr r0,[r4,20h]
	add r0,0A0h
	ldrh r0,[r0]
	cmp r0,18h
	bne DownSPR4
	ldr r0,[r5]
	add r0,59h
	mov r1,0FFh
	strb r1,[r0]
DownSPR4:
	ldr r1,=3002340h
	ldr r2,=1C5Ch
	add r0,r1,r2
	ldr r0,[r0]
	add r0,4Eh
	ldrb r0,[r0]
	cmp r0,2h
	beq DownSPR5
	ldr r0,=828h
	add r1,r1,r0
	mov r0,2Dh
	bl 809C1C4h
DownSPR5:
	pop r4,r5
	pop r0
	bx r0
	.pool

CheckTriggerCutscene:	;(YCC)
	ldrb r0,[r5]
	add r1,r0,1h
	strb r1,[r5]
	cmp r0,1Ch
	bne ReturnYCC
	ldr r2,[r4,20h]
	add r2,0EBh
	ldrb r0,[r2]
	cmp r0,0h
	bne ReturnYCC
	ldr r1,[r4,20h]
	add r1,0D6h
	ldrb r0,[r1]
	cmp r0,44h
	bne ReturnYCC
	mov r1,1h
	strb r1,[r2]
	mov r0,45h
	strb r0,[r5]
ReturnYCC:
	bx r14
	.word 0x00000000
	.word 0x00000000
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;Fix Layer 2 autoscroll wall triggers earthquake every frame when touching the ground (FLE)
.org 0x8026BBC
	ldr r2,=3002340h
	ldr r1,=1C58h
	add r4,r2,r1
	ldr r0,[r4]

.org 0x8026BCA
	ldr r1,[r4]
	add r1,0D6h
	ldr r2,=8103B16h

.org 0x8026BDE
	bne DeactivateOnOffSwitch
	ldr r1,[r4]
	add r1,0BAh
	ldrh r0,[r1]
	cmp r0,0h
	beq 8026C40h
	mov r0,0h
	strh r0,[r1]
	bl FreeSpaceFLE
DeactivateOnOffSwitch:
	ldr r0,=3002340h
	ldr r1,=1D05h
	add r0,r0,r1
	mov r1,0h
	strb r1,[r0]
	b 8026C40h
	.pool
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;Part 2 of ResetCheckpoints (RCP)
.org 0x802834A	;Game Over
	add r0,0DDh
	strb r3,[r0]
	add r0,2h
	strb r3,[r0]
	add r0,1h
	strb r3,[r0]
	add r0,1h
	strb r3,[r0]
	add r0,1h
	strb r3,[r0]
	ldr r0,[r2,20h]
	str r4,[r0,68h]
	bl FreeSpaceRCS2
	bl 800E0B4h
	b 802841Ch
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;Fix out of bounds access of sprite status value (SOB) and despawn sprite that is in limbo when yoshis mouth is empty (DSL)
;Also contains code to prevent the p-balloon timer from decrementing when the game is frozen;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;Also contains code to fix the Bravo Mario/Luigi message (FBM) when stunning a thrown sprite with the cape;;;;;;;;;;;;;;;;;
.org 0x802B1EC	;Prevent throw block from flashing when the game is frozen (1)
	.halfword 0x0894

.org 0x802B95A	;Fix Bravo Mario/Luigi message
	mov r2,0h
	mov r1,r5
	add r1,5Eh
	ldrh r0,[r1]
	cmp r0,7h
	bls DownCheckMessage1
	sub r2,r0,7h
DownCheckMessage1:
	sub r1,2h
	ldrh r0,[r1]
	add r2,r2,r0
	lsl r0,r2,10h
	lsr r0,r0,10h
	mov r1,r5
	bl FreeSpaceFBM

.org 0x802BB02
	mov r2,0h
	mov r1,r6
	add r1,5Eh
	ldrh r0,[r1]
	cmp r0,7h
	bls DownCheckMessage2
	sub r2,r0,7h
DownCheckMessage2:
	sub r1,2h
	ldrh r0,[r1]
	add r2,r2,r0
	lsl r0,r2,10h
	lsr r0,r0,10h
	mov r1,r6
	bl FreeSpaceFBM

.org 0x802BFD0	;Prevent p-balloon timer from decrementing when the game is frozen
	push r4-r6,r14
	mov r5,r0
	ldr r3,=3002340h
	ldr r1,=1C58h
	add r0,r3,r1
	ldr r0,[r0]
	ldr r2,=1190h
	add r0,r0,r2
	ldrb r0,[r0]
	cmp r0,0h
	bne PBalloonTimerNotUpdatedOrTooHigh
	ldr r1,=894h
	add r0,r3,r1
	ldrb r0,[r0]
	mov r6,3h
	and r0,r6
	cmp r0,0h
	bne PBalloonTimerNotUpdatedOrTooHigh
	mov r4,1h
	ldr r2,=3007A48h
	ldr r1,[r2]
	ldr r0,=672h
	add r1,r1,r0
	ldrb r0,[r1]
	cmp r0,0h
	beq PBalloonExpires
	ldrb r0,[r1]
	sub r0,1h
	strb r0,[r1]
	ldrb r1,[r1]
	cmp r1,0h
	beq PBalloonExpires
	cmp r1,2Fh
	bhi PBalloonTimerNotUpdatedOrTooHigh
	mov r0,4h
	and r0,r1
	cmp r0,0h
	beq BPalloonSetTimer
	mov r4,9h
	mov r0,r1
	and r0,r6
	cmp r0,0h
	bne BPalloonSetTimer
	ldr r2,=8C4h
	add r1,r3,r2
	ldrh r0,[r5,10h]
	ldrh r1,[r1]
	sub r0,r0,r1
	sub r2,9Ch
	add r1,r3,r2
	strh r0,[r1]
	mov r0,5Fh
	bl 809C1C4h
BPalloonSetTimer:
	ldr r0,=3002340h
	ldr r1,=1CBAh
	add r0,r0,r1
	strb r4,[r0]
PBalloonTimerNotUpdatedOrTooHigh:
	mov r4,0h
PBalloonExpires:
	mov r0,r4
	bl FreeSpacePBF
	pop r4-r6
	pop r0
	bx r0
	.pool
	
CheckFreezeFlagController:
	push r14
	mov r2,r0
	ldr r3,=3002340h
	ldr r1,=1C58h
	add r0,r3,r1
	ldr r0,[r0]
	ldr r1,=1190h
	add r0,r0,r1
	ldrb r0,[r0]
	cmp r0,0h
	bne GameFrozenNoInputCheck
	mov r0,r2
	bl 804FA34h
GameFrozenNoInputCheck:
	pop r0
	bx r0
	.pool
	
FreeSpaceSOB:
	ldrb r0,[r4,1Ch]
	cmp r0,0Ch
	bls NotOutOfBounds
	mov r0,0h
	strb r0,[r4,1Ch]
NotOutOfBounds:
	bx r14
	
.org 0x802C4A0	;Fix out of bounds access of sprite status value (SOB)
	bl FreeSpaceSOB
	ldrb r5,[r4,1Ch]
	cmp r5,0h
	beq 802C51Ch
	ldr r0,=3007A48h
	ldr r0,[r0]
	ldr r1,=0F33h
	add r0,r0,r1
	mov r1,0FFh
	strb r1,[r0]
	ldr r1,=8108D60h
	lsl r0,r5,2h
	add r0,r0,r1
	ldr r1,[r0]
	add r0,r4,0h
	bl 809F038h
	cmp r5,8h
	bne 802C4DCh
	add r0,r4,0h
	bl 802B2F0h
	b 802C4EAh
	.pool
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;; 

;Fix skull bug (FSB);;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;Also contains code to update yoshi sprite slot earlier to prevent bugs from occuring (UYE)
.org 0x802C52E	;Fix skulll bug (FSB)
	ldr r2,=3007A48h
	ldr r0,=300302Ch
	str r0,[r2]
	ldr r0,[r2]
	ldr r1,=683h
	add r0,r0,r1
	mov r3,0h
	strb r3,[r0]
	ldr r0,[r2]
	mov r1,0EEh
	lsl r1,r1,4h
	add r0,r0,r1
	strb r3,[r0]
	ldr r0,[r2]
	ldr r4,=0EDBh
	add r1,r0,r4
	sub r4,1h
	add r0,r0,r4
	ldrb r1,[r1]
	strb r1,[r0]
	ldr r0,[r2]
	add r4,1h
	add r0,r0,r4
	strb r3,[r0]
	ldr r0,[r2]
	add r4,1h
	add r1,r0,r4
	add r4,1h
	add r0,r0,r4
	ldrb r1,[r1]
	strb r1,[r0]
	ldr r0,[r2]
	sub r4,1h
	add r0,r0,r4
	strb r3,[r0]
	ldr r0,[r2]
	ldr r4,=697h
	add r0,r0,r4
	strb r3,[r0]
	ldr r0,[r2]
	ldr r1,=686h
	add r0,r0,r1
	strb r3,[r0]
	ldr r0,[r2]
	ldr r3,=0F61h
	add r0,r0,r3
	mov r1,47h
	strb r1,[r0]
	ldr r1,[r2]
	ldr r4,=0EDAh
	add r0,r1,r4
	ldrb r0,[r0]
	cmp r0,0h
	beq 802C5CCh
	ldr r0,=0F62h
	add r1,r1,r0
	mov r0,5h
	strb r0,[r1]
	b 802C5D8h
	.pool
	
.org 0x802C5CC	;Update yoshi sprite slot earlier (UYE)
	ldr r0,=3007A48h
	ldr r0,[r0]
	ldr r1,=0F62h

.org 0x802C5D8
	ldr r3,=3007A48h
	ldr r1,[r3]
	ldr r4,=0F61h

.org 0x802C5F4
	ldr r0,=3002340h

.org 0x802C60A
	ldr r3,=0F62h

.org 0x802C614
	ldr r0,=3007A48h
	ldr r0,[r0]
	ldr r4,=0EDEh
	
.org 0x802C622
	ldr r0,=3002340h
	ldr r1,=1C58h

.org 0x802C62A
	ldr r2,=8EEh

.org 0x802C634
	ldr r0,=3007A48h

.org 0x802C646
	ldr r6,=3007A48h
	ldr r0,[r6]
	ldr r4,=0ED5h
	
.org 0x802C656
	ldr r0,=06CCh

.org 0x802C670
	ldr r0,=3007A48h
	ldr r0,[r0]
	ldr r4,=68Fh
	add r0,r0,r4
	ldrb r0,[r0]
	cmp r0,0h
	beq DownUYE1
	bl 8032000h
DownUYE1:
	ldr r2,=3007A48h
	ldr r0,[r2]
	sub r4,9h
	add r0,r0,r4
	bl FreeSpaceUYE
	ldrb r1,[r0]
	cmp r1,0h
	bne DownUYE2
	ldr r0,=3002340h
	ldr r4,=1C58h
	add r0,r0,r4
	ldr r0,[r0]
	ldr r3,=10FAh
	add r0,r0,r3
	strb r1,[r0]
	ldr r0,[r2]
	ldr r4,=66Ch
	add r0,r0,r4
	strb r1,[r0]
DownUYE2:
	pop r4-r6
	pop r0
	bx r0
	.pool
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;Prevent the Player carrying an item while gliding, climbing, riding a yoshi or sliding (FIC)
.org 0x802C6FC
	push r4-r6,r14

.org 0x802C750
	ldr r3,=3002340h
	ldr r5,=854h
	
.org 0x802C760
	ldr r2,=3007A48h
	ldr r2,[r2]
	ldr r0,=0EDAh
	add r1,r2,r0
	ldr r5,=1C58h
	add r0,r3,r5
	ldr r0,[r0]
	ldr r5,=10FAh
	add r0,r0,r5
	ldrb r1,[r1]
	ldrb r0,[r0]
	orr r1,r0
	bl FreeSpaceFIC1
	orr r1,r0
	cmp r1,0h
	bne 802C7BCh
	ldr r5,=0EDAh
	add r0,r2,r5
	mov r1,1h
	strb r1,[r0]
	add r5,1h
	add r0,r2,r5
	strb r1,[r0]
	ldr r5,=1CEEh
	add r1,r3,r5
	mov r0,8h
	strb r0,[r1]
	mov r0,0Bh
	bl SetSpriteStatusAndCheckMessageR4
	b 802CA14h
	.pool
	
.org 0x802CA14
	pop r4-r6
	
.org 0x802CD2E	;Prevent throw block from flashing when the game is frozen (2)
	bne DownThrowBlock3
	bl FreeSpaceTBF
	cmp r0,0h
	bne DownThrowBlock2
	mov r3,r2
	add r3,22h
	ldrb r0,[r3]
	cmp r0,3Fh
	bhi DownThrowBlock1
	mov r1,1h
	and r0,r1
	cmp r0,0h
	bne DownThrowBlock2
DownThrowBlock1:
	add r3,13h
	ldrb r0,[r3]
	add r0,2h
	mov r1,0Fh
	and r0,r1
	strb r0,[r3]
DownThrowBlock2:
	mov r0,r2
	bl 802D4A4h
	b DownThrowBlock4
DownThrowBlock3:
	mov r0,r2
	bl 805FFF0h
DownThrowBlock4:
	pop r0
	bx r0
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;Adjusts the spawn height of several sprites (1)
.org 0x802F4B8
	bl FreeSpaceASH
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;Prevents loosing yoshi when touching a ghost while beeing invincible, fix some inconsitencies and update sprite slot in yoshis mouth (FGS)
.org 0x8030A00	;update sprite slot in yoshis mouth and fix some inconsitencies
	push r4-r7,r14
	ldr r6,=3007A48h
	ldr r2,[r6]
	ldr r1,=689h

.org 0x8030A16
	add r5,r0,r2
	mov r1,r5
	add r1,28h
	mov r7,0h
	mov r0,10h
	strb r0,[r1]
	mov r0,2h
	strb r0,[r5,1Bh]
	mov r1,10h
	ldsh r0,[r5,r1]
	lsl r0,r0,10h
	str r0,[r5]
	mov r1,12h
	ldsh r0,[r5,r1]
	lsl r0,r0,10h
	str r0,[r5,4h]
	ldr r2,=8110068h
	ldr r4,=3002340h
	bl FreeSpaceFGS1
	ldr r1,=8C4h
	add r0,r4,r1
	ldrh r2,[r5,10h]
	ldrh r0,[r0]
	sub r2,r2,r0
	ldr r0,=828h
	add r1,r4,r0
	strh r2,[r1]
	mov r0,39h
	bl 809C1C4h
	mov r0,0h
	bl 809BFC4h
	ldr r1,=1C58h
	add r0,r4,r1
	ldr r0,[r0]
	ldr r1,=10FAh
	add r0,r0,r1
	strb r7,[r0]
	ldr r0,[r4,20h]
	add r0,0E2h
	strh r7,[r0]
	ldr r1,=811006Ch
	ldr r0,[r4,20h]
	add r0,0DCh
	ldrb r0,[r0]
	add r0,r0,r1
	ldr r2,=1C6Dh
	add r1,r4,r2
	ldrb r0,[r0]
	strb r0,[r1]
	ldr r1,=1C69h
	add r0,r4,r1
	strb r7,[r0]
	ldr r0,[r6]
	ldr r1,=67Ch
	add r0,r0,r1
	strb r7,[r0]
	ldr r0,=1CEDh
	add r4,r4,r0
	mov r0,30h
	strb r0,[r4]
	mov r0,r5
	mov r1,0h
	bl 805C1B4h
	pop r4-r7
	pop r0
	bx r0
	.pool

.org 0x803168C	;Prevent loosing yoshi when touching a ghost while beeing invincible
	bl FreeSpaceFGS2
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;Fix cluster sprites do not check for Yoshis hitbox during collision detection
.org 0x8031C24
	push r4-r6,r14

.org 0x8031C28
	ldr r0,=3007A48h
	ldr r2,[r0]
	ldr r1,=0ED5h
	add r0,r2,r1
	ldr r5,=3002340h
	ldr r3,=893h
	
.org 0x8031C4E
	ldr r3,=0EBCh
	
.org 0x8031C5E
	ldr r1,=810A7C8h
	ldr r3,=65Bh
	add r0,r2,r3
	ldrb r0,[r0]
	lsr r0,r0,1h
	mov r6,3h
	and r0,r6
	add r0,r0,r1
	ldrb r0,[r0]
	lsl r0,r0,18h
	asr r0,r0,18h
	ldrh r1,[r4,12h]
	add r0,r0,r1
	ldr r3,=0EBEh
	add r1,r2,r3
	strh r0,[r1]
	add r3,4h
	add r1,r2,r3
	mov r0,14h
	strh r0,[r1]
	bl 80349DCh
	bl 8034AF8h
	lsl r0,r0,18h
	cmp r0,0h
	beq CheckCollisionYoshi
CheckStarCollisionYoshi:
	ldr r1,=1C58h
	add r0,r5,r1
	ldr r0,[r0]
	ldr r3,=1158h
	add r0,r0,r3
	ldrb r0,[r0]
	cmp r0,0h
	beq 8031CF8h
	mov r0,0h
	strb r0,[r4,18h]
	b 8031CFCh
	.pool
CheckCollisionYoshi:
	ldr r1,=1C58h
	add r0,r5,r1
	ldr r0,[r0]
	ldr r3,=10FAh
	add r0,r0,r3
	ldrb r0,[r0]
	cmp r0,0h
	beq 8031CFCh
	bl FreeSpaceCSY
	lsl r0,r0,18h
	cmp r0,0h
	beq 8031CFCh
	b CheckStarCollisionYoshi
	.pool

.org 0x8031CF8
	bl 8031664h
	pop r4-r6
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;Fix coins dropped by chucks when killed with fireballs don't sink in normal level lava
.org 0x80338D0
	b DoCoinCheck

.org 0x80338DC
	sub r0,59h
	cmp r0,2h
	bls 8033912h
	cmp r0,0A6h
	beq 8033912h
	ldrh r0,[r1]
	cmp r0,6Dh
	bhi 80338F4h
DoCoinCheck:
	mov r0,r4
	bl 8033634h
	b 8033912h
	
.org 0x8033928
	ldrh r0,[r0]
	lsr r0,r0,8h
	cmp r0,0h
	beq 8033958h
	ldr r0,[r5]
	ldrh r1,[r0]
	lsl r1,r1,18h
	bl FreeSpaceSCL
	cmp r0,0h
	bne 8033958h
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;Make sprites interact with lightswitch and infoboxes like they interact with flying ?-Block
.org 0x803426A
	ldrb r0,[r5,1Ah]
	cmp r0,0B9h
	beq DownLightSwitch
	cmp r0,0C8h
	beq DownLightSwitch
	sub r0,83h
	cmp r0,1h
	bhi 803429Ch
DownLightSwitch:
	mov r0,r4
	bl 802FCECh
	mov r0,0h
	str r0,[r4,0Ch]
	mov r0,r5
	bl 8033DA4h
	b 803441Ah
	.word 0x00000000
	.word 0x00000000
	.word 0x00000000
	.word 0x00000000
	
.org 0x8034468
	cmp r0,0B9h
	beq TriggerableBlockHit
	cmp r0,0C8h
	beq TriggerableBlockHit
	sub r0,83h
	cmp r0,1h
	bhi 80344B2h
TriggerableBlockHit:
	ldrb r0,[r4,1Ah]
	cmp r0,53h
	bne 80344A0h
	mov r0,r4
	add r0,57h
	ldrb r0,[r0]
	cmp r0,0h
	beq 80344A0h
	mov r0,r4
	bl 80601C8h
	ldr r1,=0FFFF4000h
	ldr r0,[r4,8h]
	cmp r0,0h
	bge DownSpritePositiveSpeed
	mov r1,0C0h
	lsl r1,r1,8h
DownSpritePositiveSpeed:
	str r1,[r4,8h]
	b 80344AAh
	.pool
	
.org 0x80344FC
	push r4-r7,r14
	mov r5,r0
	mov r4,r1
	mov r6,0h
	mov r7,r4
StartSpriteCheck:
	ldrb r0,[r7,1Ah]
	cmp r0,2Dh
	beq SkipSprite
	cmp r0,3Eh
	beq SkipSprite
	cmp r0,80h
	beq SkipSprite
	cmp r0,0B9h
	beq ActivateBlock
	cmp r0,0C8h
	beq ActivateBlock
	sub r0,83h
	cmp r0,1h
	bhi KillSprite
ActivateBlock:
	mov r0,r7
	bl 8033DA4h
	b SkipSprite
KillSprite:
	mov r0,2h
	strb r0,[r7,1Ch]
	ldr r0,=0FFFD0000h
	str r0,[r7,0Ch]
	add r6,1h
SkipSprite:
	cmp r7,r5
	beq EndOfSpriteCheck
	mov r7,r5
	b StartSpriteCheck
	.pool
EndOfSpriteCheck:
	mov r0,r4
	bl 8033E58h
	cmp r6,0h
	beq NoSpriteKilled
	mov r1,1h
	cmp r6,2h
	bne OneSpriteKilled
	mov r1,3h
OneSpriteKilled:
	mov r0,r4
	bl 803E430h
NoSpriteKilled:
	mov r1,80h
	lsl r1,r1,9h
	ldr r0,[r4,8h]
	cmp r0,0h
	blt SpriteDirection
	neg r1,r1
SpriteDirection:
	neg r0,r1
	str r1,[r4,8h]
	str r0,[r5,8h]
	pop r4-r7
	pop r0
	bx r0
	.word 0x00000000
	.word 0x00000000
	
.org 0x80346F2
	bl FreeSpaceSCD
	cmp r0,0h
	beq DownSpriteCollision1
	b 803494Ah
DownSpriteCollision1:
	mov r2,r5
	add r2,42h
	mov r3,r6
	add r3,42h
	ldrb r0,[r2]
	ldrb r1,[r3]
	orr r0,r1
	mov r1,8h
	and r0,r1
	sub r2,1Dh
	ldrb r1,[r2]
	orr r0,r1
	sub r3,1Dh
	ldrb r1,[r3]
	orr r0,r1
	add r2,0Dh
	ldrb r1,[r2]
	orr r0,r1
	cmp r0,0h
	beq DownSpriteCollision2
	b 803494Ah
DownSpriteCollision2:
	add r2,0Ah
	ldrb r0,[r2]
	add r3,17h
	ldrb r1,[r3]
	cmp r0,r1
	beq 8034734h
	b 803494Ah
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;Make turnblocks from 3-tile flying turnblock platform impassable from below like all the other turnblocks
.org 0x8035558
CheckSideCollision:
	ldrb r4,[r5,1Ah]
	ldr r2,=3002340h
	ldr r3,=1CEDh
	add r0,r2,r3
	ldrb r0,[r0]
	cmp r0,0h
	beq PlayerIsNotInvincible
	cmp r4,83h
	beq PlayerIsInvincible
	cmp r4,0C1h
	bne PlayerIsNotInvincible
PlayerIsInvincible:
	b 80356F6h
PlayerIsNotInvincible:
	mov r0,r5
	bl 802FB50h
	lsl r0,r0,18h
	lsr r7,r0,18h
	cmp r4,0A9h
	bne SpriteIsNotAReznor
	add r0,r7,2h
	b PrepareXOffset
SpriteIsNotAReznor:
	cmp r4,0C1h
	bne SpriteIsNotA3TurnblockFlyingPlatform
	add r0,r7,6h
	b PrepareXOffset
	.pool
SpriteIsNotA3TurnblockFlyingPlatform:
	cmp r4,9Ch
	beq SpriteIs2TilesWide
	cmp r4,0BBh
	beq SpriteIs2TilesWide
	cmp r4,60h
	beq SpriteIs2TilesWide
	cmp r4,49h
	bne SpriteIs1TileWide
SpriteIs2TilesWide:
	add r0,r7,4h
PrepareXOffset:
	lsl r0,r0,18h
	lsr r7,r0,18h
SpriteIs1TileWide:
	ldr r0,=FreeSpaceSSI1
	lsl r1,r7,1h
	add r1,r1,r0
	ldrh r0,[r1]
	ldrh r1,[r5,10h]
	add r0,r0,r1
	lsl r0,r0,10h
	lsr r0,r0,10h
	mov r9,r0
	bl FreeSpaceSSI2
	cmp r1,0h
	beq 80356A4h
	mov r7,0h
	ldr r1,=3002340h
	ldr r0,[r1,20h]
	add r0,0E0h
	ldrb r0,[r0]
	cmp r0,0h
	beq PlayerIsNotSmallOrDucking
	ldr r2,=1C62h
	add r0,r1,r2
	ldrb r0,[r0]
	cmp r0,0h
	bne PlayerIsNotSmallOrDucking
	mov r7,0Ch
PlayerIsNotSmallOrDucking:
	ldr r0,=3002340h
	ldr r3,=1C58h
	add r0,r0,r3
	ldr r0,[r0]
	ldr r4,=10FAh
	add r0,r0,r4
	ldrb r0,[r0]
	cmp r0,0h
	beq PlayerIsNotRidingAYoshi
	mov r0,r7
	add r0,18h
	lsl r0,r0,18h
	lsr r7,r0,18h
PlayerIsNotRidingAYoshi:
	ldr r0,=3002340h
	ldr r1,=1C94h
	add r0,r0,r1
	mov r8,r0
	ldr r2,=8119E5Eh
	mov r10,r2
	add r0,r7,1
	lsl r0,r0,1h
	add r0,r10
	ldrh r1,[r0]
	mov r3,r8
	ldrh r3,[r3]
	add r1,r1,r3
	mov r0,r9
	add r0,8h
	
.org 0x8035668
	.pool
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;Mario\Luigi says "Just what i needed" when he collects a flower while not beeing fire mario/luigi or
;a feather while not having a cape or a mushroom when beeing small, otherwise he says "gotcha" (JWN);
;Also contains sanity checks to prevent invalid status of Mario etc.;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;Also contains code to prevent loosing yoshi when touching several sprites while beeing invincible;;;
;Also contains code to give the Player 100p when yoshi eats an enemy and gives a coin (GHP);;;;;;;;;;
;Also contains code to make yoshi swallow a null sprite immediately;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;Also contains code to update yoshi properly after he died in lava;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;Also contains a fix for 0-time glitch;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;Also contains code to prevent itembox item drops from turning into a coin at the goal (DIC);;;;;;;;;
;Also contains a fix for the palette of the reminders of a block destroyed by a chuck (FRB);;;;;;;;;;
;Also contains part 2 of fix item carry (FIC);;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;Also contains part 2 of fix skull bug (FSB);;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;Also contains code to enable sprite interaction with the lightswitch (SLS);;;;;;;;;;;;;;;;;;;;;;;;;;
;Also contains code to prevent yoshi from eating sparks;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;Also contains code to prevent a yoshi from hatching from a egg when another yoshi is in the level;;;
;Also contains a fix for buggy behavior of directional coin when blue p-switch is active (DCBF);;;;;;
;Also contains code to give the right amount of points when yoshi eats a coin (RAP);;;;;;;;;;;;;;;;;;
;Also contains a fix for yoshi using his pipe animation when he is not mounted by the Player (FYA);;;
;Also contains code to prevent yoshi from falling through lakitu's cloud;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
.org 0x8035656	;Prevent loosing yoshi when touching a certain sprite while beeing invincible
	ldr r2,[r0]

.org 0x803565A
	add r0,r2,r1
	
.org 0x8035662
	bl FreeSpaceFGS2
	
.org 0x80356C0
	ldr r3,=1C58h
	add r0,r2,r3
	ldr r2,[r0]
	ldr r1,=10FAh
	add r0,r2,r1

.org 0x80356D0
	bl FreeSpaceFGS2
	
.org 0x80356E0
	.pool

.org 0x8035726
	pop r0
	bx r0
	.halfword 0x0000

FreeSpacePID:
	cmp r6,4h
	bls GoodItem
	mov r6,0h
	strb r6,[r3]
GoodItem:
	bx r14
	.halfword 0x0000

.org 0x8035744	;Fix a bug that causes the Player to get in a glitched state when obtaining a mushroom while entering a pipe or a door
	push r4,r14
	ldr r4,=3002340h
	mov r1,0E3h
	lsl r1,r1,5h
	add r2,r4,r1
	ldrb r1,[r2]
	sub r1,5h
	cmp r1,8h
	bls DownMushroom
	mov r1,2h
	strb r1,[r2]
DownMushroom:
	ldr r3,=1CECh
	add r1,r4,r3
	mov r2,2Fh
	strb r2,[r1]
	sub r3,94h
	add r1,r4,r3
	ldr r1,[r1]
	ldr r3,=1190h
	add r1,r1,r3
	strb r2,[r1]
	bl FreeSpaceMFIS
	ldr r1,=1C70h
	add r0,r4,r1
	ldr r2,=828h
	add r1,r4,r2
	ldrh r0,[r0]
	strh r0,[r1]
	ldr r0,[r4,20h]
	add r0,0DCh
	ldrb r0,[r0]
	add r2,4h
	add r4,r4,r2
	strh r0,[r4]
	mov r0,6Eh
	bl 809C1C4h
	pop r4
	pop r0
	bx r0
	.pool
	
.org 0x8035948	;Fix a bug that causes the Player to get in a glitched state when obtaining a flower while entering a pipe or a door
	push r4,r5,r14
	mov r4,r0
	ldr r3,=3002340h
	ldr r2,=1CF1h
	add r0,r3,r2
	mov r1,20h
	strb r1,[r0]
	sub r2,99h
	add r0,r3,r2
	ldr r0,[r0]
	ldr r2,=1190h
	add r0,r0,r2
	strb r1,[r0]
	mov r0,0E3h
	lsl r0,r0,5h
	add r1,r3,r0
	ldrb r0,[r1]
	sub r0,5h
	cmp r0,8h
	bls DownFlower
	mov r0,4h
	strb r0,[r1]
DownFlower:
	ldr r0,[r3,20h]
	add r0,0E0h
	ldrb r0,[r0]
	cmp r0,0h
	bne PlayerIsNotSmallFlower
	ldr r1,=1C70h
	add r0,r3,r1
	ldr r5,=828h
	add r1,r3,r5
	ldrh r0,[r0]
	strh r0,[r1]
	ldr r0,[r3,20h]
	add r0,0DCh
	ldrb r2,[r0]
	add r5,4h
	add r0,r3,r5
	strh r2,[r0]
	mov r0,6Eh
	bl 809C1C4h
PlayerIsNotSmallFlower:
	ldr r0,=3002340h
	ldr r0,[r0,20h]
	add r0,0E0h
	mov r1,3h
	strb r1,[r0]
	mov r0,r4
	bl FreeSpaceMFIS
	pop r4,r5
	pop r0
	bx r0
	.pool

.org 0x8035B40	;Fix 0-time glitch (Player touches upgrade) and prevents mushrooms from overwritting flowers/feathers in the item stock
	ldr r5,=3002340h
	ldr r3,[r5,20h]
	bl FreeSpacePII
	cmp r7,13h
	bhi 8035B9Eh
	cmp r1,9h
	beq 8035B9Eh
	ldr r0,=810AC54h
	add r2,r7,r0
	ldrb r2,[r2]
	cmp r2,0h
	beq 8035B8Ah
	ldr r0,=828h
	add r4,r5,r0
	bl FreeSpacePMO
	cmp r0,0h
	beq 8035B6Eh

.org 0x8035B70
	add r0,r5,r1
	ldrh r0,[r0]
	strh r0,[r4]
	ldr r0,[r5,20h]
	
.org 0x8035B7E
	add r0,r5,r2
	
.org 0x8035B82
	bl FreeSpaceJWN
	
.org 0x8035B8E
	add r0,r7,r0
	
.org 0x8035BA4
	.pool
	
.org 0x8037AC2	;Prevent extra live counter overflow
	bl FreeSpacePLO
	
.org 0x8037FBC	;Make directional coin restart the music on activation in case a p-switch was pressed before
	beq CheckStartMusic

.org 0x8037FD0
	lsl r1,r4
	ldrb r0,[r2]
	orr r0,r1
	strb r0,[r2]
	strb r4,[r5,1Fh]
	b 803801Ah
	.word 0x00000000
CheckStartMusic:
	bl FreeSpaceDCM

.org 0x8038004
	add r2,r2,r1
	ldrb r3,[r2]

.org 0x8038728	;Prevent point counter overflow
	bl FreeSpacePNPO1

.org 0x8038730	;Prevent special world point counter overflow
	bl FreeSpacePSPO1
	
.org 0x8038B8A	;Prevent dropping invalid item
	ldr r1,=3002340h
	ldr r3,[r1,20h]
	add r3,0E1h
	ldrb r6,[r3]
	bl FreeSpacePID
	cmp r6,0h
	beq 8038C70h
	ldr r2,=1C58h
	add r0,r1,r2
	ldr r0,[r0]
	ldr r4,=8EEh
	add r0,r0,r4
	ldrb r0,[r0]
	cmp r0,0h
	beq 8038C70h
	sub r4,0Ah
	add r0,r1,r4
	mov r2,0h
	ldsh r0,[r0,r2]
	cmp r0,0h
	bne 8038C70h
	
.org 0x8038C5E	;Prevent itembox item drop from turning into a coin at the goal
	mov r2,1h
	strb r2,[r1]
	bl FreeSpaceDIC
	ldrb r0,[r4,1Ah]
	cmp r0,77h
	bne 8038C70h
	add r1,0Eh
	strb r2,[r1]
	
.org 0x8038C78
	.pool

.org 0x803A7EC	;Prevent throw block from flashing when the game is frozen (3)
	.halfword 0x0894

.org 0x803A870
	.halfword 0x0894

.org 0x803DF08	;Prevent point counter overflow
	bl FreeSpacePNPO2
	
.org 0x803DF0E	;Prevent special world point counter overflow
	add r3,r2,r3
	ldr r2,[r3]
	ldr r0,[r2]
	bl FreeSpacePSPO2
	
.org 0x803E194	;Prevent point counter overflow
	push r4-r6,r14

.org 0x803E25C
	ldr r6,=810BA72h
	lsl r0,r0,1h
	add r0,r0,r6
	
.org 0x803E266
	bl FreeSpacePNPO2

.org 0x803E26C
	add r3,r2,r0
	ldr r2,[r3]

.org 0x803E274
	add r0,r0,r6
	
.org 0x803E27A
	bl FreeSpacePSPO2

.org 0x803E28C
	pop r4-r6

.org 0x803E298
	.pool
	
.org 0x803E4FC	;Fix extended sprites do not consider Yoshi's hitbox on collision check when riding a Yoshi
	ldr r4,=3002340h

.org 0x803E520
	bne ESCollisionDetection1
	bl FreeSpaceESY
	lsl r0,r0,18h
	cmp r0,0h
	bne ESCollisionDetection1
	b 803E638h
ESCollisionDetection1:
	ldrb r0,[r6,18h]
	cmp r0,0Ah
	bne ESDealDamage
	ldr r0,=8C4h
	add r1,r4,r0
	ldrh r0,[r6,10h]
	ldrh r1,[r1]
	sub r0,r0,r1
	lsl r0,r0,10h
	asr r0,r0,10h
	bl 803BBA0h
	ldr r0,=3007A48h
	ldr r1,[r0]
	ldr r2,=68Ah
	add r1,r1,r2
	ldrb r0,[r1]
	add r0,1h
	strb r0,[r1]
	mov r1,3h
	ldr r0,=3007A48h
	ldr r2,[r0]
	mov r3,0BFh
	lsl r3,r3,2h
ESCollisionDetection2:
	lsl r0,r1,4h
	add r0,r2,r0
	add r0,r0,r3
	ldrb r0,[r0]
	cmp r0,0h
	beq ESCollisionDetection3
	sub r1,1h
	cmp r1,0h
	bge ESCollisionDetection2
ESCollisionDetection3:
	cmp r1,0h
	bge ESCollisionDetection4
	mov r1,0h
ESCollisionDetection4:
	ldr r4,=3007A48h
	lsl r1,r1,4h
	mov r0,0BCh
	lsl r0,r0,2h
	add r1,r1,r0
	ldr r0,[r4]
	add r1,r1,r0
	mov r5,0h
	ldrh r0,[r6,10h]
	strh r0,[r1,8h]
	mov r2,8h
	ldsh r0,[r1,r2]
	lsl r0,r0,10h
	str r0,[r1]
	ldrh r0,[r6,12h]
	strh r0,[r1,0Ah]
	mov r2,0Ah
	ldsh r0,[r1,r2]
	lsl r0,r0,10h
	str r0,[r1,4h]
	mov r0,0Ah
	strb r0,[r1,0Dh]
	bl 803E194h
	lsl r0,r0,18h
	asr r0,r0,18h
	lsl r1,r0,1h
	add r1,r1,r0
	lsl r1,r1,3h
	add r1,0C8h
	ldr r0,[r4]
	add r1,r1,r0
	mov r0,5h
	strb r0,[r1,14h]
	ldrh r0,[r6,10h]
	strh r0,[r1,8h]
	mov r2,8h
	ldsh r0,[r1,r2]
	lsl r0,r0,10h 
	str r0,[r1]
	ldrh r0,[r6,12h]
	strh r0,[r1,0Ah]
	mov r2,0Ah
	ldsh r0,[r1,r2]
	lsl r0,r0,10h 
	str r0,[r1,4h]
	mov r0,30h
	strb r0,[r1,15h]
	strh r5,[r1,16h]
	mov r0,r6
	bl 803E444h
	b 803E638h
	.pool
ESDealDamage:
	ldr r1,=1C58h
	add r0,r4,r1
	ldr r1,[r0]
	ldr r2,=1158h
	add r0,r1,r2
	ldrb r0,[r0]
	cmp r0,0h
	bne 803E61Eh
	sub r2,5Eh
	add r0,r1,r2
	ldrb r0,[r0]
	cmp r0,0h
	beq 803E618h
	bl 8030A00h
	b 803E638h
	.pool

.org 0x80413A0	;Swap draw order of amazing flying hammer bro and his platform to prevent the wings of the platform from getting drawn in front of the hammer bro and make the platform also triggerable with the cape
	ldr r0,=3002340h
	ldr r1,=894h
	add r0,r0,r1
	ldrb r0,[r0] 
	lsr r0,r0,3h
	mov r1,1h
	and r0,r1
	mov r1,r5
	add r1,48h
	strb r0,[r1]
	sub r1,1Bh
	mov r0,0FFh
	strb r0,[r1]
	mov r6,0Bh
	ldr r2,=3007A48h
HammerBroLoopStart:
	mov r0,64h
	mul r0,r6
	ldr r1,=6CCh
	add r0,r0,r1
	ldr r1,[r2]
	add r4,r0,r1
	ldrb r0,[r4,1Ch]
	cmp r0,8h
	bne HammerBroLoopCheck
	ldrb r0,[r4,1Ah]
	cmp r0,9Bh
	bne HammerBroLoopCheck
	mov r1,r5
	add r1,2Dh
	strb r6,[r1]
	ldr r0,[r5]
	str r0,[r4]
	ldrh r0,[r5,10h]
	strh r0,[r4,10h]
	ldr r0,[r5,4h]
	ldr r1,=0FFF00000h
	add r0,r0,r1
	str r0,[r4,4h]
	ldrh r0,[r5,12h]
	sub r0,0Fh
	strh r0,[r4,12h]
	ldr r0,[r2]
	mov r1,0F6h
	lsl r1,r1,4h
	add r2,r0,r1
	mov r1,r5
	add r1,34h
	ldrb r0,[r1]
	ldrb r3,[r2]
	strb r3,[r1]
	mov r1,r4
	add r1,34h
	strb r0,[r1]
	ldr r3,=813A807h
	ldrb r0,[r3]
	ldrb r1,[r2]
	add r0,r0,r1
	strb r0,[r2]
	mov r0,r4
	bl 804191Ch
	b HammerBroLoopEnd
	.pool
HammerBroLoopCheck:
	sub r6,1h
	cmp r6,0h
	bge HammerBroLoopStart
HammerBroLoopEnd:
	mov r0,r5
	bl 80415ACh
	cmp r6,0h
	bge HammerBroNotAlive
	mov r0,3h
	strb r0,[r5,1Bh]
HammerBroNotAlive:
	ldr r4,=3002340h
	ldr r1,=1C58h
	add r0,r4,r1
	ldr r0,[r0]
	ldr r2,=1190h
	add r0,r0,r2
	ldrb r0,[r0]
	cmp r0,0h
	beq HammerBroGameNotFrozen
	b 8041566h
HammerBroGameNotFrozen:
	mov r0,r5
	bl 802FA2Ch
	ldr r1,=894h
	add r0,r4,r1
	ldrb r0,[r0]
	mov r1,1h
	and r0,r1
	cmp r0,0h
	bne 80414CAh
	mov r2,r5
	add r2,21h
	ldrb r6,[r2]
	
.org 0x8041478
	ldr r0,=810C374h
	
.org 0x8041488
	ldr r0,=810C376h

.org 0x80414A6
	ldr r0,=810C378h

.org 0x80414B6
	ldr r0,=810C37Ah

.org 0x80414D6
	ldr r4,=3007A48h
	ldr r0,[r4]
	ldr r2,=0EE9h
	add r0,r0,r2
	mov r1,r5
	add r1,20h
	ldrb r0,[r0]
	strb r0,[r1]
	mov r0,r5
	bl 8035324h
	mov r0,r5
	bl CheckCapeTrigger
	mov r0,r5
	add r0,24h
	ldrb r0,[r0]
	cmp r0,0h
	beq 8041566h
	mov r0,1h
	strb r0,[r5,1Bh]
	mov r0,r5
	bl 802FB18h
	ldr r0,[r4]
	ldr r1,=0ECEh
	add r0,r0,r1
	mov r2,0h
	ldsh r0,[r0,r2]

.org 0x804156C
	.pool
	
.org 0x804389E	;Adjust draw position of chucks
	add r0,r2,r0
	mov r3,0h
	ldsh r0,[r0,r3]
	
.org 0x80438AA
	bls DownChucks1
	
.org 0x80438C8
	.halfword 0x0000
DownChucks1:
	ldr r4,=0EB6h
	add r1,r2,r4
	ldr r0,=810C87Ah
	add r0,r7,r0
	ldrb r0,[r0]
	ldrb r1,[r1]
	add r0,r0,r1
	ldr r1,=0EC2h
	add r2,r2,r1
	ldrb r2,[r2]
	sub r0,r0,r2
	add r0,1h
	strb r0,[r5]
	ldr r0,=3007A48h

.org 0x8043980
	.pool

.org 0x8043A32
	cmp r0,0DFh

.org 0x8043A58
	bl FreeSpaceCDH

.org 0x8043B42
	cmp r0,0DFh

.org 0x8043B68
	bl FreeSpaceCDH
	
.org 0x8043CF2
	add r7,1h
	strb r7,[r4]
	ldrh r0,[r4,4h]
	mov r1,0FCh
	lsl r1,r1,8h
	and r0,r1
	ldr r1,=19Dh
	orr r0,r1
	strh r0,[r4,4h]
	ldrb r3,[r4,3h]
	mov r0,0DFh
	and r3,r0
	mov r0,0EFh
	and r3,r0
	strb r3,[r4,3h]
	ldrb r2,[r4,5h]
	mov r0,0Fh
	and r2,r0
	mov r0,40h
	orr r2,r0
	strb r2,[r4,5h]
	ldr r1,=810A688h
	mov r0,9Bh
	lsl r0,r0,5h
	add r0,r8
	ldr r0,[r0]
	ldr r5,=1177h
	add r0,r0,r5
	ldrb r0,[r0]
	lsr r0,r0,4h
	add r0,r0,r1
	ldrb r0,[r0]
	mov r1,3h
	and r0,r1
	lsl r0,r0,2h
	mov r1,0F3h
	and r2,r1
	orr r2,r0
	strb r2,[r4,5h]
	mov r0,3Fh
	and r3,r0
	strb r3,[r4,3h]
	ldrb r0,[r4,1h]
	mov r1,10h
	orr r0,r1
	strb r0,[r4,1h]
	b 804406Ah

.org 0x8043D70
	.pool

.org 0x8043E42
	add r2,1h
	strb r2,[r4]
	mov r7,96h
	lsl r7,r7,1h
	add r2,r5,r7
	ldrh r0,[r4,4h]
	mov r1,0FCh
	lsl r1,r1,8h
	and r0,r1
	orr r0,r2
	strh r0,[r4,4h]
	ldrb r3,[r4,3h]
	mov r0,0DFh
	and r3,r0
	
.org 0x8044098
	ldr r0,=3007A48h
	ldr r0,[r0]
	ldr r1,=0EB8h

.org 0x80440B8
	ldr r0,=3007A48h
	ldr r0,[r0]
	sub r1,0Eh
	ldr r2,=0EB8h
	add r0,r0,r2
	strh r1,[r0]
	ldr r3,=3007A48h
	mov r9,r3
	ldr r7,[r3]
	ldr r4,=0EB6h
	add r2,r7,r4
	ldr r1,=810CA9Ch
	ldr r0,=0EB8h

.org 0x80440FE
	ldr r6,=3002C40h

.org 0x8044110
	ldr r0,=810CA94h

.org 0x8044118
	ldr r2,=0EB4h

.org 0x804413A
	ldr r0,=810CA9Ah
	mov r1,1h
	and r3,r1
	add r3,r3,r0
	ldrb r0,[r3]
	and r0,r1
	lsl r0,r0,4h
	mov r1,0EFh
	and r5,r1
	orr r5,r0
	strb r5,[r4,3h]
	ldrb r2,[r4,5h]
	mov r0,0Fh
	and r2,r0
	mov r0,30h
	orr r2,r0
	strb r2,[r4,5h]
	ldr r1,=810A688h
	ldr r3,=1358h
	add r6,r6,r3
	ldr r0,[r6]
	ldr r3,=1177h
	add r0,r0,r3
	ldrb r0,[r0]
	lsr r0,r0,4h
	add r0,r0,r1
	ldrb r0,[r0]
	mov r1,3h
	and r0,r1
	lsl r0,r0,2h
	mov r1,0F3h
	and r2,r1
	orr r2,r0
	strb r2,[r4,5h]
	mov r1,r9
	ldr r0,[r1]
	ldr r2,=0EB8h
	add r0,r0,r2
	ldrb r3,[r0]
	mov r0,r12
	add r0,1h
	strb r0,[r4]
	ldr r0,=810CA9Fh

.org 0x80441A6
	ldr r0,=810CAA2h

.org 0x80441AE
	mov r1,1h

.org 0x80441D0
	.pool
	
.org 0x8048D88	;Adjust draw height of flying ?-Block and reset speed of flying ?-Block to prevent it from pushing the Player downwards when hitting it from below after it was already activated and make it triggerable with the cape
	ldr r0,=3002340h
	ldr r1,=1C58h
	add r0,r0,r1
	ldr r0,[r0]
	ldr r2,=1190h

.org 0x8048DB4
	mov r0,r4
	add r0,34h
	ldrb r0,[r0]
	lsl r0,r0,3h
	ldr r2,=3002C28h
	add r6,r0,r2
	mov r0,r4
	add r0,20h
	mov r1,0h
	strb r1,[r0]
	ldrb r0,[r4,1Bh]
	cmp r0,0h
	bne DownFB4
	mov r0,r4
	bl 802E234h
	ldr r5,=3002340h
	ldr r3,=1C58h
	add r0,r5,r3
	ldr r0,[r0]
	ldr r1,=1190h
	add r0,r0,r1
	ldrb r0,[r0]
	cmp r0,0h
	bne DownFB4
	ldr r2,=894h
	add r0,r5,r2
	ldrb r0,[r0]
	mov r1,1h
	and r0,r1
	cmp r0,0h
	bne DownFB1
	mov r3,r4
	add r3,2Dh
	ldrb r0,[r3]
	mov r2,r0
	and r2,r1
	ldr r0,=810D1DCh
	lsl r2,r2,2h
	add r0,r2,r0
	ldr r1,[r4,0Ch]
	ldr r0,[r0]
	add r1,r1,r0
	str r1,[r4,0Ch]
	ldr r0,=810D1ECh
	add r2,r2,r0
	ldr r0,[r2]
	cmp r1,r0
	bne DownFB1
	ldrb r0,[r3]
	add r0,1h
	strb r0,[r3]
DownFB1:
	mov r0,r4
	bl 802F254h
	ldrb r0,[r4,1Ah]
	cmp r0,83h
	beq DownFB2
	mov r5,r4
	add r5,22h
	ldrb r0,[r5]
	cmp r0,0h
	bne DownFB3
	ldr r0,=3002340h
	ldr r2,=894h
	add r0,r0,r2
	ldrb r0,[r0]
	mov r1,3h
	and r0,r1
	cmp r0,0h
	bne DownFB3
	mov r3,r4
	add r3,21h
	ldrb r1,[r3]
	mov r0,1h
	mov r2,r1
	and r2,r0
	ldr r0,=810D1E4h
	lsl r2,r2,2h
	add r0,r2,r0
	ldr r1,[r4,8h]
	ldr r0,[r0]
	add r1,r1,r0
	str r1,[r4,8h]
	ldr r0,=810D1F4h
	add r2,r2,r0
	ldr r0,[r2]
	cmp r1,r0
	bne DownFB3
	ldrb r0,[r3]
	add r0,1h
	strb r0,[r3]
	mov r0,20h
	strb r0,[r5]
	b DownFB3
	.pool
	.word 0x00000000
DownFB2:
	ldr r0,=0FFFF4000h
	str r0,[r4,8h]
DownFB3:
	mov r0,r4
	bl 802F214h
	ldr r0,=3007A48h
	ldr r0,[r0]
	ldr r3,=0EE9h
	add r0,r0,r3
	mov r1,r4
	add r1,20h
	ldrb r0,[r0]
	strb r0,[r1]
	mov r0,r4
	add r0,29h
	ldrb r1,[r0]
	add r1,1h
	strb r1,[r0]
DownFB4:
	mov r0,r4
	bl FreeSpaceBTC
	mov r0,r4
	bl 802F9D8h
	mov r0,r4
	add r0,24h
	ldrb r7,[r0]
	cmp r7,8h
	bne 8048F60h
	ldrb r2,[r4,1Bh]
	cmp r2,2h
	beq 8048F60h
	ldrb r0,[r4,1Bh]
	add r0,1h
	strb r0,[r4,1Bh]
	mov r0,0h
	str r0,[r4,8h]
	str r0,[r4,0Ch]
	mov r1,r4
	add r1,28h
	mov r0,50h
	strb r0,[r1]
	ldr r3,=3002340h
	ldr r5,=1C58h
	add r2,r3,r5
	ldr r1,[r2]
	ldrh r0,[r4,10h]
	strh r0,[r1,30h]
	ldr r1,[r2]
	ldrh r0,[r4,12h]
	add r0,1h
	strh r0,[r1,2Ch]

.org 0x8048F92
	.pool

.org 0x804923C	;Prevent yoshi from eating sparks (FYS)
	push r14
	mov r2,r0
	bl 8049200h
	bl FreeSpaceFYS
	ldrb r0,[r2,1Fh]
	mov r1,10h
	eor r0,r1
	strb r0,[r2,1Fh]
	lsr r0,r0,2h
	strb r0,[r2,1Bh]
	pop r0
	bx r0

.org 0x804BC0C	;Adjust draw height of vulcano lotos
	bl FreeSpaceHVL

.org 0x804C5B8	;Prevent loosing yoshi when touching a mega mole while beeing invincible
	ldr r2,[r0]
	
.org 0x804C5BC
	add r0,r2,r1
	
.org 0x804C5C4
	bl FreeSpaceFGS2
	
.org 0x804CA0E	;Fix bubbles can burst multiple times when hit by a thrown sprite
	b DownBubbles1

.org 0x804CA26
	b DownBubbles3

.org 0x804CAAA
	sub r1,1h
	ldrb r0,[r1]
	sub r0,1h
	strb r0,[r1]
	mov r0,r6
	bl 802FB18h
	mov r1,r6
	add r1,2Ah
	strb r0,[r1]
	b DownBubbles3
	
.org 0x804CAC8
	bls DownBubbles2
	
.org 0x804CB46
	beq DownBubbles3

.org 0x804CB50
DownBubbles1:
	mov r0,r6
	bl FreeSpaceFMB1
DownBubbles2:
	mov r0,r6
	bl FreeSpaceFMB2
DownBubbles3:
	pop r4-r7
	pop r0
	bx r0
	.halfword 0x0000
	
.org 0x804EB44	;Prevent a (baby) yoshi from hatching from an egg if another (adult) yoshi is in the level
	bl FreeSpaceFMY

.org 0x804FB9E	;Prevent the inputs to control lakitu's cloud from updating when the game is frozen
	bl CheckFreezeFlagController

.org 0x8053F5C	;Make top of directional coin block solid if blue p-switch is active and adjust the draw height of the block if blue p-switch is not active
	ldr r2,=3002340h
	ldr r1,=1C58h
	add r0,r2,r1
	ldr r0,[r0]
	ldr r3,=1177h
	add r1,r0,r3

.org 0x8053F78
	ldrh r5,[r4,12h]
	ldrh r0,[r4,12h]
	sub r0,1h
	strh r0,[r4,12h]
	ldr r0,=1D03h
	add r2,r2,r0
	ldrb r0,[r2]
	cmp r0,0h
	bne DownDirectionalSolidBlock
	mov r0,r4
	bl 802EDCCh
	mov r3,0h
	b CheckYoshiSolid
	.pool
DownDirectionalSolidBlock:
	mov r0,r4
	bl 802D4A4h
	mov r0,r4
	add r0,34h
	ldrb r2,[r0]
	lsl r2,r2,3h
	ldr r0,=3002C28h
	add r2,r2,r0
	ldrh r0,[r2,4h]
	mov r1,0FCh
	lsl r1,r1,8h
	and r0,r1
	mov r1,1Eh
	orr r0,r1
	strh r0,[r2,4h]
	bl FreeSpaceDCBF
	mov r3,1h
CheckYoshiSolid:
	strh r5,[r4,12h]
	mov r0,r4
	add r0,44h
	ldrb r1,[r0]
	mov r2,1h
	and r1,r2
	cmp r1,r3
	beq NoChangeYoshiSolid
	ldrb r1,[r0]
	eor r1,r2
	strb r1,[r0]
NoChangeYoshiSolid:
	ldr r2,=3002340h
	ldr r1,=1C58h
	add r5,r2,r1
	ldr r0,[r5]
	ldr r3,=1177h
	add r0,r0,r3
	strb r6,[r0]
	ldr r0,[r5]
	add r3,19h
	add r0,r0,r3
	ldrb r0,[r0]
	cmp r0,0h
	bne DownCheckCollision
	ldr r3,=894h
	add r0,r2,r3
	ldrb r0,[r0]
	mov r1,3h
	and r0,r1
	cmp r0,0h
	bne NotYetTimeForSound
	ldr r2,=3007A48h
	ldr r1,[r2]
	ldr r0,=6B7h
	add r1,r1,r0
	ldrb r0,[r1]
	sub r0,1h
	strb r0,[r1]
	ldrb r0,[r1]
	cmp r0,0h
	bne CheckIsTimeForSound
	b ResetDirectionalCoin
CheckIsTimeForSound:
	ldrb r0,[r1]
	cmp r0,1Dh
	bne NotYetTimeForSound
	ldr r1,=3002B68h
	mov r0,2Fh
	bl 809C1C4h
NotYetTimeForSound:
	ldrb r1,[r4,1Bh]
	ldr r2,=810E784h
	add r0,r1,r2
	ldrb r0,[r0]
	lsl r0,r0,18h
	asr r0,r0,18h
	lsl r0,r0,0Ch
	str r0,[r4,8h]
	add r2,4h
	add r1,r1,r2
	mov r0,0h
	ldsb r0,[r1,r0]
	lsl r0,r0,0Ch
	str r0,[r4,0Ch]
	mov r0,r4
	bl 802F254h
	mov r0,r4
	bl 802F214h
	ldr r2,=3002340h
	ldr r1,=1D03h
	add r0,r2,r1
	ldrb r0,[r0]
	cmp r0,0h
	beq NoBluePSwitchActive
	ldrh r6,[r4,12h]
	ldrh r0,[r4,12h]
	sub r0,1h
	strh r0,[r4,12h]
	mov r0,r4
	bl 8035324h
	strh r6,[r4,12h]
NoBluePSwitchActive:
	ldr r6,=3002340h
	ldr r2,=854h
	add r0,r6,r2
	ldrh r0,[r0]
	lsr r0,r0,4h
	mov r1,0Fh
	and r1,r0
	cmp r1,0h
	beq DownDCB
	ldr r2,=810E78Ch
	add r0,r1,r2
	ldrb r1,[r0]
	add r2,10h
	add r0,r1,r2
	ldrb r0,[r0]
	ldrb r3,[r4,1Bh]
	cmp r0,r3
	beq DownDCB
	strb r1,[r4,1Fh]
DownDCB:
	ldrh r3,[r4,10h]
	ldrh r0,[r4,12h]
	orr r0,r3
	mov r1,0Fh
	and r0,r1
	cmp r0,0h
	bne DownCheckCollision
	ldrb r1,[r4,1Fh]
	strb r1,[r4,1Bh]
	ldr r0,[r5]
	strh r3,[r0,30h]
	ldr r2,[r5]
	ldrh r0,[r4,12h]
	strh r0,[r2,2Ch]
	ldr r2,=1D4Ah
	add r1,r6,r2
	mov r0,6h
	strb r0,[r1]
	bl 800EEC8h
	b ReturnDirectionalCoin
	.pool
DownCheckCollision:
	mov r0,r4
	bl 8033088h
	ldr r0,=3007A48h
	ldr r3,[r0]
	ldr r0,[r4,8h]
	cmp r0,0h
	bne DownNoXSpeed
	ldr r2,=6A4h
	add r0,r3,r2
	ldrb r0,[r0]
	lsl r0,r0,8h
	sub r2,48h
	add r1,r3,r2
	ldrb r1,[r1]
	orr r0,r1
	cmp r0,25h
	bne ResetDirectionalCoin
	b ReturnDirectionalCoin
	.pool
DownNoXSpeed:
	ldr r2,=65Fh
	add r0,r3,r2
	ldrb r0,[r0]
	lsl r0,r0,8h
	sub r2,2h
	add r1,r3,r2
	ldrb r1,[r1]
	orr r0,r1
	cmp r0,25h
	beq ReturnDirectionalCoin	
ResetDirectionalCoin:
	mov r0,r4
	bl FreeSpaceDCF
ReturnDirectionalCoin:
	pop r4-r6
	pop r0
	bx r0
	.pool
	
.org 0x8055ADA	;Make infoboxes triggerable with thrown sprites and the cape spin
	bl FreeSpaceBTC

.org 0x805695C	;Part of fix item carry (FIC)
	push r4-r6,r14

.org 0x8056BE8
	ldr r3,=3002340h
	ldr r1,=854h
	
.org 0x8056BF6
	beq ItemNotCarried
	ldr r2,=3007A48h
	ldr r2,[r2]
	ldr r0,=0EDAh
	add r1,r2,r0
	ldr r5,=1C58h
	add r0,r3,r5
	ldr r0,[r0]
	bl FreeSpaceFIC2
	orr r1,r0
	cmp r1,0h
	bne ItemNotCarried
	mov r0,r4
	add r0,36h
	strb r1,[r0]
	ldr r6,=0EDAh
	add r0,r2,r6
	mov r1,1h
	strb r1,[r0]
	add r6,1h
	add r0,r2,r6
	strb r1,[r0]
	add r5,96h
	add r1,r3,r5
	mov r0,8h
	strb r0,[r1]
	mov r0,0Bh
	bl SetSpriteStatusAndCheckMessageR4
	b 8056C8Ah
	.pool
ItemNotCarried:
	mov r0,r4
	bl 802CA2Ch
	b 8056C6Ch
	.word 0x00000000

.org 0x8056C8A
	pop r4-r6

.org 0x805782A	;Part of fix skull bug (FSB)
	mov r3,0Bh

.org 0x805785C
	b DownSkull4

.org 0x80578B4
	ldr r0,=3002340h
	ldr r2,=1C58h
	add r0,r0,r2
	ldr r0,[r0]
	ldr r3,=1190h

.org 0x80578C6
	b DownSkull4
	ldr r0,=3007A48h
	ldr r0,[r0]
	ldr r7,=0EB4h

.org 0x80578D2
	mov r3,0Bh
	ldr r6,=3007A48h
	
.org 0x80578E0
	ldr r1,=6CCh

.org 0x8057900
	ldr r7,=0EB4h
	
.org 0x8057914	
	ldr r0,=3007A48h
	ldr r0,[r0]
	ldr r2,=692h
	add r3,r0,r2
	ldrb r0,[r3]
	lsl r0,r0,18h
	asr r0,r0,18h
	cmp r0,0h
	bge SkullMovementNotInitialized
	ldrb r0,[r4,1Bh]
	cmp r0,0h
	beq SkullMovementNotInitialized
	mov r0,0Ch
	strb r0,[r3]
SkullMovementNotInitialized:
	lsl r0,r0,0Ch
	str r0,[r4,8h]
	ldr r1,[r4,0Ch]
	mov r0,80h
	lsl r0,r0,0Ah
	cmp r1,r0
	blt DownSkull1
	str r0,[r4,0Ch]
DownSkull1:
	mov r0,r4
	bl 802F17Ch
	mov r0,r4
	add r0,2Bh
	ldrb r0,[r0]
	mov r1,4h
	and r0,r1
	cmp r0,0h
	beq DownSkull2
	mov r0,80h
	lsl r0,r0,9h
	str r0,[r4,0Ch]
DownSkull2:
	mov r0,r4
	bl 803515Ch
	lsl r0,r0,18h
	lsr r1,r0,18h
	strb r1,[r4,1Fh]
	cmp r0,0h
	beq DownSkull4
	ldr r5,=3002340h
	ldr r3,=1C6Dh
	add r0,r5,r3
	ldrb r0,[r0]
	lsl r0,r0,18h
	asr r0,r0,18h
	cmp r0,0h
	blt DownSkull4
	ldr r6,=3007A48h
	ldr r0,[r6]
	ldr r7,=692h
	add r0,r0,r7
	ldrb r1,[r0]
	cmp r1,0h
	bne SkullAlreadyMoving
	mov r1,80h
	strb r1,[r0]
SkullAlreadyMoving:
	mov r0,r4
	add r0,34h
	ldrb r0,[r0]
	lsl r0,r0,3h
	ldr r3,=8E8h
	add r1,r5,r3
	add r3,r0,r1
	ldrb r0,[r3]
	add r0,1h
	strb r0,[r3]
	ldr r0,[r6]
	ldr r7,=0EDCh
	add r0,r0,r7
	mov r1,1h
	strb r1,[r0]
	ldr r1,=1C61h
	add r0,r5,r1
	mov r2,0h
	strb r2,[r0]
	mov r1,1Ch
	ldr r2,=1C58h
	add r0,r5,r2
	ldr r0,[r0]
	ldr r3,=10FAh
	add r0,r0,r3
	ldrb r0,[r0]
	cmp r0,0h
	beq DownSkull3
	mov r1,2Ch
DownSkull3:
	ldr r0,[r6]
	sub r7,26h
	add r0,r0,r7
	strh r1,[r0]
	ldr r2,=3002340h
	ldr r3,=3007A48h
	ldr r0,[r3]
	ldr r7,=0EB6h
	add r0,r0,r7
	ldrh r1,[r4,12h]
	ldrh r0,[r0]
	sub r1,r1,r0
	add r1,1h
	ldr r4,=1C94h
	add r0,r2,r4
	strh r1,[r0]
	ldr r6,=1C66h
	add r0,r2,r6
	ldrb r0,[r0]
	mov r5,1h
	and r0,r5
	cmp r0,0h
	bne DownSkull4
	ldr r1,[r3]
	ldr r0,=683h
	add r1,r1,r0
	ldrb r0,[r1]
	cmp r0,0h
	bne DownSkull4
	strb r5,[r1]
	bl FreeSpaceFSB
DownSkull4:
	pop r4-r7
	pop r0
	bx r0
	.pool
	
.org 0x8057A64	;Make lightswitch triggerable with thrown sprites and the cape spin
	bl FreeSpaceBTC

.org 0x80580C8	;Prevent issues when 2 wigglers spawn in sprite slots that are exactly 4 slots apart
	bl FreeSpaceWIF
	cmp r0,3h
	bhi DownWIF2
DownWIF1:
	mov r3,r4
	add r3,2Dh
	strb r0,[r3]
	lsl r0,r0,1h
	ldr r2,=810EE9Ch
	add r0,r0,r2
	ldrh r1,[r0]
	lsl r0,r1,1h
	ldr r2,=20144F0h
	add r0,r0,r2
	ldrh r2,[r4,10h]
	strh r2,[r0]
	lsl r2,r1,1h
	ldr r3,=20144F2h
	add r2,r2,r3
	ldrh r3,[r4,12h]
	strh r3,[r2]
	lsl r1,r1,1h
	ldr r2,=20144F4h
	add r1,r1,r2
	mov r2,7Eh
	bl 809EBB8h
	mov r0,r4
	bl 802FB18h
	add r4,2Ah
	strb r0,[r4]
	b DownWIF3
	.pool
DownWIF2:
	mov r0,0h
	strb r0,[r4,1Ch]
DownWIF3:
	pop r4
	pop r0
	bx r0
	.halfword 0x0000
	
.org 0x80582B0
	ldr r2,=810EE9Ch
	mov r0,r4
	add r0,2Dh
	ldrb r0,[r0]
	mov r1,3h
	and r0,r1
	lsl r0,r0,1h
	add r0,r0,r2
	ldrh r4,[r0]
	lsl r0,r4,1h
	ldr r2,=20144F4h
	add r0,r0,r2
	lsl r1,r4,1h
	ldr r2,=20144F0h
	add r1,r1,r2
	mov r2,7Eh
	bl 809EBB8h
	lsl r0,r4,1h
	ldr r1,=20145ECh
	add r0,r0,r1
	ldrh r1,[r5,10h]
	strh r1,[r0]
	lsl r4,r4,1h
	ldr r2,=20145EEh
	add r4,r4,r2
	ldrh r0,[r5,12h]
	strh r0,[r4]
	pop r4,r5
	pop r0
	bx r0
	.pool
	.word 0x00000000
	.word 0x00000000

.org 0x805831E
	ldr r0,=3007A48h
	
.org 0x8058324
	ldr r3,=0EB8h
	
.org 0x8058332
	ldr r1,=3002C30h
	add r5,r0,r1
	ldr r3,=810EE9Ch
	mov r0,r6
	add r0,2Dh
	ldrb r0,[r0]

.org 0x805834E
	ldr r7,=3007A48h
	ldr r1,=3002C08h
	
.org 0x8058370
	ldr r0,=810EECCh
	
.org 0x8058384
	ldr r4,=0EC6h
	
.org 0x805838C
	.pool
	.word 0x00000000
	
.org 0x8058AC0
	.halfword 0x0894

.org 0x805C2A6	;Prevent invalid Yoshi palette
	ldr r6,[r3,20h]
	mov r0,r6
	add r0,0E9h
	ldrb r2,[r0]
	mov r0,r7
	add r0,35h
	ldrb r0,[r0]
	lsr r0,r0,1h
	mov r1,7h
	and r0,r1
	ldr r3,=810FB24h
	bl FreeSpacePIA
	ldrb r1,[r0]
	mov r4,r6
	add r4,0D7h
	ldrb r3,[r4]

.org 0x805C324
	.pool
	
.org 0x805CA4A	;Reset Yoshicolor when reseting Yoshi
	strh r1,[r0]
	
.org 0x805CC80	;Update Yoshi correctly after dying in lava
	ldr r2,[r0]

.org 0x805CC84
	add r0,r2,r1
	
.org 0x805CCBC
	ldr r1,=0ED5h
	add r0,r2,r1
	ldrb r0,[r0]
	bl FreeSpaceUYD

.org 0x805CCD2
	.pool
	
.org 0x805D204	;Fix 0-time glitch (yoshi eats upgrade)
	bl FreeSpacePII
	cmp r7,13h
	bhi 805D25Eh
	cmp r1,9h
	beq 805D25Eh
	
.org 0x805D214	;Prevents mushrooms from overwritting flowers/feathers in the item stock
	ldrb r2,[r2]
	cmp r2,0h
	beq 805D24Ah
	ldr r0,=828h
	add r4,r6,r0
	bl FreeSpacePMO
	cmp r0,0h
	beq 805D22Eh

.org 0x805D242
	bl FreeSpaceJWN
	
.org 0x805D26C
	.pool
	
.org 0x805D86E	;Makes Yoshi swallow a null sprite immediately and fix double tongue glitch
	beq DownYoshiSwallow2

.org 0x805D884
	bhi DownYoshiSwallow2

.org 0x805D8A4	;Prevent invalid Yoshi having glitched abilities
	bl FreeSpacePIA
	
.org 0x805D8BC	;Prevent invalid Koopa shell giving glitched abilities
	bl FreeSpacePIA

.org 0x805D8F4	;Makes Yoshi swallow a null sprite immediately and fix double tongue glitch
	beq DownYoshiSwallow2
	
.org 0x805D900
	bne DownYoshiSwallow2
	
.org 0x805D916
	b DownYoshiSwallow1
	
.org 0x805D950
	mov r4,9Eh
	lsl r4,r4,3h
	add r1,r1,r4
DownYoshiSwallow1:
	mov r0,0Ch
	strb r0,[r1,18h]
DownYoshiSwallow2:
	ldr r6,=3002340h
	bl FreeSpaceSNS
	cmp r0,0h
	bne 805DA42h
	ldr r0,=894h
	add r0,r6,r0
	ldrb r0,[r0]
	mov r1,3h  
	and r0,r1  
	cmp r0,0h  
	bne 805D9B8h
	ldr r2,=3007A48h
	ldr r0,[r2]
	ldr r3,=67Ah
	add r1,r0,r3
	ldrb r0,[r1]
	cmp r0,0h
	beq 805D9B8h
	ldrb r0,[r1]
	sub r0,1h
	strb r0,[r1]
	ldrb r0,[r1]

.org 0x805D9A8
	.pool
	
.org 0x805DB48	;Check for life chain for swallowed sprite
	b DownDespawnSpriteYoshi

.org 0x805DB68
	cmp r0,0Bh
	bls DownCheckSpriteInYoshisMouth
	b DownDespawnSpriteYoshi
DownCheckSpriteInYoshisMouth:
	ldr r4,=3007A48h
	mov r0,r6
	add r0,37h
	ldrb r1,[r0]
	mov r0,64h
	mul r0,r1
	ldr r1,=6CCh
	add r0,r0,r1
	ldr r1,[r4]
	add r5,r0,r1
	ldrb r7,[r5,1Ch]
	mov r0,r5
	add r0,42h
	ldrb r0,[r0]
	mov r1,2h
	and r0,r1
	cmp r0,0h
	beq 805DBB8h
	mov r0,7h
	bl SetSpriteStatusAndCheckMessageR5
	ldr r0,[r4]

.org 0x805DBAC
	.pool
	
.org 0x805DBA8
	b DownDespawnSpriteYoshi
	
.org 0x805DC20
	b DownDespawnSpriteYoshi
	
.org 0x805DC38	;Fix 0-time glitch (yoshi eats wings)
	ldrb r4,[r5,1Bh]
	cmp r4,0h
	beq 805DC80h
	bl FreeSpaceF0T1
	cmp r0,9h
	beq 805DC80h
	mov r0,r6
	bl 805DA7Ch
	cmp r4,2h
	bne DownYoshiWings
	mov r0,8h
	strb r0,[r7]
	bl 80714F0h
	ldr r3,=3002340h
	ldr r1,=8C4h
	add r2,r3,r1
	ldrh r0,[r5,10h]
	ldrh r2,[r2]
	sub r0,r0,r2
	sub r1,9Ch
	add r1,r3,r1
	strh r0,[r1]
	mov r0,3Bh
	bl 809C1C4h
DownYoshiWings:
	mov r0,r5
	bl 805CCD8h
	b DownDespawnSpriteYoshi
	.pool
	
.org 0x805DC92	;Check for life chain for swallowed sprite
	mov r0,0h
	bl SetSpriteStatusAndCheckMessageR5
	mov r0,r6
	bl 805DA7Ch
	mov r0,r6
	bl 805CEA4h
DownDespawnSpriteYoshi:	
	mov r0,r6
	bl 805D518h
	b 805DD40h

.org 0x805DCB0
	mov r0,7h
	bl SetSpriteStatusAndCheckMessageR5
	ldr r0,=3002340h
	ldr r0,[r0,20h]
	add r0,0DCh
	ldrb r0,[r0]
	cmp r0,0h
	beq 805DCD8h
	ldr r0,=3007A48h
	ldr r0,[r0]
	ldr r2,=67Ah
	mov r1,40h
	b DownSetSwallowTimer
	.pool

.org 0x805DCDE
	mov r1,0FFh
DownSetSwallowTimer:
	add r0,r0,r2

.org 0x805DE0C	;Give the Player the correct amount of points when yoshi eats them
	bl FreeSpaceRAP

.org 0x805E28A	;Fix Yoshi swallow animation is broken in switch palace and sunken ghost ship level
	b EndOfFctSwallow

.org 0x805E2A8
	b EndOfFctSwallow

.org 0x805E36A
	b EndOfFctSwallow
	
.org 0x805E3B6
	ldr r6,=3007A48h
	ldr r0,[r6]
	ldr r4,=0EB8h

.org 0x805E3CE
	ldr r0,=3002340h
	mov r8,r0
	ldr r1,=8C4h

.org 0x805E3E4
	ldr r1,=8C8h

.org 0x805E3F0
	ldr r4,=0EB6h

.org 0x805E400
	ldr r3,=810FECCh

.org 0x805E426
	ldr r1,=0EB6h
	add r2,r0,r1
	ldr r1,=810FEF4h
	ldr r3,=0EB8h

.org 0x805E448
	ldrb r4,[r7,3h]
	mov r0,0EFh
	and r4,r0
	orr r4,r2
	ldrh r0,[r7,4h]
	mov r2,0FCh
	lsl r2,r2,8h
	and r0,r2
	bl FreeSpaceYSA
	orr r0,r2
	strh r0,[r7,4h]
	mov r2,3Fh
	and r4,r2
	strb r4,[r7,3h]
	ldrb r0,[r7,1h]
	and r0,r2
	strb r0,[r7,1h]
	ldr r1,=810A688h
	ldr r2,=3003F98h
	ldr r0,[r2]
	ldr r3,=1177h
	add r0,r0,r3
	ldrb r0,[r0]
	lsr r0,r0,4h
	add r0,r0,r1
	ldrb r2,[r0]
	mov r0,3h
	and r2,r0
	lsl r2,r2,2h
	ldrb r0,[r7,5h]
	mov r1,0F3h
	and r0,r1
	orr r0,r2
	strb r0,[r7,5h]
EndOfFctSwallow:
	add sp,0Ch
	pop r3-r5
	mov r8,r3
	mov r9,r4
	mov r10,r5
	pop r4-r7
	pop r0
	bx r0
	.pool

.org 0x805E536	;Prevents Yoshi from using his pipe animation when he is not mounted by the Player (FYA)
	bl FreeSpaceFYA

.org 0x805E734	;Fix Player can duck while riding Yoshi when the game is frozen, fix Player can slide up slopes when riding Yoshi and prevent using the riding Yoshi flag before it was updated
	push r4,r5,r14

.org 0x805E740
	ldrb r5,[r0]
	strb r2,[r0]
	mov r4,r12
	ldrb r0,[r4,1Bh]
	cmp r0,1h
	bhi 805E79Ch
	sub r3,0E5h
	add r0,r1,r3
	ldrb r0,[r0]
	lsl r0,r0,18h
	asr r0,r0,18h
	cmp r0,0h
	bne 805E768h
	add r4,29h
	strb r2,[r4]

.org 0x805E7A0
	ldr r0,=3002340h
	ldr r3,=1C58h
	add r0,r0,r3
	ldr r0,[r0]
	ldr r4,=1190h

.org 0x805E7C4
	ldr r0,=810FFDCh

.org 0x805E7CC
	ldr r2,=3007A48h
	ldr r1,[r2]
	ldr r0,=67Bh

.org 0x805E7DC
	ldr r2,=67Bh

.org 0x805E7EC
	ldr r1,=810FFE0h
	ldr r0,=3007A48h
	ldr r0,[r0]
	ldr r3,=67Bh

.org 0x805E802
	bhi ContinueYoshiChecks
	ldr r1,=3002340h
	ldr r4,=1C61h
	add r0,r1,r4

.org 0x805E810
	add r4,0Ch

.org 0x805E82E
	ldr r1,=3002340h
	ldr r3,=1C61h
	add r0,r1,r3
	ldrb r0,[r0]
	cmp r0,0h
	bne YoshiSkipDuckingFlag
	mov r4,r12
	ldrb r0,[r4,1Fh]
	cmp r0,0h
	beq CheckYoshiPunchTimer
	mov r2,7h
	ldr r3,=3002340h
	bl FreeSpaceYDF
	cmp r0,0h
	bne YoshiSkipDuckingFlag
	ldr r1,=854h
	add r0,r3,r1
	ldrh r0,[r0]
	mov r1,40h
	and r0,r1
	cmp r0,0h
	beq YoshiSetDuckingFlag2
	mov r2,6h
	b YoshiSkipDuckingFlag
	.pool
CheckYoshiPunchTimer:
	ldr r0,=3007A48h
	ldr r0,[r0]
	ldr r4,=67Dh
	add r1,r0,r4
	ldrb r0,[r1]
	cmp r0,0h
	beq YoshiNotPunched
	ldrb r0,[r1]
	sub r0,1h
	strb r0,[r1]
	b YoshiSetDuckingFlag1
	.pool
YoshiNotPunched:
	ldr r3,=3002340h
	bl FreeSpaceYDF
	cmp r0,0h
	bne YoshiSkipDuckingFlag
	ldr r4,=854h
	add r0,r3,r4
	ldrh r0,[r0]
	mov r1,80h
	and r0,r1
	cmp r0,0h
	beq YoshiSkipDuckingFlag
	ldr r1,=1C64h
	add r0,r3,r1
	ldrb r0,[r0]
	cmp r0,0h
	bne YoshiSetDuckingFlag1
	bl FreeSpaceSYF
	cmp r0,0h
	bne YoshiSkipDuckingFlag
YoshiSetDuckingFlag1:
	mov r2,4h
YoshiSetDuckingFlag2:
	ldr r3,=3002340h
	ldr r0,=1D4Eh
	add r1,r3,r0
	ldrb r0,[r1]
	add r0,1h
	strb r0,[r1]
YoshiSkipDuckingFlag:
	mov r4,r12
	ldrb r0,[r4,1Bh]
	cmp r0,1h
	beq ContinueYoshiChecks
	ldrb r0,[r4,1Fh]
	cmp r0,0h
	bne ContinueYoshiChecks
	mov r2,4h
ContinueYoshiChecks:
	ldrb r0,[r4,1Bh]
	cmp r0,1h
	bne UpdateYoshiAnimation
	ldr r3,=3002340h
	ldr r4,=1C58h
	add r0,r3,r4
	ldr r1,[r0]
	ldr r4,=114Ah
	add r0,r1,r4
	ldrb r0,[r0]
	cmp r0,1h
	bne UpdateYoshiAnimation
	ldr r1,=893h
	add r0,r3,r1
	ldrb r0,[r0]
	mov r1,8h
	and r0,r1
	lsl r0,r0,18h
	lsr r2,r0,1Bh
	add r2,8h
UpdateYoshiAnimation:
	mov r0,r12
	add r0,36h
	strb r2,[r0]
	pop r4,r5
	pop r0
	bx r0
	.pool
	
.org 0x805ED2C	;Reset Yoshicolor when reseting Yoshi
	strh r4,[r0]

.org 0x805ED8C	;Fix collision detection when riding Yoshi doesn't consider the player's hitbox
	push r4-r6,r14

.org 0x805ED94
	bl 802FBF0h
	mov r0,r5
	bl 802FC64h
	mov r6,0Dh
	ldr r0,=3002340h
	ldr r1,=1D4Eh
	add r0,r0,r1
	ldrb r0,[r0]
	cmp r0,0h
	beq DownYND
	sub r6,8h
	ldr r0,=3007A48h
	ldr r1,[r0]
	ldr r2,=0EB6h
	add r1,r1,r2
	ldrh r0,[r1]
	add r0,8h
	strh r0,[r1]
DownYND:
	bl 8034AF8h
	lsl r0,r0,18h
	cmp r0,0h
	bne DownYCD1
	mov r6,0h
	bl 80349DCh
	bl 8034AF8h
	lsl r0,r0,18h
	cmp r0,0h
	beq EndOfFctYCD
DownYCD1:
	bl FreeSpaceYCD
	cmp r0,0h
	beq EndOfFctYCD
	cmp r0,1h
	beq DownYCD4
	cmp r0,2h
	bne DownYCD2
	mov r0,r4
	bl 8030960h
	b EndOfFctYCD
DownYCD2:
	cmp r0,3h
	bne EndOfFctYCD
	ldrb r0,[r4,1Bh]
	cmp r0,2h
	bne DownYCD3
	ldr r1,=3002340h
	mov r0,0E3h
	lsl r0,r0,5h
	add r2,r1,r0
	mov r3,8h
	strb r3,[r2]
	bl 80714F0h
	ldr r3,=3002340h
	ldr r1,=8C4h
	add r2,r3,r1
	ldrh r0,[r4,10h]
	ldrh r2,[r2]
	sub r0,r0,r2
	sub r1,9Ch
	add r1,r3,r1
	strh r0,[r1]
	mov r0,3Bh
	bl 809C1C4h
DownYCD3:
	mov r0,r4
	bl 805CCD8h
	b EndOfFctYCD
	.pool
DownYCD4:
	cmp r6,0h
	beq DownYCD5
	ldr r0,=3007A48h
	ldr r0,[r0]
	ldr r2,=0EB6h
	add r1,r0,r2
	mov r3,0h
	ldsh r1,[r1,r3]
	add r1,r1,r6
	add r2,8h
	add r0,r0,r2
	mov r3,0h
	ldsh r0,[r0,r3]
	cmp r1,r0
	blt EndOfFctYCD
DownYCD5:
	ldr r0,=3002340h
	mov r1,8Ch
	lsl r1,r1,4h
	add r0,r0,r1
	ldrb r0,[r0]
	mov r1,1h
	and r0,r1
	cmp r0,0h
	bne EndOfFctYCD
	mov r0,r5
	mov r1,r4
	bl 805EC34h
EndOfFctYCD:
	pop r4-r6
	pop r0
	bx r0
	.pool

FreeSpaceFYA:
	ldrb r2,[r1,1Bh]
	cmp r2,1h
	bne YoshiNotMounted
	add r1,36h
	strb r0,[r1]
YoshiNotMounted:
	bx r14
	
FreeSpaceSYF:
	ldr r0,=1CB5h
	add r1,r3,r0
	ldrb r1,[r1]
	cmp r1,0h
	beq YoshiIsSliding
	sub r0,1h
	add r0,r3,r0
	ldrb r0,[r0]
	lsl r0,r0,18h
	asr r0,r0,18h
	cmp r0,0h
	bne YoshiIsSliding
	mov r0,1h
	b ReturnYoshiSlope
	.pool
YoshiIsSliding:
	mov r0,0h
ReturnYoshiSlope:
	bx r14
	
.org 0x805F67A	;Prevents Yoshi from falling through lakitu's cloud and correct Yoshi's position on top of skull platforms if the player also stands on it
	beq YoshiSolidSprite6

.org 0x805F688
	bge YoshiSolidSprite6

.org 0x805F694
	ldr r0,=3007A48h
	ldr r0,[r0]
	ldr r3,=0EC2h

.org 0x805F6AE
	beq YoshiSolidSprite6
	cmp r6,45h
	bne YoshiSolidSprite1
	ldrh r0,[r5,12h]
	sub r0,20h
	b YoshiSolidSprite4
YoshiSolidSprite1:
	cmp r6,61h
	bne YoshiSolidSprite2
	bl FreeSpaceYSP
	b YoshiSolidSprite4
	.pool
YoshiSolidSprite2:
	cmp r6,87h
	bne YoshiSolidSprite3
	bl FreeSpaceYLC
	b YoshiSolidSprite7
YoshiSolidSprite3:
	ldrh r0,[r5,12h]
	sub r0,1Fh
YoshiSolidSprite4:
	strh r0,[r4,12h]
	cmp r6,0B9h
	beq YoshiSolidSprite5
	cmp r6,0C8h
	beq YoshiSolidSprite5
	mov r0,r6
	sub r0,83h
	cmp r0,1h
	bhi YoshiSolidSprite7
YoshiSolidSprite5:
	mov r0,r5
	add r0,24h
	ldrb r0,[r0]
	cmp r0,7h
	bls YoshiSolidSprite7
	ldr r0,=0FFFE0000h
	str r0,[r4,0Ch]
YoshiSolidSprite6:
	mov r0,0h
	b YoshiSolidSprite9
	.pool
YoshiSolidSprite7:
	mov r1,12h
	ldsh r0,[r4,r1]
	lsl r0,r0,10h
	str r0,[r4,4h]
	mov r2,r5
	add r2,56h
	mov r0,0h
	ldsb r0,[r2,r0]
	ldrh r3,[r4,10h]
	add r0,r0,r3
	mov r1,0h
	strh r0,[r4,10h]
	mov r3,10h
	ldsh r0,[r4,r3]
	lsl r0,r0,10h
	str r0,[r4]
	strb r1,[r2]
	ldrb r0,[r4,1Bh]
	cmp r0,0h
	bne YoshiSolidSprite8
	str r0,[r4,8h]
YoshiSolidSprite8:
	ldr r0,=3007A48h
	ldr r1,[r0]
	ldr r0,=0F2Eh
	add r1,r1,r0
	ldrb r0,[r1]
	add r0,1h
	strb r0,[r1]
	mov r0,1h
YoshiSolidSprite9:
	pop r4-r6
	pop r1
	bx r1
	.pool
	
.org 0x805F800	;Fix yoshi runs on air when running on a line-guded checkered platform before falling downwards and fix yoshis position on top of line-guded platforms
	ldr r4,[r4]
	ldr r1,=0EC2h
	add r0,r4,r1

.org 0x805F810
	ldr r0,=0EB4h
	add r2,r4,r0
	ldrh r0,[r2]
	bl FreeSpaceYLP
	strh r0,[r2]
	ldr r0,=0EB6h
	add r1,r4,r0
	
.org 0x805F832
	sub r0,25h
	
.org 0x805F878
	.pool
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;Make the coin counter block in Donut Plains 1 triggerable with the cape
.org 0x806082C
	bl FreeSpaceBTC

;Fix Fuzzy death animation (FDA)
.org 0x806352A
	bl FreeSpaceFDA
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;Fix stem of scaling mushrooms is sometimes visible above the head of the mushroom (FMS)
.org 0x8063D1C
	ldr r0,[r4,0Ch]
	cmp r0,0h
	beq 8063D58h
	cmp r0,0h
	bge DownScalingMushrooms
	add r0,r2,1h
	lsl r0,r0,18h
	lsr r2,r0,18h
DownScalingMushrooms:
	bl FreeSpaceFMS
	cmp r0,0h
	beq 8063D58h
	ldr r1,=3002340h
	ldr r0,=811676Ah
	add r0,r2,r0
	ldr r3,=1D4Ah
	add r2,r1,r3
	ldrb r0,[r0]
	strb r0,[r2]
	ldr r0,=1C58h
	add r1,r1,r0
	ldr r2,[r1]
	ldrh r0,[r4,10h]
	strh r0,[r2,30h]
	ldr r1,[r1]
	ldrh r0,[r4,12h]
	add r0,1h
	strh r0,[r1,2Ch]

.org 0x8063D76
	.pool
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;Adjusts the spawn height of several sprites (2)
.org 0x8065632
	bl FreeSpaceASH
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;Gives Iggy Koopa his correct hair tile (FIH)
.org 0x806645E
	bl FreeSpaceFIH
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;others
.org 0x80691FC	;Fix a bug that causes Luigi to use Marios voice or vice versa when saying Bravo after collecting 5 Yoshi coins (1)
	add r4,r1,r3
	ldrb r0,[r4]
	
.org 0x806920C
	ldrb r0,[r4]
	cmp r0,5h
	bne 8069228h
	ldr r0,=1C70h
	add r0,r9
	ldr r1,=828h
	add r1,r9
	ldrh r0,[r0]
	strh r0,[r1]
	bl FreeSpaceFLB

.org 0x80692A8
	.pool

.org 0x8069C4C	;Fixes an issue that causes Mario/Luigi to fly without a cape and glide while riding a yoshi (1)
	bl FreeSpaceFWC
	
.org 0x8069DCC
	bl FreeSpaceFWC

.org 0x8069F14
	bl FreeSpaceFWC
	
.org 0x806A698
	bl FreeSpaceFWC
	
.org 0x806AF9C
	bl FreeSpaceFWC

.org 0x806AFB4	;Save Yoshicolor when entering castle/ghost house while riding a Yoshi
	beq DownOthers1
	bl 8070A94h
	b DownOthers1
	
.org 0x806AFD8
	ldr r4,=3002340h
	ldr r2,=1C58h
	add r0,r4,r2
	ldr r1,[r0]
	ldr r0,=114Eh
	add r1,r1,r0
	ldrb r0,[r1]
	add r0,1h
	strb r0,[r1]
	ldr r2,=886h
	add r1,r4,r2
	mov r0,1Fh
	strb r0,[r1]
	cmp r5,10h
	bls DownOthers2
	ldr r2,=3007A48h
	ldr r2,[r2]
	bl FreeSpaceGYC
DownOthers2:
	ldr r1,=1C5Ch
	add r0,r4,r1
	ldr r0,[r0]
	add r0,55h
	mov r1,1h
	strb r1,[r0]
DownOthers1:
	pop r4-r7
	pop r0
	bx r0
	.pool

.org 0x806B370	;Fixes an issue that causes Mario/Luigi to fly without a cape and glide while riding a yoshi (2)
	bl FreeSpaceFWC
;;;;;;;;

;Part 4 of Mario palette move (MPM)
.org 0x806B5A8
	bl FreeSpaceMPM4

.org 0x806B5B2
	bl FreeSpaceMPM4
	
.org 0x806BCE6
	ldrb r0,[r4,5h]
	bl FreeSpaceMPM5
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;Fix a bug that caues Mario/Luigi to sometimes glitch through slopes and reduce level end timer to prevent the player from jumping over the message box when doing a yump on a switch palace switch
.org 0x806C70E
	bl ReturnSlope
	
.org 0x806C764
	bl ReturnSlope
	
.org 0x806C79A
	bl ReturnSlope
	
.org 0x806C7A6
	bl ReturnSlope
	
.org 0x806C7FC
	bl ReturnSlope
	
.org 0x806C848
	bl ReturnSlope
	
.org 0x806C862
	bl ReturnSlope

;Part 2 of Fix 0-time glitch (F0T)
.org 0x806CA3A	;(Player enters a door)
	bl FreeSpaceF0T2
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

.org 0x806CE86
	b ReturnSlope
	
.org 0x806CF92
	b ReturnSlope

.org 0x806CFA2
	b DownSlope2
	
.org 0x806D030
	b ReturnSlope
	
.org 0x806D188
	b ReturnSlope

.org 0x806D19C
	ldr r0,=3007A48h

.org 0x806D1AA
	ldr r0,=3002340h
	ldr r4,=1D48h

.org 0x806D1B4
	ldr r0,=3007A48h
	
.org 0x806D1D0
	ldr r0,=3002340h
	ldr r3,=1C58h
	add r2,r0,r3
	ldr r0,[r2]
	ldr r4,=1154h
	add r1,r0,r4
	ldrb r0,[r1]
	cmp r0,0h
	beq DownSlope2
	mov r0,r13
	ldrb r1,[r1]
	sub r1,1h
	strb r1,[r0]
	mov r0,3h
	and r0,r1
	cmp r0,0h
	beq DownSlope1
	cmp r0,1h
	bhi DownSlope2
	ldr r1,[r2]
	add r1,30h
	ldrb r0,[r1]
	sub r0,10h
	strb r0,[r1]
DownSlope1:
	mov r1,r13
	mov r0,r13
	ldrb r0,[r0]
	lsr r0,r0,2h
	strb r0,[r1]
	ldr r4,=3002340h
	ldr r0,[r4,20h]
	mov r3,r0
	add r3,0D4h
	ldr r1,=8101AE8h
	mov r0,r13
	ldrb r0,[r0]
	add r0,r0,r1
	ldrb r2,[r3]
	ldrb r1,[r0]
	mov r0,r1
	and r0,r2
	cmp r0,0h
	bne DownSlope2
	mov r0,r2
	orr r0,r1
	strb r0,[r3]
	ldr r0,[r4,20h]
	ldr r5,=119h
	add r1,r0,r5
	mov r0,1h
	strb r0,[r1]
	mov r0,r13
	ldr r2,=1D49h
	add r1,r4,r2
	ldrb r0,[r0]
	strb r0,[r1]
	bl 80720B8h
	ldr r3,=1C70h
	add r0,r4,r3
	ldr r5,=828h
	add r1,r4,r5
	ldrh r0,[r0]
	strh r0,[r1]
	mov r0,83h
	bl 809C1C4h
	mov r0,0Bh
	bl 809BF40h
	ldr r0,[r4,20h]
	add r0,0FCh
	mov r1,0FFh
	strh r1,[r0]
	ldr r1,=1C5Ch
	add r0,r4,r1
	ldr r0,[r0]
	add r0,5Ch
	mov r1,1h
	strb r1,[r0]
DownSlope2:
	ldr r3,=3002340h
	ldr r5,=1C6Dh
	add r0,r3,r5
	ldrb r0,[r0]
	lsl r0,r0,18h
	asr r0,r0,18h
	cmp r0,0h
	bge DownSlope3
	mov r1,r13
	add r1,1h
	ldrb r1,[r1]
	bl FreeSpaceSGF
	cmp r0,0h
	bne ReturnSlope
DownSlope3:
	ldr r1,=3002340h
	ldr r3,=1CB6h
	add r2,r1,r3
	ldrb r0,[r2]
	add r0,1h
	strb r0,[r2]
	ldr r4,=1C94h
	add r2,r1,r4
	ldr r5,=1C8Ah
	add r0,r1,r5
	ldrb r0,[r0] 
	lsl r0,r0,8h
	sub r3,2Bh
	add r1,r1,r3
	ldrb r1,[r1]
	orr r1,r0
	ldrh r0,[r2]
	sub r0,r0,r1
	strh r0,[r2]
	mov r0,r13
	add r0,1h
	ldrb r0,[r0]
	bl 806D43Ch
ReturnSlope:
	add sp,4h
	pop r4-r7
	pop r0
	bx r0
.pool
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;Reduces the death boundary below ground to prevent swimming or flying below blocks (FBB)
.org 0x806DDF2
	add r4,r0,r1
	ldr r0,[r4]

.org 0x806DE14
	ldr r3,=0FF80h
	add r2,r0,r3

.org 0x806DE20
	mov r1,0h
	ldsh r1,[r3,r1]

.org 0x806DE30
	bl FreeSpaceFBB
	sub r1,r1,r3
	cmp r1,0h
	blt 806DE78h
	bl 80714F0h
	ldr r0,[r4]
	
.org 0x806DE64
	.pool
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;Part of MoonRespawn, makes hidden 1ups respawn when reentering the level (H1RS)
.org 0x806E382
	bl FreeSpaceH1RS
	lsl r0,r0,18h
	lsr r3,r0,18h
	ldr r0,[r4,20h]
	mov r1,r13
	ldrb r1,[r1]
	ldr r2,=11Fh
	add r0,r0,r2
	add r0,r0,r1
	ldrb r1,[r0]
	orr r1,r3
	strb r1,[r0]
	b 806E3BAh
	.halfword 0x0000
	
.org 0x806E3AC
	.pool
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
	
.org 0x806E430	;Put a mushroom in item stock if touching a checkpoint flag while big and item stock empty
	bl FreeSpaceDMI
	
.org 0x806E548	;Gives the Player 100p when collecting a coin (1)
	ldr r0,=3002340h
	ldr r1,=1D03h

.org 0x806E55A
	bls DownGiveCoin
	
.org 0x806E560
	ldr r0,=3002340h
	ldr r2,=1C58h

.org 0x806E570
	ldr r3,=3002340h
	mov r9,r3
	ldr r5,=1C90h

.org 0x806E57C
	ldr r4,=1C94h
	add r4,r9
	ldrh r6,[r4]
	ldr r7,=1C58h

.org 0x806E59E
	ldr r2,=1153h

.org 0x806E5AA	;Fix a bug that causes Luigi to use Marios voice or vice versa when saying Bravo after collecting 5 Yoshi coins (2)
	add r4,r1,r2
	ldrb r0,[r4]

.org 0x806E5B2
	ldr r3,=11B1h
	
.org 0x806E5BA
	ldrb r0,[r4]
	cmp r0,5h
	bne 806E5D6h
	ldr r0,=1C70h
	add r0,r9
	ldr r1,=828h
	add r1,r9
	ldrh r0,[r0]
	strh r0,[r1]
	bl FreeSpaceFLB
	
.org 0x806E5D6
	ldr r4,=3002340h
	ldr r1,=1C70h
	add r0,r4,r1
	ldr r2,=828h

.org 0x806E5F0	;Gives the Player 100p when collecting a coin (2)
	mov r0,18h
	b DownRemoveCoinTile
	.pool
	.word 0x00000000
DownGiveCoin:
	ldr r4,=3002340h
	bl FreeSpaceGHP
	ldr r1,=1C70h
	add r0,r4,r1
	mov r2,0h
	ldsh r0,[r0,r2]
	bl 803BBA0h
	mov r0,1h
DownRemoveCoinTile:
	ldr r3,=1D4Ah
	add r4,r4,r3
	
.org 0x806E64C
	.pool
;;;;;;;

;Part 2 of Fix 0-time glitch (F0T)
.org 0x806E814	;(Player enters a pipe)
	bl FreeSpaceF0T3
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;Reset ducking flag, terminate gliding and reset spin flag when climbing
.org 0x806E920
	ldr r1,=1C61h
	add r3,r0,r1
	bl FreeSpaceRDF
	
.org 0x806E994
	.pool
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;Part 2 of Yoshi Coins Cutscene (YCC)
.org 0x8070B08
	ldr r3,=3002340h
	ldr r1,=1C58h
	add r0,r3,r1
	ldr r0,[r0]
	ldr r1,=11B1h
	add r0,r0,r1
	ldrb r0,[r0]
	cmp r0,0h
	beq DownYCC2
	ldr r2,[r3,20h]
	mov r0,r2
	add r0,0A0h
	ldrh r1,[r0]
	add r0,r2,6h
	add r0,r0,r1
	ldrb r0,[r0]
	mov r1,20h
	and r0,r1
	cmp r0,0h
	bne DownYCC1
	mov r0,r2
	add r0,0D6h
	ldrb r1,[r0]
	cmp r1,44h
	beq DownYCC1
	ldrb r1,[r0]
	add r1,1h
	strb r1,[r0]
DownYCC1:
	ldr r0,=3002340h
	ldr r0,[r0,20h]
	mov r1,r0
	add r1,0A0h
	ldrh r1,[r1]
	add r0,6h
	add r0,r0,r1
	ldrb r1,[r0]
	mov r2,20h
	orr r1,r2
	strb r1,[r0]
DownYCC2:
	bx r14
	.pool

FreeSpaceSPR:
	ldr r0,[r5,20h]
	ldr r1,=111h
	add r0,r0,r1
	mov r2,2h
	strb r2,[r0]
	bx r14
	.pool
	
FreeSpaceCYC1:
	ldr r0,[r6,20h]
	add r0,0D6h
	ldrb r0,[r0]
	cmp r0,44h
	bne DownCYC1
	add r3,8h
	add r1,r6,r3
	mov r0,1h
	strb r0,[r1]
DownCYC1:
	bx r14
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;Fix bottom part of the screen gets garbled when crossing the goal while beeing to high on the screen (FVM)
.org 0x8070C50
	ldr r2,=3002340h
	ldr r3,=1C5Ch
	
.org 0x8070C60
	bl FreeSpaceFVM
	ldr r0,=1C65h
	add r1,r2,r0
	mov r0,1h
	strb r0,[r1]
	ldr r3,=854h
	add r1,r2,r3
	mov r0,10h
	strh r0,[r1]
	ldr r1,=1C61h
	add r0,r2,r1
	ldrb r0,[r0]
	cmp r0,0h
	beq DownVictoryMarch1
	ldr r0,=3007A48h
	ldr r0,[r0]
	ldr r3,=6C4h
	add r0,r0,r3
	ldrb r0,[r0]
	cmp r0,0h
	beq DownVictoryMarch1
	add r1,3h
	add r0,r2,r1
	ldrb r0,[r0]
	cmp r0,0h
	bne DownVictoryMarch2
DownVictoryMarch1:
	ldr r1,=856h
	add r0,r2,r1
	ldrh r0,[r0]
	cmp r0,1h
	bne 8070D44h
DownVictoryMarch2:
	ldr r0,=3007A48h
	ldr r0,[r0]
	ldr r3,=6C4h
	add r0,r0,r3
	ldrb r0,[r0]
	cmp r0,2h
	bne 8070D04h
	ldr r0,[r2,20h]
	add r0,0DCh
	ldrb r0,[r0]
	cmp r0,0h
	bne 8070CF0h
	ldr r0,=1C69h
	add r1,r2,r0
	mov r0,6h
	strb r0,[r1]
	ldr r3,=1C68h
	add r1,r2,r3
	b 8070D1Ch
	.pool
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;Fix Mario gets pushed inside the wall in roy boss fight (FRW)
.org 0x807163E
	ldr r0,=3007A48h
	ldr r4,=300302Ch

.org 0x8071648
	ldr r0,=0FFFFF314h
	
.org 0x807165E
	ldr r1,=0FD7h
	add r0,r4,r1
	ldrb r6,[r0]
	ldr r2,=0F81h

.org 0x8071670
	ldr r7,=0FA8h
	add r3,r4,r7
	ldr r1,=811A440h

.org 0x807168E
	ldr r1,=0F84h
	add r0,r4,r1
	ldr r2,=0FFFFFB3Ch

.org 0x807169A
	ldr r1,=828h

.org 0x80716A4
	ldr r1,=811A440h

.org 0x80716B2
	bne DownFRW4
	ldr r0,=3007A48h
	ldr r0,[r0]
	mov r2,0A5h
	lsl r2,r2,4h
	add r7,r0,r2
	ldrb r0,[r7,1Ah]
	cmp r0,29h
	bne DownFRW4
	mov r0,r7
	add r0,37h
	ldrb r3,[r0]
	add r3,1h
	ldr r5,=3002340h
	ldr r4,=1C90h
	add r0,r5,r4
	ldrh r1,[r0]
	mov r6,0h
	ldsh r0,[r0,r6]
	cmp r3,r0
	bgt DownFRW1
	mov r2,0h
	b DownFRW2
	.pool
DownFRW1:
	add r0,r5,r4
	ldrh r3,[r0]
	add r3,0Fh
	mov r0,r7
	add r0,21h
	ldrb r1,[r0]
	mov r2,1h
DownFRW2:
	lsl r0,r3,10h
	asr r0,r0,10h
	lsl r1,r1,10h
	asr r1,r1,10h
	sub r3,r1,r0
	cmp r3,1h
	ble DownFRW3
	sub r3,1h
	bl FreeSpaceFRW
DownFRW3:
	bl 8071918h
DownFRW4:
	b 8071804h
	.word 0x00000000
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;Part 3 of ChangeYoshiCoins (CYC)
.org 0x8072A38
	add r2,r4,r3
	ldrb r0,[r2]
	
.org 0x8072A50
	bl FreeSpaceCYC2
	ldr r0,=886h
	add r1,r4,r0
	mov r0,5h
	strb r0,[r1]
	ldr r2,=0CE8h
	add r1,r4,r2
	mov r0,99h
	strb r0,[r1]
	ldr r3,=83Eh
	add r1,r4,r3
	
.org 0x8072B44
	.pool
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;Part 2 of Prevent 1ups from beeing omited when exiting a level earlier than expected (ELO)
.org 0x807C6E4
	bl FreeSpaceELO2
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;Fix Music when not riding yoshi in switch palaces and bonus rooms (FYM)
;Also contains parts of Save Prompt (SPR);;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;Also contains part of level default value table expansion (LDT);;;;;;;;
.org 0x809BF50
	beq SkipMethodFYM1

.org 0x809BF6A
	bne SkipMethodFYM1
	
.org 0x809BF72
	bne DownFYM1
	lsr r1,r1,1h
DownFYM1:
	mov r2,1h
	mov r0,r10
	ldr r0,[r0,20h]
	add r0,0E2h
	bl FreeSpaceFYM1
SkipMethodFYM1:
	pop r4,r5
	pop r0
	bx r0

.org 0x809BFD4
	blt SkipMethodFYM2

.org 0x809BFDE
	mov r0,0C0h
	lsl r0,r0,3h
	and r1,r0
	cmp r1,0h
	beq SkipMethodFYM2
	cmp r1,r0
	beq SkipMethodFYM2
	mov r2,0h
	cmp r4,0h
	bne DownFYM2
	mov r2,1h
DownFYM2:
	mov r0,13h
	bl FreeSpaceFYM2
SkipMethodFYM2:
	pop r4
	pop r0
	bx r0

.org 0x80D5CA8	;(LDT)
	.word FreeSpaceLDT

.org 0x80FE25C	;(SPR)
	.byte 0x58, 0x59, 0x5D, 0x77, 0x79, 0x7E, 0xC2, 0xC3
	
.org 0x8102F28	;(SPR)
	.byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
	
.org 0x81088E8	;(DSL)
	.word FreeSpaceDSL+1

.org 0x8109B50
	.byte 0x00, 0x00

.org 0x8109B58
	.word 0x00000000
	
.org 0x810AC04
	.halfword 0x0000, 0x0000
	.halfword 0x0000, 0x0000
	.halfword 0x0000, 0x0000

.org 0x810AC1C
	.word FreeSpaceSSI1

.org 0x81B3F19
	.byte 0x05
	
.org 0x81B3F39
	.byte 0x04
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;