# CI-0118
# TATIANA PARAMO 
# 
#
.text
.global bisiesto
 bisiesto:
   # Verificar si es divisible por 4
    movl %edi, %eax
    movl $4, %ebx
    div %ebx
    test %edx, %edx
    jnz noesbisiesto

    # Verificar si es divisible por 100
    movl %edi, %eax
    movl $100, %ebx
    div %ebx
    test %edx, %edx
    jz siesbisiesto

    # Verificar si es divisible por 400
    movl %edi, %eax
    movl $400, %ebx
    div %ebx
    test %edx, %edx
    jnz noesbisiesto

    siesbisiesto:
    movl $1, %eax
    ret

    noesbisiesto:
    movl $0, %eax
    ret