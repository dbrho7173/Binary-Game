.globl validating_dec_to_bin

#$s5 has correct decimal value
#bin_dec_answer has user's binary string

	validating_dec_to_bin:	
		#store return address on stack
		subu $sp, $sp, 4 #create space on stack
		sw $ra, 0($sp) #store return address
		
		la $t0, bin_dec_answer #move user inputted binary string into $t0
		li $t1, 0 #$t1 = counts the decimal for the binary string by user input
		li $t2, 128 #(2^7)
		li $t3, 0 # loop counter 
		
		convert_user_binary:
			lb $t4, 0($t0)  #load digit into $t4 from user inputted binary array
			
			#check for end of string
			beq $t4, 10, check_binary #check for newline
			beq $t4, 0, check_binary #check for null terminator
			
			#check if we processed more than 8 digits
			bge $t3, 8, invalid_input
			
			#convert ASCII to Numeric
			subi $t5, $t4, 48 #$t5 = 0 or 1
			
			#input validation
			blt $t5, 0, invalid_input #when digit < 0
			bgt $t5, 1, invalid_input # or greater than 1
			
			beq $t5, 1, add_user_decimal #if numeric number is = 1
			j next_user_digit #jump if it's 0
			
			add_user_decimal:
				add $t1, $t1, $t2 #add $t1 plus $t2 
			
			next_user_digit:
				srl $t2, $t2, 1 #shift right logical which is $t2 / 2
				addi $t0, $t0, 1 #add address to the next byte in the user binary array
				addi $t3, $t3, 1 #increment loop counter
				j convert_user_binary #jump back up
				
			invalid_input:
				
				li $v0, SysPrintString #$v0 = 4
				la $a0, invalid_msg #store the address of bin_prompt to $a0
				syscall #print
				
				li $s7, 0 #set boolean to 0
				
				jr $ra #jump back to main
				
			check_binary:
				bne $t3, 8, invalid_input #if user didn't enter 8 digits, invalid
				
				beq $t1, $s5, correct_dec_to_bin # if decimal matches then jump
				li $s7, 0 #s7 boolean for incorrect match/answer
				
				jr $ra #jump back to random_problem_generator.asm
			
				correct_dec_to_bin:
					
					#generate random success message
					li $v0, SysRandIntRange #$v0 = 42
					li $a1, 3 #random int from 0 - 2
					syscall #$a0 contains random int
			
					beq $a0, 0, msg_dec_one #if random number = 0
					beq $a0, 1, msg_dec_two #if random number = 1
					beq $a0, 2, msg_dec_three #if random number = 2
			
						msg_dec_one:
							li $v0, SysPrintString #$v0 = 4
							la $a0, nice_msg #store address of msg
							syscall #print
					
							j correct_dec_continue #jump down
						msg_dec_two:
							li $v0, SysPrintString #$v0 = 4
							la $a0, goodjob_msg #store address of msg
							syscall #print
					
							j correct_dec_continue #jump down
						msg_dec_three:
							li $v0, SysPrintString #$v0 = 4
							la $a0, correct_msg #store address of msg
							syscall #print
					
				correct_dec_continue:		
					li $s7, 1 #$s7 = boolean for correct match/answer
					
					jal coin_sound #play correct sound
					
					#get return address from stack
					lw $ra, 0($sp) #load return address from stack
					addu $sp, $sp, 4 #restore the stack
					jr $ra #jump back to random_problem_generator.asm
		
