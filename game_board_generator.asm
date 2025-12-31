
.globl random_problem_generator

random_problem_generator: 
	#save return address
	subu $sp, $sp, 4 #create space in the stack pointer
	sw $ra, 0($sp) #store the return address to main.asm to $sp
	
	# la $s2, space #$s2 = "  " to use
	li $v0, SysRandIntRange #$v0 = 42
	li $a1, 2 #random int from 0 - 1
	syscall #$a0 contains random int
	
	beq $a0, 0, bin_to_dec #if $a0 = 0, branch to a bin to dec problem
	j dec_to_bin #if $a0 = 1, branch to a dec to bin problem
	
	bin_to_dec:
		li $t2, 0 #counter for looping through binary array
		la $t0, binary_array #load address of binary array

	bin_to_dec_loop:
		beq $t2, 8, print_binary_problem #when counter = 8 exit loop
		
		#generate random binary digit (0 or 1)
		li $v0, SysRandIntRange #$v0 = 42
		li $a1, 2 #random int from 0 - 1
		syscall #$a0 contains random int
		
		sb $a0, 0($t0) #store random binary num into the binary array
		
		addi $t0, $t0, 1 #move to the next byte in the binary array
		addi $t2, $t2, 1 #increase counter +1
		j bin_to_dec_loop #loop back
		
		print_binary_problem: 
			li $v0, SysPrintString #$v0 = 4 to print
			la $a0, newline #load address of a newline
			syscall #print newline
			
			li $v0, SysPrintString #$v0 = 4 to print
			la $a0, box_border #load address of a box_border
			syscall #print border
			
			li $v0, SysPrintString #$v0 = 4 to print
			la $a0, newline #load address of a newline
			syscall #print newline
			
			#print binary digits
			li $v0, SysPrintString #$v0 = 4
			la $a0, double_space #store address of space into $a0
			syscall #print
			
			li $v0, SysPrintString #$v0 = 4
			la $a0, double_space #store address of space into $a0
			syscall #print
			
			li $v0, SysPrintChar #$v0 = 11
			li $a0, '|' #laods ASCII character of '|' to $a0
			syscall #print
			
			la $t0, binary_array #load address of binary_array into $t0
			li $t2, 0 #loop counter for printing the binary array
			
			print_binary_loop:
				bge $t2, 8, get_decimal_input
				
				li $v0, SysPrintString #$v0 = 4
				la $a0, double_space #store address of space into $a0
				syscall #print
				
				li $v0, SysPrintString #$v0 = 4
				la $a0, single_space #store address of space into $a0
				syscall #print
				
				#print binary digit
				li $v0, SysPrintInt #$v0 = 1 to print
				lb $a0, 0($t0) #$a0 = each digit
				syscall #print binary digit
				
				li $v0, SysPrintString #$v0 = 4
				la $a0, double_space #store address of space into $a0
				syscall #print
				
				li $v0, SysPrintString #$v0 = 4
				la $a0, single_space #store address of space into $a0
				syscall #print
				
				li $v0, SysPrintChar #$v0 = 11
				li $a0, '|' #stores ASCII char of '|' to $a0
				syscall #print
				
				addi $t0, $t0, 1 #update address of binary array
				addi $t2, $t2, 1 #increment loop counter
				j print_binary_loop #loop back to print the next digit 
				
				get_decimal_input:
					li $v0, SysPrintString #$v0 = 4
					la $a0, dec_bin_question #store address of space into $a0
					syscall #print
					
					li $v0, SysPrintString #$v0 = 4
					la $a0, dec_prompt #load address of decimal prompt to $a0
					syscall
					
					li $v0, SysReadInt #$v0 = 5
					syscall #read integer input
					move $s6, $v0
					
					#validate the answer
					jal validating_bin_to_dec #jump to input_validation.asm
					j problem_done #when done with problem
	
	dec_to_bin:
	
		#generate random decimal
		li $v0, SysRandIntRange #$v0 = 42
		li $a1, 256 #random int from 0 - 255
		syscall #$a0 contains random int
		move $s5, $a0 # save random number in $s5
		
		li $v0, SysPrintString #$v0 = 4
		la $a0, newline #load the address of the newline
		syscall #print newline
				
		li $v0, SysPrintString #$v0 = 4 to print
		la $a0, box_border #load address of a box_border
		syscall #print border
		
		li $v0, SysPrintString #$v0 = 4 to print
		la $a0, newline #load address of a newline
		syscall #print newline
		
		#print the problem line
		li $v0, SysPrintString #$v0 = 4
		la $a0, dec_bin_line #store the address of dec_bin_line in $a0
		syscall #print	
		
		#print the random decimal
		li $v0, SysPrintInt #$v0 = 1
		move $a0, $s5 #move the random number to $a0
		syscall #print random number
			
		li $v0, SysPrintString #$v0 = 4
		la $a0, bin_prompt #store the address of bin_prompt to $a0
		syscall #print
		
		li $v0, SysReadString #$v0 = 8
		la $a0, bin_dec_answer #load address of 8 bytes of space created by bin_dec_answer
		li $a1, 10 #$a1 = maximum characters to read is 8
		syscall #read string into $a0

		jal validating_dec_to_bin #jump to input_validation.asm
			
		problem_done:
			lw $ra, 0($sp) #restore the return address for main.asm
			addu $sp, $sp, 4 #put the stack back to normal
			jr $ra #jump back to main.asm
	
	
	
