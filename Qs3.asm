.data
# ------------------------Write Your Code Here------------------------------
arr: .word -23, 2354, 34, 10, -3553, 4234, 81, 90, 634, -27
# ------------------------Write Your Code Here-----------------------------
newline:    .asciiz "\n"
result_true: .asciiz "True\n"
result_false: .asciiz "False\n"



.text
main:
    # ------------------------Write Your Code Here------------------------------
    
    lw $t0, arr # Max var
    lw $t1, arr # Min var
    lw $t2, arr # Sum var
    li $t3, 4 # Counter var
    
    Loop:
    	lw $t4, arr($t3) # Next element
    	add $t2, $t2, $t4 # Adds to the sum
    	ble $t4, $t0, AfterMax # Checks if lower then the current max
    	move $t0, $t4 # Update the element to the max var
    	AfterMax:
    	bge $t4, $t1, AfterMin # Checks if greater then the current min
    	move $t1, $t4 # Update the element to the min var
    	AfterMin:
    	addi $t3, $t3, 4 # Adds 4 to the counter
    	blt $t3, 40, Loop # Checks if the loop suppose to end
    
    li $t3, 10 # Insert to divide the sum
    div $t2, $t3 # divide the sum with 10 (number of elements)
    mflo $t3 # Insert the rounded down result of the division
    move $s0, $t0 # Insert the max element
    move $s1, $t1 # Insert the min element
    move $s2, $t2 # Insert the sum value
    move $s3, $t3 # Insert the average value rounded down
    
    
    # ------------------------Write Your Code Here-------------------------------
    
    j checkQs3Partialy


checkQs3Partialy:
	li $t5, 4234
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
