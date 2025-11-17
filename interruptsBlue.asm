        *=$5800


pageFlag
        byte 0
irq0
        pha
        txa
        pha
        tya
        pha

        inc $0400
        lda #1
        sta pageFlag
         lda #irqLineScrollStart-2
         sta $d012
        ; lda #<irq1 ;scrollOpen
         lda #<irqTripwire
         sta $fffe
       ;  lda #>irq1
        lda #>irqTripwire
         sta $ffff
      
        asl $d019

        pla
        tay
        pla
        tax
        pla
        rti



irq1 ;scrollStart

        pha
        txa
        pha
        tya
        pha
        
        lda $d016
        and #248
        ora scrollValue
        sta $d016
        lda #2
        sta $d020
        lda #irqLineScrollEnd
        sta $d012
        lda #<irq2 ;scrollClose
        sta $fffe
        lda #>irq2
        sta $ffff
       
        asl $d019

        pla
        tay
        pla
        tax
        pla
        rti

irq2    ;scrollEnd
        pha
        txa
        pha
        tya
        pha

        lda $d016
        and #248
        sta $d016

   
        lda #0
        sta $d020
         lda #0
        sta $d012
        lda #<irq0 
        sta $fffe
        lda #>irq0
        sta $ffff
       
        asl $d019

        pla
        tay
        pla
        tax
        pla
        rti