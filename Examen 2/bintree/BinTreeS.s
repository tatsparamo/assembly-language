/**
  *  Binary tree assembly implementation
  *   TATIANA PARAMO 
  *  Author: CI0118 g3
  *  Date:	2023-ii
  *
  *  BinNode:
  *     BinNode * left; 0
  *     double key;     8 

  *     char stuff[ x ]; 16 
  *     BinNode * right; 24
  *
 **/
 
 .text
.global spreOrder			# spreOrder( BinNode * )
.global sinOrder			# sinOrder( BinNode * )
.global spostOrder			# spostOrder( BinNode * )
.global sInsert			# sInsert( BinNode **, BinNode *, int )
.global sdestroyTree		# sdestroyTree( BinNode * )
spreOrder:				# Assembly routine to traverse binary tree in preorder
	xor %rax, %rax
	ret


sinOrder:					# Assembly routine to traverse binary tree in order
	xor %rax, %rax
	ret

spostOrder:				# Assembly routine to traverse binary tree in postorder
	cmpq $0, %rdi
	je return 
	
	# nodo iq
	pushq %rdi
	movq 0(%rdi), %rdi    # va al hijo izquierdo 
	call spostOrder
	popq %rdi

	# nodo der
	pushq %rdi
	movq 112(%rdi), %rdi   # va al hijo derecho 
	call spostOrder
	popq %rdi

	# nodo act
	movsd 8(%rdi), %xmm0    # imprime el actual 
	call display
	
	return:
	ret







# metodos para insertar nodo en el arbol, esta es la logica del metodo sin embargo no funciona, ya que da seg fault cuando trata de pasar el doble  
# aun registro de punto flotante, sin embargo es la logica del metodo pensada 

# Función para crear un nuevo nodo
# Argumentos: %xmm0 (double key)
createNode:
    push %rbp
    mov %rsp, %rbp

    # Asignar memoria para el nuevo nodo
    mov $120, %edi             # Tamaño de BinNode
    call malloc               # Llamar a malloc
    test %rax, %rax           # Verificar si malloc fue exitoso
    je allocate_fail          # Saltar si la asignación falló

    # Inicializar el nuevo nodo
    xor %rdx, %rdx            # Poner a 0 (NULL)
    mov %rdx, (%rax)          # Inicializar left a NULL
    mov %rdx, 112(%rax)        # Inicializar right a NULL
    movsd %xmm0, 8(%rax)      # Establecer key

    # Retornar el puntero al nuevo nodo
    pop %rbp
    ret

allocate_fail:
    # Manejar error de asignación aquí
    pop %rbp
    ret

# Función para insertar un nodo en el árbol binario
# %rdi (BinNode **tree), %rsi (BinNode *tree), %rdx (double key)
sInsert:
    push %rbp
    mov %rsp, %rbp

    # Crear un nuevo nodo
    movsd (%rcx), %xmm0      # Mover key al registro %xmm0
    call createNode          # Crear un nuevo nodo
    test %rax, %rax          # Verificar si la creación del nodo fue exitosa
    je insert_fail           # Saltar si la creación del nodo falló

    mov %rax, %rbx           # Mover el puntero al nuevo nodo a %rbx
    mov (%rdi), %rax         # Mover el doble puntero del árbol a %rax
    mov %rsi, %rdx           # Mover el puntero padre al 

    # Comprobar si el árbol está vacío
    cmpq $0, (%rax)
    je set_root

    # Inicializar el puntero actual y el puntero padre
    mov (%rax), %rcx
    xor %rdx, %rdx

    # Bucle para encontrar la posición de inserción
find_position:
    cmpq $0, %rcx
    je insert_here

    mov %rcx, %rdx        # mueve el puntero actual al dx 

    movsd 8(%rbx), %xmm0
    movsd 8(%rcx), %xmm1
    ucomisd %xmm0, %xmm1   # comparacion de padre con key actual para saber a que lado del arbol moverse 
    jb goleft
    ja goright

    jmp end_insert

goleft:
    mov 0(%rcx), %rcx  # se mueve a la izquierda
    jmp find_position

goright:
    mov 112(%rcx), %rcx  # se mueve a la derecha
    jmp find_position

insert_here:
    test %rdx, %rdx
    jz set_root

    movsd 8(%rbx), %xmm0
    movsd 8(%rdx), %xmm1
    ucomisd %xmm0, %xmm1
    jb set_left

set_left:
    mov %rbx, 0(%rdx)
    jmp end_insert

set_right:
    mov %rbx, 112(%rdx)
    jmp end_insert

set_root:
    mov %rbx, (%rax)    # insercion de raiz 

end_insert:
    pop %rbp
    ret

insert_fail:
    # Manejar error de inserción aquí
    pop %rbp
    ret




sdestroyTree:				# destroy the tree
	xor %rax, %rax
	ret


#
# Support routines
#
display:				# display the number on XMM0
	push	%rbp
	mov	%rsp, %rbp
	push	%rcx
	add	$8, %rdi				# Adjust offset
	movsd	(%rdi), %xmm0		# put number in register xmm0
	mulsd	%xmm0, %xmm0
	lea	message(%rip), %rdi
	mov	$1, %eax		# is a variable argument function, so AL needs to be set to 1
	call	printf
	pop	%rcx
	pop	%rbp
	ret

.data
message:	.asciz  "%15.10f "

