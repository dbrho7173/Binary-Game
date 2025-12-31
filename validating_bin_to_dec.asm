.globl validating_bin_to_dec

#$s6 has user's decimal input
# binary_array has the correct binary

	validating_bin_to_dec:
		#store return address on stack
		subu $sp, $sp, 4 #create space on stack
		sw $ra, 0($sp) #store return address
		
		#validate that user input is in valid range (0-255)
		blt $s6, 0, invalid_range #if input < 0, invalid
		bgt $s6, 255, invalid_range #or input > 255, invalid
		
		la $t0, binary_array #$t0 contains the binary_array
		li $t1, 0 #$t1 = counts the decimal of the randomly generated binary number
		li $t2, 128 #(2^7)
		li $t3, 0 #$t3 = counter for the loop
		
		calculate_decimal:
			bge $t3, 8, check_decimal #when finished calulating the decimal of the binary array
			lb $t4, 0($t0) #load binary digit
			beq $t4, 1, add_decimal
			j next_bin_digit
			
			add_decimal:
				add $t1, $t1, $t2 #add the current weight of the position of the binary digit
			
			next_bin_digit:
				srl $t2, $t2, 1 #shift right logical which is $t2 / 2
				addi $t0, $t0, 1 #add address of binary array to next byte digit
				addi $t3, $t3, 1 #increment counter for the loop
				
				j calculate_decimal #jump back to check the remaining binary digits
				
			invalid_range:
				
				li $v0, SysPrintString #$v0 = 4
				la $a0, invalid_msg #store address of invalid msg
				syscall #print
				
				li $s7, 0 # boolean set to 0 (false)
				
				jr $ra #jump back to game_board_generator
				
		check_decimal:
			#compare calculated decimal value with user input
			beq $t1, $s6, correct_bin_to_dec #if $t1 = $s6 then jump
			li $s7, 0 # $s7 = a boolean for incorrect answer
			
			jr $ra #jump back to game_board_generator.asm
		
		correct_bin_to_dec:
			#generate random success message
			li $v0, SysRandIntRange #$v0 = 42
			li $a1, 3 #random int from 0 - 2
			syscall #$a0 contains random int
			
			beq $a0, 0, msg_bin_one #if random number = 0
			beq $a0, 1, msg_bin_two #if random number = 1
			beq $a0, 2, msg_bin_three #if random number = 2
			
				msg_bin_one:
					li $v0, SysPrintString #$v0 = 4
					la $a0, nice_msg #store address of msg
					syscall #print
					
					j correct_bin_continue #jump down
				msg_bin_two:
					li $v0, SysPrintString #$v0 = 4
					la $a0, goodjob_msg #store address of msg
					syscall #print
					
					j correct_bin_continue #jump down
				msg_bin_three:
					li $v0, SysPrintString #$v0 = 4
					la $a0, correct_msg #store address of msg
					syscall #print
			
		correct_bin_continue:
			li $s7, 1 # $s7 = a boolean for correct answer
			
			jal coin_sound #play correct sound
			
			#get return address from stack
			lw $ra, 0($sp) #load return address from stack
			addu $sp, $sp, 4 #restore the stack
			jr $ra #jump back to game_board_generator.asm
