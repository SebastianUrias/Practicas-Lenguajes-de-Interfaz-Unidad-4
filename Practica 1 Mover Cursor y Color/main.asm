; Materia: Lenguajes de Interfaz 
; Nombre: Sebastian Urias Hernandez 
; Horario: 10 - 11 
; Docente: Jose Luis Medina Jimenez
; Descripcion: Cambia colores de consola, mueve el cursor con Gotoxy y sobrescribe texto en pantalla.
INCLUDE Irvine32.inc
.data
aviso BYTE "presione una tecla para continuar",0
mensajeInicio BYTE "ABCD",0
reemplazo BYTE "XY",0

.code
main PROC

  Mov eax, green +(yellow*16)   ; texto verde con fondo amarillo
call setTextColor 
call Clrscr                     ; limpia la pantalla para aplicar el fondo

; muestra el aviso y pausa hasta que se presione una tecla
Mov ebx, OFFSET aviso 
call WriteString 
call readChar

mov dl, 60                      ; columna 60
Mov dh, 20                      ; fila 20
call Gotoxy                     ; mueve el cursor a (60, 20)

; imprime "ABCD" en esa posicion
Mov ebx,OFFSET  mensajeInicio
call WriteString 
call readChar 

mov dl, 61                      ; recorre una columna a la derecha (encima de la 'B')
mov dh, 20
call Gotoxy 
call readChar 

mov eax, 5 + ( white*16)        ; color 5 (magenta) con fondo blanco
call setTextColor 

; escribe "XY" sobre "BC" y espera una tecla antes de salir
mov ebx, OFFSET reemplazo
call WriteString 
call readChar 

exit