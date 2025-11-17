      
        *=irqSourceLocation

 
irqBay=$1500               
              ;  jmp main
;scrollValue ;duplicate
;        byte 0
irqZoneColours
       ; byte 6,14,3,1,1,15,12,11
;        byte 6,14,3,1,1,15,12,11
;        byte 6,14,3,1,1,15,12,11
;        byte 6,14,3,1,1,15,12,11
;        byte 0
        byte 11,12,15,1,1,1,1,1
        byte 3,14,6,0,2,10,8,11
        byte 11,12,15,12,12,12,12,12
        byte 15,12,11,0,0,0,0,0
        byte 0
irqZoneXIndex
        byte 0
;==================
;irqAndMemoryInit
;        sei
;        lda $01
;        and #253
;        sta $01
;        lda #$7f
;        sta $dc0d
;        sta $dd0d
;        lda #01
;        sta $d01a
;
;        lda $d011
;        and #127
;        sta $d011
;        lda #0
;        sta $d012
;
;       
;        
;        lda #<irq0
;        sta $fffe
;        lda #>irq0
;        sta $ffff
;
;      
;        
;        asl $d019
;        cli
;        rts
;==================

;=========================
;irq0
;        pha
;        txa
;        pha
;        tya
;        pha
;
;        lda #<irqTripwire
;        sta $fffe
;        lda #>irqTripwire
;        sta $ffff
;        lda #48
;        sta $d012
;        asl $d019
;
;
;        pla
;        tay
;        pla
;        tax
;        pla
;        rti
;
;=========================
irqTripwire
        sta @a_saver+1
        stx @x_saver+1
        sty @y_saver+1
        lda $d016
        and #248
        ora scrollValue
        sta $d016
       ; lda #<irqZoneOpenerSource
        lda #<irqBay
        sta $fffe
       ; lda #>irqZoneOpenerSource
        lda #>irqBay
        sta $ffff
        inc $d012
      ;  inc $2012
        asl $d019
        cli
        nop
        nop
        nop
        nop
        nop
        nop
        nop
        nop
        nop
         nop
        nop
        nop
        nop
        nop
        nop
        nop
        nop
        nop


@x_saver
        ldx #0
@a_saver
        lda #0
@y_saver
        ldy #0
        rti

waste12
        rts
waste24
        inc $07f7
        dec $07f7
        rts
       
irqZoneOpenerSource ;10
        
        jsr waste24 ;34 
        jsr waste12 ;46
        inc $07f7   ;52
        nop
        nop
       
        lda $d012
        cmp $d012
        beq *+3
        lda #$ea ;stable 6?

        jsr waste24
        jsr waste12 
        inc $07f7
        nop

        bit $fa
        nop

        ldx irqZoneXIndex 
        lda irqZoneColours,x
;badlineStart
irqZoneBadlineSource
        sta $d021
        sta $d021
        
        inx 
        
        inc $07f7
        lda irqZoneColours,x
;goodLineStart
irqZoneGoodlineSource
        sta $d021
        sta $d021
        jsr waste24
        jsr waste12 
        inc $07f7
        nop
        bit $fa
        nop
        inx
        lda irqZoneColours,x
irqZoneCloserSource      
        sta $d021
        sta $d021
        lda $d016
        and #248
        sta $d016
        lda #<irq0
        sta $fffe
        lda #>irq0
        sta $ffff
        lda #0
        sta $d012
        asl $d019
        rti


buildIrqZoneInit
        lda #<irqBay
        sta $fc
        lda #>irqBay
        sta $fd
        rts

buildIrqZoneOpening
        lda #<irqZoneOpenerSource 
        sta $fa
        lda #>irqZoneOpenerSource
        sta $fb
        ldy #0
@yloop
        lda ($fa),y
        sta ($fc),y
        iny
        cpy #40
        bne @yloop
        tya
        clc
        adc $fc
        sta $fc
        lda $fd
        adc #0
        sta $fd
        rts
buildIrqZoneBadLine
        lda #<irqZoneBadlineSource
        sta $fa
        lda #>irqZoneBadlineSource
        sta $fb
        ldy #0
@yloop
        lda ($fa),y
        sta ($fc),y
        iny
        cpy #13
        bne @yloop
        tya
        clc
        adc $fc
        sta $fc
        lda $fd
        adc #0
        sta $fd
        rts

buildIrqZoneGoodline
        lda #<irqZoneGoodlineSource
        sta $fa
        lda #>irqZoneGoodlineSource
        sta $fb
        ldy #0
@yloop
        lda ($fa),y
        sta ($fc),y
        iny
        cpy #23
        bne @yloop
        tya
        clc
        adc $fc
        sta $fc
        lda $fd
        adc #0
        sta $fd
        rts

buildIrqZoneCloser
        lda #<irqZoneCloserSource
        sta $fa
        lda #>irqZoneCloserSource
        sta $fb
        ldy #0
@yloop
        lda ($fa),y
        sta ($fc),y
        iny
        cpy #33
        bne @yloop
        rts


buildIrqZoneRow
        jsr buildIrqZoneBadLine
        jsr buildIrqZoneGoodline
        jsr buildIrqZoneGoodline
        jsr buildIrqZoneGoodline
        jsr buildIrqZoneGoodline
        jsr buildIrqZoneGoodline
        jsr buildIrqZoneGoodline
        jsr buildIrqZoneGoodline
        rts


buildIrqZone 
        jsr buildIrqZoneInit
        jsr buildIrqZoneOpening
      ;  jsr buildIrqZoneBadline 
       ; jsr buildIrqZoneGoodline
        jsr buildIrqZoneRow
        jsr buildIrqZoneRow
        jsr buildIrqZoneRow
        jsr buildIrqZoneRow
        jsr buildIrqZoneCloser
        rts
      

buildIrqArea
        jsr buildIrqZone
        jmp returnBuildIrqArea
     ;   jsr irqAndMemoryInit
