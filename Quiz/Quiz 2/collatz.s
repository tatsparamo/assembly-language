#
#  Collatz assembly routine
#
#    int Collatz( int numero )
#
#  Parameter is in DI register (int numero)
#  Return value in AX register (int)
#
#   Compilar: g++ -g collatz.cc collatz.s -o collatz.out
#   Correr: ./collatz.out 59

#
#
.text
.global collatz
collatz:
    movq %rdi, %rsi
    movq %rdi, %rbx     #inicializando variables 
    movq $1, %rcx

    andq %rcx, %rbx      # verficicion 

    je par

    impar:
       leaq (%rsi,%rsi,2), %rax
       leaq 1(%rax), %rax
       jmp retornar   

    par:
        shrq $1, %rsi  
        movq %rsi, %rax 

    retornar: 
    ret

