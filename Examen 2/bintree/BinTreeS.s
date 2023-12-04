/**
  *  Binary tree assembly implementation
  *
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
	movq 0(%rdi), %rdi
	call spostOrder
	popq %rdi

	# nodo der
	pushq %rdi
	movq 112(%rdi), %rdi
	call spostOrder
	popq %rdi

	# nodo act
	movsd 8(%rdi), %xmm0
	call display
	
	return:
	ret

sInsert:					# Insert a key in tree insert( BNode **, BNode *, double )
	xor %rax, %rax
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

