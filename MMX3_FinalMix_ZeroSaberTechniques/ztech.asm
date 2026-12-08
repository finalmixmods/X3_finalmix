; ==== Zero's saber techniques with X's weapons (the game played as Zero in SABER style; 0.32) ====
; With ZERO STYLE: SABER (!ZStyle = $A5), a Y press (not a charged shot's release) with a weapon picked does
; its technique instead of the weapon's shot (ZtDef, by weapon):
;  - moves with their own frames (ztech_gfx.asm): Zero goes into his air slash state ($5E), and ZtAnim plays
;    the move's steps on him and on his saber, moves him, and ends it:
;      Triad Thunder: rising uppercut, turning (ground)
;      Spinning Blade: spinning slash, rising (ground or air)
;      Frost Shield: diving stab, straight down to the ground (air)
;      Tornado Fang: dashing slash along the ground (ground)
;  - elemental slashes: the weapon's shot, and with it Zero's ground slash ($5C; ZtWpnG keeps it going):
;      Acid Burst, Parasitic Bomb, Gravity Well (ground)
;  - Ray Splasher: a triple slash (Zero's ground slash, three times; ZtWpnG)
; A charged shot's release still fires the weapon's charged shot. Each costs 2 units of the weapon's energy
; (1 here, 1 as the saber comes out; an elemental slash: 1 here and its shot's own).
; (the player block: $02 state, $0F step flags, $11 bit 6 facing right, $13 step time, $17 frame, $1A run
; speed, $1C rise speed, $31 graphics' list, $33 weapon * 2, $37/$3B held/new presses' high byte (B $80,
; Y $40), $59 charge, $5E collision (bit 2: on the ground), $B6 Zero; the weapon's energy at $1FBA + $33)
!ZtT      = $7EF7EA         ; byte: frames into the move (0: its first)
!ZtStep   = $7EF7EC         ; byte: the move's step (its offset in the step list)
!ZtStT    = $7EF7ED         ; byte: frames left in the step
!RadarReq = $7EF7F8         ; byte: $A5 = the helmet's radar asked for on the sub-screen (RadarMenu), until it runs
!ZtPauseM = $7EF7F6         ; byte: the weapons' owned flags before the sub-screen (bit 0 Acid Burst ... bit 7 Tornado Fang)
!ZtPauseF = $7EF7F7         ; byte: $A5 = the sub-screen shows a SABER style rush's weapons (ZtPauseOn)
!ZtOn     = $7EF7EE         ; byte: the move being done: its weapon (1-8); +$80 an elemental slash
!ZtDeep   = $7EF7EF         ; byte: 1 = the move started from running or dashing (their handler is left too)
!ZtPtr    = $7EF7F0         ; word: the move's step list
!ZtCost   = 1

pushpc
org $04A407                 ; the ground shot: was STA $0000 : LDA #$20
    JSL ZtShot
    NOP
org $04A32F                 ; the air shot: was STA $0000 : LDA #$20
    JSL ZtShotAir
    NOP
org $049B70                 ; the air slash landing: was LDA $5E : BIT #$04
    JSL ZtLand
org $049BAC                 ; the air slash rising: was LDA $37 : BIT #$80 (B held: keep rising)
    JSL ZtHold
org $049BEE                 ; the air slash with a weapon picked ends at once: was LDA $33 : BEQ $9BF9
    JSL ZtWpn
org $049545                 ; the ground slash with a weapon picked ends at once: was LDA $33 : BEQ $9550
    JSL ZtWpnG
org $018D9D                 ; the saber follows its owner: was LDA $0005,x : STA $05 (M/X 16-bit)
    JSL ZtSabX
    NOP
org $04CEE3                 ; a hit's damage, by the hitter's type: was LDA $000A,x : AND #$00FF (M 16-bit, DB $06)
    JSL ZtDmgType
    NOP #2
org $048244                 ; after the player's state code, each frame: was LDA #$29 : TRB $AC
    JSL ZtTick
org $04B012                 ; the weapon switch (L $04:B012, R $04:B03E), a weapon to stop on: was
    JSL ZtRushOwn           ; LDX $33 : BIT $1FBA,x (then BVS/BVC: V = owned)
    NOP
org $04B03E
    JSL ZtRushOwn
    NOP
org $00D131                 ; the sub-screen opens: its weapon list (first drawn here) goes by the owned flags:
    JSL ZtPauseOn           ; in a SABER style rush all eight shown, until it closes (ZtPauseOff, zrush.asm's
    NOP                     ; ZSubWpn). Was LDA $0A0B : DEC : DEC
org $03920D                 ; the weapon bar (HUD): a full weapon capped at 28 ($5C: owned, 28), and the bar's
    JSL ZtBarCap            ; redraw flag cleared with "owned" set: in a SABER style rush the owned flag (the
    NOP                     ; rush's "beaten") is kept as it was (ZtBarCap, ZtBarOwn). Was LDA #$5C : STA $1FBA,y
org $039258                 ; was AND #$7F : ORA #$40 : STA $1FBA,y
    JSL ZtBarOwn
    NOP
    NOP
    NOP
org $04A590                 ; a weapon's energy written back (used: $04:A590, $04:A5C4; refilled: $01:D65C,
    JSL ZtNrgOwn            ; $01:D5D3 with Y) with its owned and redraw flags set: in a SABER style rush the
    NOP                     ; owned flag is kept as it was. Was ORA #$C000 : STA $1FB9,x (M 16-bit)
    NOP
org $04A5C4
    JSL ZtNrgOwn
    NOP
    NOP
org $01D65C
    JSL ZtNrgOwn
    NOP
    NOP
org $01D5D3                 ; was ORA #$C000 : STA $1FB9,y
    JSL ZtNrgOwnY
    NOP
    NOP
org $018DFD                 ; the saber's hit area: was CLC : ADC $0000 : STA $20 (the area's table + area * 4)
    JSL ZtBox
    NOP #2
pullpc

pushpc
org $86FD60                 ; (the hit areas are read from bank $06)
; the moves' own hit areas (8 and up): x, y (from him, as facing left), half width, half height
ZtBoxes:
    db 0, 28, 14, 38            ; 8: the diving stab, down to its long icicle's tip (65 px below him)
    db 0, -6, 26, 26            ; 9: the spinning slash, all around him
    db -14, -30, 22, 20         ; 10: the uppercut's arc, up and in front
    db -26, 8, 26, 12           ; 11: the dashing slash, low and far in front
    db 0, -10, 20, 20           ; 12: the thrown saber's tight ring
    db 0, 6, 52, 22             ; 13: the ground stab's shockwave, low on both sides
    db 0, -4, 57, 58            ; 14: the cyclone: the whole circle its arcs sweep (1.4 times the spin's, saber
                                ;     frames 38-41), out to their tips: 58 in front, 57 behind, 60 up, 51 down
; the moves (ZtDef) and their steps (ZtSteps), read with long addresses
ZtDef:
    db $01, $42 : dw $0000, $0000, ZtThrow  ; Acid Burst: the saber thrown, spinning out and back (ZtSabX)
    db $03, $12 : dw $0000, $0300, ZtCyc    ; Parasitic Bomb: a spinning cyclone along the ground (or the air, at his height)
    db $01, $09 : dw $0740, $0000, ZtRyu    ; Triad Thunder: the uppercut
    db $03, $09 : dw $0600, $0000, ZtSpin   ; Spinning Blade: the rising spin
    db $04, $00 : dw $0000, $0000, 0        ; Ray Splasher: three ground slashes
    db $01, $42 : dw $0000, $0000, ZtStab   ; Gravity Well: the saber raised, then stabbed into the ground
    db $02, $04 : dw $F900, $0000, ZtDown   ; Frost Shield: the diving stab (in the air)
    db $03, $12 : dw $0000, $0480, ZtDash   ; Tornado Fang: the dashing slash (in the air too, at his height)
ZtSteps:
ZtRyu:                      ; the uppercut (frames 21-27, the saber's 14-20)
    db 3, 21, 14, 4,  3, 22, 15, 3,  3, 23, 16, 10,  3, 24, 17, 10,  3, 25, 18, 10,  5, 26, 19, 2,  1, 27, 20, 2,  $FF
ZtDash:                     ; the dashing slash (28-31, 21-24)
    db 3, 28, 21, 11,  3, 29, 22, 11,  4, 30, 23, 11,  6, 31, 24, 3,  $FD
ZtDown:                     ; the diving stab (32-35, 25-28): it ends as he lands
    db 2, 32, 25, 8,  2, 33, 26, 8,  2, 34, 27, 8,  $FE, 4
ZtSpin:                     ; the spinning slash (36-39, 29-32)
    db 2, 36, 29, 9,  2, 37, 30, 9,  2, 38, 31, 9,  2, 39, 32, 9,  $FE, 0
ZtThrow:                    ; the saber throw: Zero's wind-up (21), then his lunge (22) while it spins out and back
    db 3, 21, 34, 12            ; (34-37: the spin's arcs pulled into a tight ring, ztech_gfx.asm)
    db 2, 22, 34, 12,  2, 22, 35, 12,  2, 22, 36, 12,  2, 22, 37, 12
    db 2, 22, 34, 12,  2, 22, 35, 12,  2, 22, 36, 12,  2, 22, 37, 12
    db 2, 22, 34, 12,  2, 22, 35, 12,  2, 22, 36, 12,  2, 22, 37, 12
    db 2, 22, 34, 12,  2, 22, 35, 12,  2, 22, 36, 12,  2, 22, 37, 12
    db 4, 21, 34, 12,  $FD
ZtStab:                     ; the ground stab: raised (26, 19), plunged (35, 26), kneeling with it in the ground (40-41, 28 and 33)
    db 4, 26, 19, 2,  2, 35, 26, 8,  3, 40, 28, 13,  16, 41, 33, 13,  4, 41, 33, 0,  $FD
ZtCyc:                      ; the cyclone: the spin three times round, along the ground, its arcs bigger (38-41)
    db 2, 36, 38, 14,  2, 37, 39, 14,  2, 38, 40, 14,  2, 39, 41, 14
    db 2, 36, 38, 14,  2, 37, 39, 14,  2, 38, 40, 14,  2, 39, 41, 14
    db 2, 36, 38, 14,  2, 37, 39, 14,  2, 38, 40, 14,  2, 39, 41, 14,  $FD

assert pc() <= $86FF70
pullpc

pushpc
org $B6FA00
; C set: SABER style Zero with a weapon that has a move; X (8-bit) = its ZtDef offset + 8. M/X 8-bit
ZtHas:
    LDA.l !ZStyle
    CMP #$A5
    BNE .no
    LDA.l !InP2Upd          ; (player 2's update runs in player 1's block: his Zero plays as before)
    BNE .no
    LDA $B6
    BEQ .no
    LDA $33
    BEQ .no
    CMP #$11
    BCS .no
    ASL                     ; (weapon * 2) * 4: 8 bytes each
    ASL
    TAX
    LDA.l ZtDef-8,x
    BEQ .no
    SEC
    RTS
.no:
    CLC
    RTS

; C set: doing a move with its own frames now (in the air slash, the move of the weapon picked); X as ZtHas
ZtNow:
    LDA $02
    CMP #$5E
    BNE .no
    JSR ZtHas
    BCC .no
    LDA $33
    LSR
    CMP.l !ZtOn
    BNE .no
    SEC
    RTS
.no:
    CLC
    RTS

; the shot routines' start: a move instead, or the shot (A: the shot's charge)
ZtShot:
    STA $0000
    LDA #$00
    STA.l !ZtDeep
    JSR ZtHas
    BCC .no
.gnd:
    LDA.l ZtDef-8,x
    AND #$05                ; (1: on the ground, 4: an elemental slash)
    BEQ .no
    JSR ZtCan
    BCC .no
    LDA.l ZtDef-8,x
    BIT #$04
    BEQ +
    JMP ZtSlash
+:
    JMP ZtStart
.no:
    JMP ZtGate
ZtShotAir:
    STA $0000
    LDA #$00
    STA.l !ZtDeep
    JSR ZtHas
    BCC .no
    LDA $5E                 ; (on the ground: running, dashing: as the ground shot)
    BIT #$04
    BEQ +
    REP #$20                ; (called straight from the run or dash handler ($04:840D, $04:8A6C): the
    LDA $04,s               ; move leaves that handler too, or it would set him running or falling again)
    CMP #$840F
    BEQ ++
    CMP #$8A6E
    BNE +++
++:
    SEP #$20
    LDA #$01
    STA.l !ZtDeep
+++:
    SEP #$20
    JMP ZtShot_gnd
+:
    LDA.l ZtDef-8,x
    BIT #$02                ; (2: in the air)
    BEQ .no
    LDA $33                 ; (Tornado Fang (bit 1) and Parasitic Bomb (bit 2): once a jump)
    CMP #$10
    BNE +
    LDA.l !ZtLim
    BIT #$02
    BNE .no
+:
    LDA $33
    CMP #$04
    BNE +
    LDA.l !ZtLim
    BIT #$04
    BNE .no
+:
    LDA $02                 ; (jumping or falling)
    CMP #$06
    BEQ +
    CMP #$08
    BNE .no
+:
    JSR ZtCan
    BCC .no
    REP #$20                ; (called straight from the jump or fall handler ($04:848B, $04:8514): the move
    LDA $04,s               ; leaves that handler too, or its jump cut or landing would end the move at once)
    CMP #$848D
    BEQ +
    CMP #$8516
    BNE ++
+:
    SEP #$20
    LDA #$01
    STA.l !ZtDeep
++:
    SEP #$20
    JMP ZtStart
.no:
    JMP ZtGate

; no move: SABER style fires a weapon only let go at full charge ($59 = 4, set at $04:ADBF); a part charge
; or a tap fires nothing
; (out through the shot routine's own end, $04:A4C5: the charge cleared)
ZtGate:
    JSR ZtHas
    BCC .fire
    LDA $59                 ; (4: let go at full charge; 2 and 8 are the charge's earlier stages)
    CMP #$04
    BEQ .fire
    PLA
    PLA
    PLA
    JML $84A4C5
.fire:
    LDA #$20
    RTL

; C set: a new Y press (not a charge's release), and the energy for it (then taken)
ZtCan:
    LDA $3B
    BIT #$40
    BEQ .no
    LDA $59
    BNE .no
    PHX
    LDX $33
    LDA $1FBA,x
    AND #$3F
    CMP #!ZtCost+1
    BCC .no2
    LDA $1FBA,x
    SEC
    SBC #!ZtCost
    STA $1FBA,x
    PLX
    SEC
    RTS
.no2:
    PLX
.no:
    CLC
    RTS

; Ray Splasher's slash: Zero's ground slash (three of them: ZtWpnG)
ZtSlash:
    LDA #$00
    STA.l !ZtT
    LDA $33
    LSR
    ORA #$80
    STA.l !ZtOn
    PLA                     ; out of the shot routine
    PLA
    PLA
    LDA.l !ZtDeep
    BEQ +
    PLA
    PLA
+:
    JML $84A881

; a move with its own frames: the air slash, moved and drawn by ZtAnim
ZtStart:
    LDA $33
    LSR
    STA.l !ZtOn
    LDA #$00
    STA.l !ZtT
    LDA #$FC                ; (before the first step)
    STA.l !ZtStep
    LDA #$01
    STA.l !ZtStT
    LDA.l !ZtLim            ; once a jump: Spinning Blade's lift (bit 0; after it, bit 7: a spin without it),
    AND #$7F                ; Tornado Fang's dash in the air (bit 1); ZtTick clears them on the ground
    STA.l !ZtLim
    LDA.l !ZtOn
    CMP #$04
    BNE ++
    LDA.l !ZtLim
    BIT #$01
    BEQ +
    ORA #$80
+:
    ORA #$01
    STA.l !ZtLim
    BRA +++
++:
    LDY #$02                ; (Tornado Fang's bit; Parasitic Bomb's 4)
    CMP #$08
    BEQ +
    LDY #$04
    CMP #$02
    BNE +++
+:
    LDA $5E
    BIT #$04
    BNE +++
    TYA
    ORA.l !ZtLim
    STA.l !ZtLim
+++:
    LDA $11                 ; (the way he faces: kept through the throw and the stab, ZtTick)
    AND #$40
    STA.l !ZtFace
    LDA #$04
    TRB $5E                 ; (off the ground from here: the slash's own landing check)
    LDA.l !ZtLim
    BPL +
    REP #$20
    LDA #$0000
    BRA ++
+:
    REP #$20
    LDA.l ZtDef-8+2,x       ; its first rise speed
++:
    STA $1C
    STZ $1A
    SEP #$20
    PLA                     ; out of the shot routine: the air slash, then back to the state's code
    PLA
    PLA
    LDA.l !ZtDeep
    BEQ +
    PLA
    PLA
+:
    JML $84A896

; the air slash's landing check: some moves go on along the ground
ZtLand:
    JSR ZtNow
    BCC +
    LDA.l ZtDef-8+1,x
    BIT #$02
    BEQ +
    LDA #$00
    BIT #$04
    RTL
+:
    LDA $5E
    BIT #$04
    RTL

; rising: some moves keep rising without B held
ZtHold:
    JSR ZtNow
    BCC +
    LDA.l ZtDef-8+1,x
    BIT #$01
    BEQ +
    LDA #$80
    BIT #$80
    RTL
+:
    LDA $37
    BIT #$80
    RTL

; the air slash's weapon check: A = $12 goes on (as with the buster), else it ends ($04:A75B)
ZtWpn:
    JSR ZtNow
    BCS .move
    LDA $33
    BNE +
    LDA #$12
+:
    RTL
.move:
    JSR ZtAnim
    BCS +
    LDA #$12
    RTL
+:
    LDA #$06
    RTL

; the ground slash's weapon check: an elemental slash goes on, its shot fired once
ZtWpnG:
    JSR ZtHas
    BCC .plain
    LDA $33
    LSR
    ORA #$80
    CMP.l !ZtOn
    BNE .plain
    CMP #$85                ; Ray Splasher: the slash starts over twice (a triple slash)
    BNE +
    LDA.l !ZtT
    INC
    STA.l !ZtT
    CMP #18
    BEQ ++
    CMP #36
    BNE +
++:
    STZ $03
+:
    LDA #$12
    RTL
.plain:
    LDA $33
    BNE +
    LDA #$12
+:
    RTL

; (each frame of a move, before the saber's start check at $04:9BF9; D = Zero, M/X 8-bit; X as ZtHas)
; C set: it's over. Its steps (ZtDef+6): frames, Zero's frame, the saber's frame, its hit area (the air slash's,
; $06:B84B: 2 up, 3 level, 4 low in front, 5 around him; ours, ZtBoxes: 8 and up); $FF stays on the last, $FE n goes back to step n, $FD ends.
ZtAnim:
    LDA.l !ZtT
    BNE .on
    LDA #$40                ; the first frame: the saber comes out now (the step's event flag)
    STA $0F
    LDA #$01
    STA.l !ZtT
    CLC
    RTS
.on:
    INC
    BEQ +
    STA.l !ZtT
+:
    JSR ZtWave
    LDA.l ZtDef-8+1,x       ; flags: 4 a steady fall speed (ZtDef+2, after a 4-frame hang), 8 over at the top
    BIT #$04                ; of the rise, $10 his height kept (an air dash), $40 no left or right
    BEQ +
    REP #$20
    LDA.l !ZtT
    AND #$00FF
    CMP #$0005
    LDA #$0000
    BCC ++
    LDA.l ZtDef-8+2,x
++:
    STA $1C
    SEP #$20
+:
    LDA.l ZtDef-8+1,x
    BIT #$10
    BEQ +
    STZ $1C
    STZ $1D
+:
    LDA.l !ZtLim            ; (a spin without its lift: on till he lands)
    BMI +
    LDA.l ZtDef-8+1,x
    BIT #$08
    BEQ +
    LDA $1D
    BMI .over1
    REP #$20
    LDA $1C
    CMP #$0100
    SEP #$20
    BCS +
.over1:
    JMP .over
+:
    REP #$20                ; its run speed (ZtDef+4), the way he faces
    LDA.l ZtDef-8+4,x
    BNE .run
    LDA.l ZtDef-8+1,x       ; (none: flag $40 holds him where he is, no left or right)
    BIT #$0040
    BEQ ++
    STZ $1A
    BRA ++
.run:
    BIT $10                 ; ($11 bit 6: facing right)
    BVS +
    EOR #$FFFF
    INC
+:
    STA $1A
++:
    LDA.l ZtDef-8+6,x       ; its steps
    STA.l !ZtPtr
    SEP #$20
    LDA.l !ZtStT
    DEC
    STA.l !ZtStT
    BNE .show
    LDA.l !ZtStep           ; the next step
    CLC
    ADC #$04
.step:
    STA.l !ZtStep
    REP #$30
    AND #$00FF
    CLC
    ADC.l !ZtPtr
    TAX
    SEP #$20
    LDA.l ZtSteps&$FF0000,x
    CMP #$FD
    BEQ .over
    CMP #$FE
    BNE +
    LDA.l (ZtSteps&$FF0000)+1,x
    SEP #$10
    BRA .step
+:
    CMP #$FF
    BNE +
    LDA.l !ZtStep           ; (stay on the last)
    SEC
    SBC #$04
    STA.l !ZtStep
    LDA #$01
+:
    STA.l !ZtStT
.show:
    REP #$30
    LDA.l !ZtStep
    AND #$00FF
    CLC
    ADC.l !ZtPtr
    TAX
    SEP #$20
    JMP ZtDraw
.over:
    SEP #$30
    SEC
    RTS

; (X 16-bit = the step's address in ZtSteps' bank, M 8-bit) Zero's frame, then the saber's and its hit area
ZtDraw:
    STZ $0F
    LDA #$7F
    STA $13
    REP #$20
    LDA #ZtDmaB             ; (the moves' graphics: ztech_gfx.asm)
    STA $31
    SEP #$20
    LDA.l (ZtSteps&$FF0000)+1,x
    JSR ZtFrame
    PHD
    PHX
    REP #$30
    LDY #$10D8              ; his saber (type 2, running)
-:
    LDA $0000,y
    AND #$00FF
    BEQ +
    LDA $000A,y
    AND #$00FF
    CMP #$0002
    BNE +
    LDA $0001,y
    AND #$00FF
    CMP #$0002
    BEQ .saber
+:
    TYA
    CLC
    ADC #$0040
    TAY
    CPY #$1318
    BCC -
    PLX
    PLD
    SEP #$30
    CLC
    RTS
.saber:
    TYA
    TCD
    PLX
    LDA #ZtDmaS
    STA $31
    SEP #$20
    LDA.l (ZtSteps&$FF0000)+2,x
    JSR ZtFrame
    LDA #$02                ; (it goes on while this keeps it; then its last step, and it's gone)
    STA $13
    LDA.l (ZtSteps&$FF0000)+3,x
    STA $0F
    REP #$20
    LDA #$D500              ; (its step before the last: once let go, it ends as its swing ends)
    STA $14
    PLD
    SEP #$30
    CLC
    RTS

; (the saber's update, M 16-bit; A = its table, $0000 = area * 4) $20 = its hit area: the moves' own from 8
ZtBox:
    PHA
    LDA $0000
    CMP #$0020
    BCC +
    PLA
    LDA #ZtBoxes-$20
    CLC
    ADC $0000
    STA $20
    RTL
+:
    PLA
    CLC
    ADC $0000
    STA $20
    RTL

; Gravity Well's ground stab: its shockwave shown by dust on the ground both ways, spreading out to its reach:
; 16 px as the blade lands (frame 8), 32 (frame 10), 50 (frame 12). M/X 8-bit, D = Zero; X kept
ZtWave:
    LDA.l !ZtOn
    CMP #$06
    BNE .no
    LDA.l !ZtT
    REP #$20
    AND #$00FF
    CMP #$0008
    BEQ .d16
    CMP #$000A
    BEQ .d32
    CMP #$000C
    BNE .out
    LDA #$0032
    BRA .two
.d32:
    LDA #$0020
    BRA .two
.d16:
    LDA #$0010
.two:
    PHA
    JSR ZtBoom
    LDA $01,s
    EOR #$FFFF
    INC
    JSR ZtBoom
    PLA
.out:
    SEP #$20
.no:
    RTS

; (M 16-bit, D = Zero) a dust cloud (the dash's, $31: always loaded) on the ground at his x + A, facing away
; from him; registers kept
ZtBoom:
    PHP
    REP #$30
    PHX
    PHY
    PHA
    CLC
    ADC $05
    PHA
    JSL $82D859             ; X = a free effect slot (Z set), M 8-bit
    BNE .none
    INC $0000,x
    LDA #$31
    STA $000A,x
    STZ $000B,x
    LDA $11
    AND #$BF
    STA $0011,x
    LDA $04,s               ; (its offset's high byte: to the left)
    BMI +
    LDA $0011,x
    ORA #$40
    STA $0011,x
+:
    REP #$21
    LDA $01,s
    STA $0005,x
    LDA $08
    ADC #$000F
    STA $0008,x
.none:
    REP #$30
    PLA
    PLA
    PLY
    PLX
    PLP
    RTS

; (D = the object, M 8-bit) A = its frame: shown (bit 7: its graphics are sent) when it changes
ZtFrame:
    PHA
    LDA $17
    AND #$7F
    CMP $01,s
    BEQ +
    LDA $01,s
    ORA #$80
    STA $17
+:
    PLA
    RTS

; by weapon (1 Acid Burst, 2 Parasitic Bomb, 3 Triad Thunder, 4 Spinning Blade, 5 Ray Splasher, 6 Gravity Well,
; 7 Frost Shield, 8 Tornado Fang): where (1 ground, 2 air, 4 an elemental slash on the ground), flags (1 keeps
; rising, 2 goes on along the ground, 4 a steady fall speed, 8 over at the top of the rise), rise speed, run
; speed, steps
; PASS WORD screen: A lowers the digit under the cursor (Y raises it, as before). Runs with D = $1E58:
; $04 the column, $07 the row (4 = START), $1C-$2B the digits (0-7)
pushpc
org $80EE51
    JSL PwDown              ; was LDA $00AD : AND #$10 (Start)
    NOP
pullpc
incsrc "ztech_gfx.asm"
assert pc() <= $B6FFF0
pullpc

; (bank $B6 is full: the routines reached only from their own hooks, after 2P MAVERICK's code in bank $B7)
pushpc
org $B7FC00
; (each frame, D = a player, M 8-bit) as replaced; player 1 on the ground: the air limits (!ZtLim) cleared
ZtTick:
    LDA #$29
    TRB $AC
    REP #$20
    TDC
    CMP #$09D8
    SEP #$20
    BNE .out
    LDA.l !InP2Upd          ; (not player 2's update, in this block)
    BNE .out
    JSL RadarTick
    LDA $5E
    BIT #$04
    BEQ +
    LDA #$00
    STA.l !ZtLim
+:
    LDA $02                 ; the saber throw and the ground stab: facing the way they started
    CMP #$5E
    BNE .free
    LDA $33                 ; (still in that move: its weapon picked)
    LSR
    CMP.l !ZtOn
    BNE .free
    CMP #$01
    BEQ +
    CMP #$06
    BNE .free
+:
    LDA.l !ZtFace           ; (bits 0-4: 16 frames for .free after the move)
    AND #$40
    ORA #$10
    STA.l !ZtFace
    AND #$40
    JSR .face
    BRA .out
.free:                      ; 16 frames after: the way the d-pad is held, standing, walking or getting up (the
    LDA.l !ZtFace           ; game turns him only on a new press, so a direction held through the move's end,
    AND #$1F                ; or pressed as he gets up, would walk him backwards)
    BEQ .out
    LDA.l !ZtFace
    DEC
    STA.l !ZtFace
    LDA $02
    BEQ +
    CMP #$02
    BEQ +
    CMP #$04
    BEQ +
    CMP #$08
    BNE .out
+:
    LDA $37                 ; (held: $01 right, $02 left)
    AND #$03
    CMP #$01
    BEQ +
    CMP #$02
    BNE .out
    LDA #$00
    JSR .face
    BRA .out
+:
    LDA #$40
    JSR .face
.out:
    RTL
.face:                      ; A: $40 right, 0 left. $11 is rebuilt as the frame ends ($04:80B2) from $A2 OR $69;
    PHA                     ; the game turns him with $69 (the d-pad's turn, $04:A639) and keeps $A2's bit 6
    LDA $11                 ; clear, so $A2's is cleared (set, it held him facing right after the move)
    AND #$BF
    ORA 1,s
    STA $11
    LDA $A2
    AND #$BF
    STA $A2
    LDA $69
    AND #$BF
    ORA 1,s
    STA $69
    PLA
    RTS

; the saber's x (X = its owner's block, M/X 16-bit): player 1's thrown saber (Acid Burst's move) goes out
; 6 px a frame for 16 frames after the wind-up, then comes back to him
ZtSabX:
    LDA $0005,x
    CPX #$09D8
    BNE .put
    PHA
    LDA.l !InP2Upd          ; (not player 2's, in this block)
    AND #$00FF
    BNE .home
    LDA $0033,x             ; (still in the throw: Acid Burst picked)
    AND #$00FF
    CMP #$0002
    BNE .home
    LDA.l !ZtOn
    AND #$00FF
    CMP #$0001
    BNE .home
    LDA.l $7E09DA
    AND #$00FF
    CMP #$005E
    BNE .home
    LDA.l !ZtT
    AND #$00FF
    SEC
    SBC #$0004
    BMI .home
    CMP #$0010
    BCC +
    EOR #$FFFF              ; (coming back: 32 - frames)
    CLC
    ADC #$0021
    BMI .home
+:
    ASL                     ; * 6
    PHA
    ASL
    CLC
    ADC $01,s
    STA $01,s
    PLA
    BIT $0010,x             ; ($11 bit 6: facing right)
    BVS +
    EOR #$FFFF
    INC
+:
    CLC
    ADC $01,s
    STA $01,s
.home:
    PLA
.put:
    STA $05
    RTL

; the type a hit counts as (the damage table at $06:E4A5: the target's row ($28), then the type). Player 1's saber in
; a move: the hit does 8, or 12 where the move's weapon is the target's weakness (its shot does 3 or more)
; (!ZtWeak, set as the damage in BossDmg where the saber hurts the target at all); in Tornado Fang's move it hits as that shot ($0E) where the saber would bounce off
; ($80: its blocks). M/X 16-bit, D = the target
ZtDmgType:
    LDA #$0000
    STA.l !ZtWeak
    LDA $000A,x
    AND #$00FF
    CMP #$0002
    BEQ +
    RTL
.sab:
    LDA #$0002
    RTL
+:
    PHX                     ; (player 2's shot: !ShotOwner, one byte a shot slot from $10D8)
    TXA
    SEC
    SBC #$10D8
    LSR
    LSR
    LSR
    LSR
    LSR
    LSR
    TAX
    LDA.l !ShotOwner,x
    PLX
    AND #$00FF
    BNE .sab
    LDA.l $7E09DA           ; (in a move: the air slash, or Ray Splasher's ground slashes)
    AND #$00FF
    CMP #$005E
    BEQ +
    CMP #$005C
    BNE .sab
+:
    LDA.l $7E0A0B           ; (its weapon: the one picked)
    AND #$00FF
    LSR
    BEQ .sab
    CMP #$0009
    BCS .sab
    STA $0000
    LDA.l !ZtOn
    AND #$007F
    CMP $0000
    BNE .sab
    LDA #$0008              ; (in a move: 8 a hit, BossDmg)
    STA.l !ZtWeak
    PHY
    LDA $28
    AND #$00FF
    ASL
    TAY
    LDA $E4A5,y             ; (the target's row)
    PHA
    CLC
    ADC $0000
    ADC #$0006              ; (the weapon's shot type: 7 Acid Burst ... $0E Tornado Fang)
    TAY
    LDA $E4A5,y
    AND #$00FF
    CMP #$0002              ; (a weakness: 2 or more, and at least double what most other weapons do to it:
    BCC +                   ; ZtWeakChk. Ray Splasher on Gravity Beetle is 2 against 1; the plain enemies'
    CMP #$0080              ; row, 2 to 15 by weapon, has none)
    BCS +
    JSR ZtWeakChk
    BCC +
    LDA #$000C              ; (on its weakness: 12)
    STA.l !ZtWeak
+:
    PLA
    CLC
    ADC #$0002
    TAY
    LDA $E4A5,y
    PLY
    AND #$00FF
    CMP #$0080
    BNE .saber
    LDA $0000
    CMP #$0008
    BNE .saber
    LDA #$0000
    STA.l !ZtWeak
    LDA #$000E
    RTL
.saber:
    LDA #$0002
.done:
    RTL

; (ZtDmgType, M/X 16-bit, DB $06) A: the weapon's value in the target's row (2-$7F), the row's offset at 3,s.
; C set: at least 5 of the other 7 weapons do at most half of it ($80 and up, no damage: as 0)
ZtWeakChk:
    PHX
    PHA                     ; (the value at 1,s, the row at 7,s)
    LDA 7,s
    CLC
    ADC #$0007              ; (the weapons' shot types: 7 Acid Burst ... $0E Tornado Fang)
    TAY
    LDX #$0000
.loop:
    LDA $E4A5,y
    AND #$00FF
    CMP #$0080
    BCC .val
    LDA #$0000
.val:
    ASL
    CMP 1,s
    BEQ .low
    BCS .next
.low:
    INX
.next:
    INY
    TYA
    SEC
    SBC 7,s
    CMP #$000F
    BCC .loop
    PLA
    CPX #$0005
    PLX
    RTS

PwDown:
    LDA.l $0000AC           ; A, new press
    BPL +
    LDA $07
    CMP #$04
    BEQ +
    ASL
    ASL
    CLC
    ADC $04
    TAX
    LDA $1C,x
    DEC
    AND #$07
    STA $1C,x
+:
    LDA.l $0000AD
    AND #$10
    RTL

; (the weapon switch, D = the player block, M/X 8-bit) X = $33, V set: a weapon to stop on (owned). Boss Rush as
; Zero in SABER style: all eight, owned or not (a Maverick's weapon owned is the rush's "beaten": its boss
; stays away, chain.asm), with ZtRushNrg's energy. A clobbered (the switch loads it again).
ZtRushOwn:
    LDX $33
    LDA.l !ZStyle
    CMP #$A5
    BNE .own
    LDA.l !RushOn
    CMP #$A5
    BNE .own
    LDA.l !InP2Upd
    BNE .own
    LDA $B6
    BEQ .own
    CPX #$02
    BCC .own
    CPX #$11
    BCS .own
    SEP #$40
    RTL
.own:
    LDA.l $7E1FBA,x
    AND #$40
    BEQ +
    SEP #$40
    RTL
+:
    CLV
    RTL

; (the weapon bar, M/X 8-bit, Y = the weapon) C set: Boss Rush in SABER style (the weapons' owned flags left alone)
ZtBarRush:
    LDA.l !ZStyle
    CMP #$A5
    BNE .no
    LDA.l !RushOn
    CMP #$A5
    BNE .no
    SEC
    RTS
.no:
    CLC
    RTS

ZtBarCap:
    JSR ZtBarRush
    BCS +
    LDA #$5C
    STA $1FBA,y
    RTL
+:
    LDA $1FBA,y
    AND #$40
    ORA #$1C
    STA $1FBA,y
    RTL

ZtBarOwn:
    AND #$7F
    PHA
    JSR ZtBarRush
    PLA
    BCS +
    ORA #$40
+:
    STA $1FBA,y
    RTL

; (M 16-bit) A = a weapon's energy word (high byte: $1FBA's), X/Y its index - 1: stored with the redraw flag,
; and owned as before or (in a SABER style rush) as it was
ZtNrgOwn:
    PHP
    PHA
    SEP #$20
    JSR ZtBarRush
    REP #$20
    PLA
    BCS +
    ORA #$C000
    STA $1FB9,x
    PLP
    RTL
+:
    ORA #$8000
    PHA
    LDA $1FB9,x
    AND #$4000
    ORA 1,s
    STA $1FB9,x
    PLA
    PLP
    RTL

ZtNrgOwnY:
    PHP
    PHA
    SEP #$20
    JSR ZtBarRush
    REP #$20
    PLA
    BCS +
    ORA #$C000
    STA $1FB9,y
    PLP
    RTL
+:
    ORA #$8000
    PHA
    LDA $1FB9,y
    AND #$4000
    ORA 1,s
    STA $1FB9,y
    PLA
    PLP
    RTL

; (the sub-screen opening, M/X 8-bit) Boss Rush as Zero in SABER style, alone: every weapon owned while it's open
; (the list, its cursor, picking one), the flags as they were kept in !ZtPauseM. Then as it was: LDA $0A0B : DEC : DEC
ZtPauseOn:
    PHP
    SEP #$30
    PHX
    LDA.l !ZtPauseF
    CMP #$A5
    BEQ .done
    LDA.l !ZStyle
    CMP #$A5
    BNE .done
    LDA.l !RushOn
    CMP #$A5
    BNE .done
    LDA.l $7E0A8E
    BEQ .done
    LDA.l !P2Active
    CMP #$01
    BEQ .done
    LDA #$00
    STA.l !ZtPauseM
    LDX #$10
-:
    LDA.l $7E1FBA,x
    ASL
    ASL                     ; (C: owned)
    LDA.l !ZtPauseM
    ROL
    STA.l !ZtPauseM
    LDA.l $7E1FBA,x
    ORA #$40
    STA.l $7E1FBA,x
    DEX
    DEX
    CPX #$02
    BCS -
    LDA #$A5
    STA.l !ZtPauseF
.done:
    PLX
    PLP
    LDA.l $7E0A0B
    DEC
    DEC
    RTL

; (the sub-screen closing: ZSubWpn; a rush's stage: ZtRushNrg) the owned flags back as they were
ZtPauseOff:
    PHP
    SEP #$30
    PHX
    LDA.l !ZtPauseF
    CMP #$A5
    BNE .done
    LDX #$02
-:
    LDA.l !ZtPauseM
    LSR
    STA.l !ZtPauseM
    BCS +
    LDA.l $7E1FBA,x
    AND #$BF
    STA.l $7E1FBA,x
+:
    INX
    INX
    CPX #$12
    BCC -
    LDA #$00
    STA.l !ZtPauseF
.done:
    PLX
    PLP
    RTL

; (RushPick, each stage of the rush: after a new game, a weapon get, a game over; M/X 8-bit) Boss Rush as Zero
; in SABER style: every weapon's energy full for his saber moves, owned or not (bit 6 kept as it was)
ZtRushNrg:
    JSL ZtPauseOff          ; (in case the sub-screen was left another way)
    LDA.l !ZStyle
    CMP #$A5
    BNE .out
    LDA.l !RushZero
    CMP #$A5
    BNE .out
    LDX #$02
-:
    LDA.l $7E1FBA,x
    AND #$C0
    ORA #$1C
    STA.l $7E1FBA,x
    INX
    INX
    CPX #$12
    BCC -
.out:
    RTL

assert pc() <= $B7FFF0
pullpc

pushpc
org $8CFE00                 ; (free space: after zrush.asm's block, which must end by here)
; ---- the helmet's radar, any time (0.32) ----
; The helmet part's radar (the dimmed screen and the stage's map with its hidden items, as a stage starts and
; as Dr. Light's capsule gives the helmet: $13:C5DB calls $04:A805) on demand: Select on the sub-screen asks
; for it (again: never mind), and it runs once the sub-screen is closed and the player is on his feet.
; The eight Mavericks' stages only (the ones with a map, $04:8934), the game played (not Boss Rush or VS),
; with the helmet part ($1FD1 bit 0). Y ends it, as as a stage starts.
RadarMenu:                  ; (ZHudQ, each frame; M/X 8-bit)
    LDA.l $7E1ED9           ; (the sub-screen open and taking buttons)
    CMP #$02
    BNE .rts
    LDA.l $7E00AD           ; (controller 1, newly pressed, high byte: Select $20)
    AND #$20
    BEQ .rts
    JSR RadarOk
    BCC .rts
    LDA.l !RadarReq
    CMP #$A5
    BEQ .off
    LDA #$A5
    STA.l !RadarReq
    LDA #$03                ; (the weapon-switch sound, as the computer Zero's L)
    BRA .snd
.off:
    LDA #$00
    STA.l !RadarReq
    LDA #$1C                ; (the menu sound)
.snd:
    JSL $81802B
.rts:
    RTL

RadarOk:                    ; C set: the radar can be had here
    LDA.l $7E1FD1           ; (the helmet)
    AND #$01
    BEQ .no
    LDA.l $7E1FAE           ; (a Maverick's stage)
    BEQ .no
    CMP #$09
    BCS .no
    LDA.l !RushOn
    CMP #$A5
    BEQ .no
    LDA.l !VsOn
    CMP #$A5
    BEQ .no
    SEC
    RTS
.no:
    CLC
    RTS

RadarTick:                  ; (ZtTick: player 1's own update, D = $09D8, M 8-bit)
    LDA.l !RadarReq
    CMP #$A5
    BNE .rts
    LDA.l $7E1ED9           ; (the sub-screen closed)
    BNE .rts
    JSR RadarOk
    BCC .drop
    LDA.l $7E1F45           ; (nothing else holding him: a capsule, a boss's door, ...)
    BNE .rts
    LDA $02                 ; (on his feet: standing, walking, running)
    BEQ +
    CMP #$02
    BEQ +
    CMP #$04
    BNE .rts
+:
    LDA #$00
    STA.l !RadarReq
    LDA.l $7E1FE1           ; (its "seen this stage" flag, set by the last one, $04:A825)
    AND #$FD
    STA.l $7E1FE1
    PHP
    PHX
    PHY
    SEP #$30
    JSL $84A805             ; (as Dr. Light's capsule gives the helmet)
    PLY
    PLX
    PLP
.rts:
    RTL
.drop:
    LDA #$00
    STA.l !RadarReq
    RTL

assert pc() <= $8CFFF0
pullpc
