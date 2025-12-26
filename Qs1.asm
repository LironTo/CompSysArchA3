.data
# ------------------------Write Your Code Here------------------------------
# ------------------------Write Your Code Here-----------------------------
newline:    .asciiz "\n"
result_true: .asciiz "True\n"
result_false: .asciiz "False\n"



.text
main:
    # You must use the values of these registers
    li $t0, 15 #A
    li $t1, 30 #B
    # ------------------------Write Your Code Here------------------------------
    
    add $t2, $t0, $t1	# C = A + B
    move $s0, $t2 # insert to C
    
    addi $t2, $t0, 200 # A + 200
    subi $t2, $t2, 6 # D = A + 200 - 6
    move $s1, $t2 # insert to D
    
    li $t2, 0 # Counter for the loop
    li $t3, 0 # E = 0 at first
    
    loop:
    	add $t3, $t3, $t1 # Adding once B. E += B
    	addi $t2, $t2, 1 # Add 1 to the counter
    	blt $t2, $t1, loop # Checks if loop need to be ended
    
    move $s2, $t3 # insert to E
    	
    add $t2, $s0, $s1 # C + D
    add $t2, $t2, $s2 # C + D + E
    subi $t2, $t2, 2 # F = C + D + E - 2
    move $s3, $t2 # insert to F
    
    # ------------------------Write Your Code Here-------------------------------
    
    j checkQs1Partialy


checkQs1Partialy:
	li $t5, 45
	beq $s0, $t5, print_true
	j print_false

print_true:
    # Print True
    li $v0, 4      # System call for print_str
    la $a0, result_true
    syscall
    j end_program

print_false:
    # Print False
    li $v0, 4      # System call for print_str
    la $a0, result_false
    syscall

end_program:
    # Exit the program
    li $v0, 10
    syscall
