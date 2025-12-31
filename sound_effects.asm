.globl coin_sound
.globl defeat_sound
.globl victory_sound
#These sounds are mario themed

#correct answer
coin_sound:
	#save return address
	subu $sp, $sp, 4 #make 4 bytes of room of the stack
	sw $ra, 0($sp) #store return address
	
	#play the coin sound
	li $v0, SysMIDIOut #$v0 = 31
	li $a0, 83  #B
	li $a1, 100 #play for 100 ms
	li $a2, 0 #piano
	li $a3, 127 #volume
	syscall
	
	#pause between notes
	li $v0, SysSleep #$v0 = 32
	li $a0, 100 #sleep for 100 ms
	syscall #issue call
	
	#play the coin sound
	li $v0, SysMIDIOut #$v0 = 31
	li $a0, 88  #E
	li $a1, 200 #play for 200 ms
	li $a2, 0 #piano
	li $a3, 127 #volume
	syscall
	
	#restore return address
	lw $ra, 0($sp) #load the return address to register
	addu $sp, $sp, 4 #restore the stack
	jr $ra

#game over
defeat_sound:
	#save return address
	subu $sp, $sp, 4 #make 4 bytes of room of the stack
	sw $ra, 0($sp) #store return address
	
	li $v0, SysMIDIOut #$v0 = 31
	li $a0, 60  #C
	li $a1, 200 #play for 200 ms
	li $a2, 0 #piano
	li $a3, 100 #volume
	syscall
	
	#pause between notes
	li $v0, SysSleep #$v0 = 32
	li $a0, 200 #sleep for 200 ms
	syscall #issue call
	
	li $v0, SysMIDIOut #$v0 = 31
	li $a0, 65  #F
	li $a1, 200 #play for 200 ms
	li $a2, 0 #piano
	li $a3, 100 #volume
	syscall
	
	#pause between notes
	li $v0, SysSleep #$v0 = 32
	li $a0, 200 #sleep for 200 ms
	syscall #issue call
	
	li $v0, SysMIDIOut #$v0 = 31
	li $a0, 65  #F
	li $a1, 200 #play for 200 ms
	li $a2, 0 #piano
	li $a3, 100 #volume
	syscall
	
	#pause between notes
	li $v0, SysSleep #$v0 = 32
	li $a0, 200 #sleep for 200 ms
	syscall #issue call
	
	li $v0, SysMIDIOut #$v0 = 31
	li $a0, 65  #F
	li $a1, 200 #play for 200 ms
	li $a2, 0 #piano
	li $a3, 100 #volume
	syscall
	
	#pause between notes
	li $v0, SysSleep #$v0 = 32
	li $a0, 200 #sleep for 200 ms
	syscall #issue call
	
	li $v0, SysMIDIOut #$v0 = 31
	li $a0, 64  #E
	li $a1, 200 #play for 200 ms
	li $a2, 0 #piano
	li $a3, 100 #volume
	syscall
	
	#pause between notes
	li $v0, SysSleep #$v0 = 32
	li $a0, 200 #sleep for 200 ms
	syscall #issue call
	
	li $v0, SysMIDIOut #$v0 = 31
	li $a0, 62  #D
	li $a1, 200 #play for 200 ms
	li $a2, 0 #piano
	li $a3, 100 #volume
	syscall
	
	#pause between notes
	li $v0, SysSleep #$v0 = 32
	li $a0, 200 #sleep for 500 ms
	syscall #issue call
	
	li $v0, SysMIDIOut #$v0 = 31
	li $a0, 60  #C
	li $a1, 250 #play for 250 ms
	li $a2, 0 #piano
	li $a3, 100 #volume
	syscall
	
	#pause between notes
	li $v0, SysSleep #$v0 = 32
	li $a0, 250 #sleep for 250 ms
	syscall #issue call
	
	li $v0, SysMIDIOut #$v0 = 31
	li $a0, 55  #G
	li $a1, 250 #play for 250 ms
	li $a2, 0 #piano
	li $a3, 100 #volume
	syscall
	
	#pause between notes
	li $v0, SysSleep #$v0 = 32
	li $a0, 250 #sleep for 250 ms
	syscall #issue call
	
	li $v0, SysMIDIOut #$v0 = 31
	li $a0, 48  #G#
	li $a1, 250 #play for 250 ms
	li $a2, 0 #piano
	li $a3, 100 #volume
	syscall
	
	#restore return address
	lw $ra, 0($sp) #load the return address to register
	addu $sp, $sp, 4 #restore the stack
	jr $ra
	
#wins the whole game
victory_sound:
	#save return address
	subu $sp, $sp, 4 #make 4 bytes of room of the stack
	sw $ra, 0($sp) #store return address
	
	li $v0, SysMIDIOut #$v0 = 31
	li $a0, 67  #G
	li $a1, 250 #play for 250 ms
	li $a2, 0 #piano
	li $a3, 100 #volume
	syscall
	
	#pause between notes
	li $v0, SysSleep #$v0 = 32
	li $a0, 200 #sleep for 200 ms
	syscall #issue call
	
	li $v0, SysMIDIOut #$v0 = 31
	li $a0, 72  #C
	li $a1, 250 #play for 200 ms
	li $a2, 0 #piano
	li $a3, 100 #volume
	syscall
	
	#pause between notes
	li $v0, SysSleep #$v0 = 32
	li $a0, 200 #sleep for 200 ms
	syscall #issue call
	
	li $v0, SysMIDIOut #$v0 = 31
	li $a0, 76  #E
	li $a1, 250 #play for 250 ms
	li $a2, 0 #piano
	li $a3, 100 #volume
	syscall
	
	#pause between notes
	li $v0, SysSleep #$v0 = 32
	li $a0, 200 #sleep for 200 ms
	syscall #issue call
	
	li $v0, SysMIDIOut #$v0 = 31
	li $a0, 67  #G
	li $a1, 250 #play for 250 ms
	li $a2, 0 #piano
	li $a3, 100 #volume
	syscall
	
	#pause between notes
	li $v0, SysSleep #$v0 = 32
	li $a0, 200 #sleep for 200 ms
	syscall #issue call
	
	li $v0, SysMIDIOut #$v0 = 31
	li $a0, 72  #C
	li $a1, 250 #play for 200 ms
	li $a2, 0 #piano
	li $a3, 100 #volume
	syscall
	
	#pause between notes
	li $v0, SysSleep #$v0 = 32
	li $a0, 200 #sleep for 200 ms
	syscall #issue call
	
	li $v0, SysMIDIOut #$v0 = 31
	li $a0, 76  #E
	li $a1, 250 #play for 250 ms
	li $a2, 0 #piano
	li $a3, 100 #volume
	syscall
	
	#pause between notes
	li $v0, SysSleep #$v0 = 32
	li $a0, 200 #sleep for 200 ms
	syscall #issue call
	
	li $v0, SysMIDIOut #$v0 = 31
	li $a0, 79  #G
	li $a1, 400 #play for 500 ms
	li $a2, 0 #piano
	li $a3, 100 #volume
	syscall
	
	#pause between notes
	li $v0, SysSleep #$v0 = 32
	li $a0, 200 #sleep for 500 ms
	syscall #issue call
	
	li $v0, SysMIDIOut #$v0 = 31
	li $a0, 76  #E
	li $a1, 400 #play for 500 ms
	li $a2, 0 #piano
	li $a3, 100 #volume
	syscall
	
	#pause between notes
	li $v0, SysSleep #$v0 = 32
	li $a0, 200 #sleep for 500 ms
	syscall #issue call
	
	li $v0, SysMIDIOut #$v0 = 31
	li $a0, 72  #C
	li $a1, 250 #play for 250 ms
	li $a2, 0 #piano
	li $a3, 100 #volume
	syscall
	
	#restore return address
	lw $ra, 0($sp) #load the return address to register
	addu $sp, $sp, 4 #restore the stack
	jr $ra
	
	
