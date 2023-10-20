# CI-0118
# TATIANA PARAMO 
# 
#
.text
.global funcion 
 funcion:
    movq $0, %rax	          # Se devuelve el valor en el registro AX
    movq %rsi, %rcx           # contador 
    mov $0, %al               # para hacer comparaciones 
    
    movq $0, %rbx             # para guardar el resultado 
    addq %rsi, %rdi           # agrega la direccion deseada 
    cmp %al, (%rdi)           # comparacion 
    jne recursivo             # si no es cero entra en el metodo recursivo 

    movq %rbx,%rax 
    ret


    recursivo:
    incq %rbx                # cont++
    incq %rdi                # n+1 
    cmp %al, (%rdi)          # si es diferente de cero se repite el ciclo 
    jne recursivo  

    movq %rbx,%rax           # la cadena comienza en la posicion cero 
    ret  

   

