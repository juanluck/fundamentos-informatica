        ORG H'0030
        LLI r0, H'00     ; Dato que se enviara al puerto
        LLI r1, H'01     ; Incremento
        LLI r2, H'0A     ; Numero de elementos
        LLI r3, H'00     ; Indice inicial
        LLI r4, H'15     ; Direccion de la tabla
bucle:  ADDS rD, r4, r3  ; Direccion del elemento actual
        LD r0, [rD+H'00]
        OUT H'02, r0
        ADDS r3, r3, r1  ; Avanzar al siguiente indice
        LLI rD, lo(fin)
        SUBS r5, r3, r2  ; Z = 1 al alcanzar el limite
        BZ
        LLI rD, lo(bucle)
        BR
fin:    HALT

        ORG H'0015
        data H'0001
        data H'0002
        data H'0003
        data H'0004
        data H'0005
        data H'0006
        data H'0007
        data H'0008
        data H'0009
        data H'000A
        END
