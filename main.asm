# Description: This program is related to the Binary Game shown in class! By using multiple modules/files,
# the game will go through 10 levels where each there are 'n' amount of randomly generated bin-to-dec or dec-to=bin question
# in level 'n'. This game is a perma-death version, meaning one wrong answer and the game ends, however 
# there is an option to start over, if wishes, to get a higher score. The game also uses sounds and
# graphics to make it more engaging and fun. 

.data
	#graphics
	welcome_msg:
	.ascii "\n"
	.ascii "                       +=================================================+\n"
	.ascii "                       |   *          .            +        .         '  |\n"
	.ascii "                       |.      +           '           *          .      |\n"
	.ascii "                       |   *     ,  WELCOME TO THE BINARY GAME         + |\n"
	.ascii "                       |      .       (perma-death version)     *   .    |\n"
	.ascii "                       |   '         .        *            +            *|\n"
	.ascii "                       | .    +           *       .   '       *     '    |\n"
	.asciiz "                       +=================================================+\n"
	game_over_msg: 
	.ascii "\n"
	.ascii "     +===========================================================================================+   \n"
	.ascii "     |   :::::::     ::::::    :::::  :::::  :::::::      ::::::    ::      ::  ::::::  ::::::   |   \n"
	.ascii "     |  ::    ::    ::    ::   :: ::  :: ::  ::          :::  :::   ::      ::  ::      ::   ::: |   \n"
	.ascii "     |  ::          ::    ::   ::  ::::  ::  ::         :::    :::   ::    ::   ::      ::   ::: |   \n"
	.ascii "     |  ::  ::::    ::::::::   ::   ::   ::  :::::      :::    :::    ::  ::    ::::    :::::::  |   \n"
	.ascii "     |  ::    ::    ::    ::   ::        ::  ::          :::  :::      ::::     ::      ::  ::   |   \n"
	.ascii "     |   :::::::    ::    ::   ::        ::  :::::::      ::::::        :::     ::::::  ::   ::  |   \n"
	.asciiz "     +===========================================================================================+   \n"
	congratulations_msg:
	.ascii "\n"
	.ascii "                       +=================================================+\n"
	.ascii "                       |   *          .            +        .         '  |\n"
	.ascii "                       |.      +           '           *          .      |\n"
	.ascii "                       |   *     ,    '   CONGRATULATIONS!    ,        * |\n" 
	.ascii "                       |             YOU'VE FINISHED THE GAME!      +    |\n"
	.ascii "                       |   '      *    .        *            +          *|\n"
	.ascii "                       | .    +           *       .   '        *     '   |\n"
	.asciiz "                       +=================================================+\n"
	
	top_border: .asciiz " * + .|   128   |    64   |    32   |    16   |    8    |    4    |    2    |    1    |. + *"
	border_line: .asciiz "----------------------------------------------------------------------------------------------"
	
	#game messages
	current_level: .asciiz "========================================== LEVEL: "
	level_complete_message: .asciiz "                                       -Level Complete!-"
	newline: .asciiz "\n"
	streak_msg: .asciiz "                               You've finished "
	streak_cont_msg: .asciiz " out of 10 levels!"
	goodjob_msg: .asciiz "                                           Good Job!"
	nice_msg: .asciiz "                                            Nice!"
	correct_msg: .asciiz "                                           Correct!"
	invalid_msg: .asciiz "                                   -Your input was invalid-  "
	restart_msg: "\n\n         IF YOU WOULD LIKE TO TRY AGAIN ENTER ANY CHARACTER THEN PRESS THE ENTER KEY\n         IF YOU WOULD LIKE TO QUIT THEN PRESS THE ENTER KEY"
	
	#game board attributes/display
	binary_array: .byte 0, 0, 0, 0, 0, 0, 0, 0
	double_space: .asciiz "   "
	single_space: .asciiz " "
	box_border: .asciiz   "      +-------------------------------------------------------------------------------+"
	dec_bin_line: .asciiz "      |    ?    |    ?    |    ?    |    ?    |    ?    |    ?    |    ?    |    ?    | = "
	dec_bin_question: .asciiz " = ?"
	bin_dec_answer: .space 10
	restart_answer: .space 3
	
	
	#user prompts
	dec_prompt: .asciiz "    Enter decimal: "
	bin_prompt: .asciiz "    Enter binary (8 digits): "
	
.text
.globl main
			
.include "SysCalls.asm"
main:
	#Initialize registers
	li $t7, 0 #$t7 = loop counter
	li $s3, 1 #$s3 = level counter 
	
	#print welcome msg
	li $v0, SysPrintString #$v0 = 4 to print
	la $a0, welcome_msg #load address of welcome msg
	syscall #print
	
	start_game: 
		#print current level
		li $v0, SysPrintString #$v0 = 4 to print
		la $a0, newline #load address of a newline
		syscall #print newline
		
		li $v0, SysPrintString #$v0 = 4 to print
		la $a0, newline #load address of a newline
		syscall #print newline
		
		li $v0, SysPrintString #$v0 = 4 to print
		la $a0, current_level #load address of "level" string
		syscall #print
	
		li $v0, SysPrintInt #$v0 = 1 to print
		move $a0, $s3 #load address of level counter
		syscall #print
		
		li $v0, SysPrintString #$v0 = 4 to print
		la $a0, newline #load address of a newline
		syscall #print newline
		
		li $v0, SysPrintString #$v0 = 4 to print
		la $a0, newline #load address of a newline
		syscall #print newline
		
		#print top border
		li $v0, SysPrintString #$v0 = 4
		la $a0, top_border #load address of top_border into $a0
		syscall #print string
		
		li $v0, SysPrintString #$v0 = 4 to print
		la $a0, newline #load address of a newline
		syscall #print newline
		
		li $v0, SysPrintString #$v0 = 4
		la $a0, border_line #load address of line
		syscall #print string
		
		li $v0, SysPrintString #$v0 = 4 to print
		la $a0, newline #load address of a newline
		syscall #print newline
		
		li $t7, 0 #reset problem counter for this level
		
		level_loop:
			beq $t7, $s3, increment_level_loop #if $t7 (loop counter) = $s3 (level counter)
			jal random_problem_generator #jump to the random generating problems
			
			beq $s7, $zero, game_over #if the user got the problem wrong, end game ($s7 boolean)
			addi $t7, $t7, 1 #increment problems solved
			j level_loop #loop back to give another problem
			
			increment_level_loop:
				li $v0, SysPrintString #$v0 = 4 to print
				la $a0, newline #load address of a newline
				syscall #print newline
			
				#print level complete message
				li $v0, SysPrintString #$v0 = 4
				la $a0, level_complete_message #load address of level complete message
				syscall
				
				addi $s3, $s3, 1 #add +1 to the level counter
				
				#check if game completed
				li $t0, 11 #use $t0 to compare level count, to check if game complete
				blt $s3, $t0, start_game # if level < 11, continue
				
				j congrats #if successfully completed 10 levels
				
			game_over:
				li $v0, SysPrintString #$v0 = 4 to print
				la $a0, newline #load address of a newline
				syscall #print newline
				
				#print welcome msg
				li $v0, SysPrintString #$v0 = 4 to print
				la $a0, game_over_msg #load address of game overmsg
				syscall #print
				
				jal defeat_sound #play incorrect sound
				
				li $v0, SysPrintString #$v0 = 4 to print
				la $a0, newline #load address of a newline
				syscall #print newline
				
				li $v0, SysPrintString #$v0 = 4
				la $a0, streak_msg #$a0 = address of streak message
				syscall #print message
				
				subi $s3, $s3, 1 #level completed = level counter - 1
				
				li $v0, SysPrintInt #$v0 = 1 to print
				move $a0, $s3 #load address of level counter
				syscall #print
				
				li $v0, SysPrintString #$v0 = 4
				la $a0, streak_cont_msg #$a0 = address of streak message
				syscall #print message
				
				li $v0, SysPrintString #$v0 = 4 to print
				la $a0, newline #load address of a newline
				syscall #print newline
				
				li $v0, SysPrintString #$v0 = 4 to print
				la $a0, box_border #load address of a box_border
				syscall #print border
				
				li $v0, SysPrintString #$v0 = 4
				la $a0, restart_msg #$a0 = address of restart msg
				syscall #print message
				
				li $v0, SysReadString #$v0 = 8
				la $a0, restart_answer #load address of restart_answer
				li $a1, 3 #3 characters max
				syscall #read
				
				lb $s5, 0($a0) #load the first character in the input
				
				bne $s5, 10, main #if first input /= to \n then jump back to main
				j exit #if input = \n then exit
				
			congrats:
				li $v0, SysPrintString #$v0 = 4
				la $a0, congratulations_msg #$a0 = address of congrats message
				syscall #print message
				
				jal victory_sound #play sound when player completes game
				
				
		exit:
			li $v0, SysExit #$v0 = 10 
			syscall #terminate program

.include "game_board_generator.asm"
.include "validating_dec_to_bin.asm"		
.include "validating_bin_to_dec.asm"
.include "sound_effects.asm"
