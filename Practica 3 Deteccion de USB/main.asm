; Materia: Lenguajes de Interfaz 
; Nombre: Sebastian Urias Hernandez 
; Horario: 10 - 11 
; Docente: Jose Luis Medina Jimenez
; Descripcion: Detecta y muestra las letras de las unidades conectadas (discos o USB) usando GetLogicalDrives.
INCLUDE Irvine32.inc
; se usa para obtener las unidades activas, te las da en eax
GetLogicalDrives PROTO STDCALL
.data
  titulo BYTE "Unidades disponibles" ,0
  aviso BYTE "Conecta o quita la USB y presiona una tecla" ,0
  salir BYTE " Presionar ESC para terminar el programa" ,0
  error BYTE " No se encontró ningun dispositivo" ,0
  unidad BYTE " A : \", 0
  mascara DWORD ?

.code
main PROC

Actualizar: 
call Clrscr                     ; limpia la consola

; imprime el titulo
Mov ebx, OFFSET titulo
call WriteString
call Crlf 

INVOKE GetLogicalDrives 
cmp eax, 0                      ; checa si regreso 0 (sin unidades)


mov mascara, eax                ; guarda la mascara de bits que regreso GetLogicalDrives
mov unidad, 'A'                 ; empieza desde la A

Revisar:
test mascara, 1                 ; revisa el bit 0 para ver si esta unidad existe
jz Siguiente                    ; si es 0 no esta conectada y se la salta

mov edx, OFFSET unidad          ; imprime la letra de unidad
call WriteString 
call Crlf 


Siguiente:

shr mascara, 1                  ; recorre los bits a la derecha para probar la siguiente
inc unidad                      ; sube una letra en ASCII

cmp unidad, ' z '               ; compara contra el limite para repetir o salir del ciclo
jbe Revisar 
jmp Esperar

Esperar:
; muestra los avisos en pantalla
mov edx, OFFSET aviso
call WriteString 
call Crlf 

mov edx, OFFSET salir
call WriteString 
call Crlf 

call ReadChar                   ; espera una tecla y deja su codigo en al
cmp al, 27                      ; 27 es la tecla ESC


exit
main ENDP
END main