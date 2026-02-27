
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt


MOV AX, 0000h    	; Limpiar acumulador (Resultado)
MOV CX, 0003h    	; Multiplicador (Contador de ciclos)
MOV BX, 0002h    	; Multiplicando (Valor a sumar)

sumar:
ADD AX, BX       	; AX = AX + BX 
JC overflow          ;Si CF=1, saltar a manejo de desbordamiento
DEC CX           		; CX = CX - 1
JNZ sumar        	; Saltar a 'sumar' si el flag ZF = 0
HLT              		; Detener el procesador

overflow:
HLT
