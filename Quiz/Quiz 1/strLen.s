#
#
#  C++ interface with assembly
#
#  First parameter  -> DI
#  Second parameter -> SI
#  Third parameter  -> DX
#  Fourth parameter -> CX
#  Fifth parameter  -> r8
#  Sixth parameter  -> r9
#  Next parameters on stack
#
#  Return value in AX
#
#
#

.text
.global strLen

strLen:

    mov $0, %rax	# Se devuelve el valor en el registro AX
    mov $0, %al   
    mov $0, %rsi
    cmp %al, (%rdi)
    jnz loop
loop: 

    incq %rdi    	#va a aumentar la posocion del puntero en el que esta
    incq %rsi	        #incrementa a ax 
    cmp %al, (%rdi)
    jnz loop		#si la comparacion no es cero se permite ue vaya al loop 	
    
    mov %rsi, %rax
    ret		        # Retorna a C++


	
		 
