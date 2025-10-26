	#-------------------------------
	#	DIMITRIOS ANTONIOU p3230011
	#	file: Homework1
	#------------------------------
			.text
            .globl __start    
__start:
			li $v0, 5            #A: Read an integer number
			syscall
			move $t0, $v0        # Save the input number to $t0

   
			blez $t0, exit       # If number <= 0, exit
			li $t1, 10000
			bge $t0, $t1, exit   # If number >= 10000, exit

			
			div $t1, $t0, 1000   # t1 = thousands
			rem $t6, $t0, 1000   # t6 = remaining after dividing by 1000
			div $t2, $t6, 100    # t2 = hundreds
			rem $t7, $t6, 100    # t7 = remaining after dividing by 100
			div $t3, $t7, 10     # t3 = tens
			rem $t4, $t7, 10     # t4 = units

			
			addi $t1, $t1, 7     # t1 = (t1 + 7)
			rem $t1, $t1, 10     # t1 = t1 mod 10

			addi $t2, $t2, 7     # t2 = (t2 + 7)
			rem $t2, $t2, 10     # t2 = t2 mod 10

			addi $t3, $t3, 7     # t3 = (t3 + 7)
			rem $t3, $t3, 10     # t3 = t3 mod 10

			addi $t4, $t4, 7     # t4 = (t4 + 7)
			rem $t4, $t4, 10     # t4 = t4 mod 10

								 # Swap 
			move $t8, $t1        # Temporarily store t1 in t8
			move $t1, $t3        # t1 = t3
			move $t3, $t8        # t3 = t8

			move $t9, $t2        # Temporarily store t2 in t9
			move $t2, $t4        # t2 = t4
			move $t4, $t9        # t4 = t9

			
			li $t10, 0
			mul $t10, $t1, 1000  # Add thousands 
			mul $t11, $t2, 100   # Add hundreds 
			mul $t12, $t3, 10    # Add tens 
			add $t10, $t10, $t11
			add $t10, $t10, $t12
			add $t10, $t10, $t4  # Add units 

			
			move $a0, $t10       
			li $v0, 1            #print 
			syscall
            
			li $v0, 5            #B: read a cryptointeger number
            syscall
            move $t0, $v0        # saving this to $t0

            blez $t0, exit       # if <= 0, exit
            li $t1, 10000
            bge $t0, $t1, exit   # if >= 10000, exit

            
            div $t1, $t0, 1000   # t1 = thousands
            rem $t6, $t0, 1000   # t6 = remaining after dividing by 1000
            div $t2, $t6, 100    # t2 = hundreds
            rem $t7, $t6, 100    # t7 = remaining after dividing by 100
            div $t3, $t7, 10     # t3 = tens
            rem $t4, $t7, 10     # t4 = units

            
            addi $t1, $t1, -3    # t1 = (t1 - 3)
            rem $t1, $t1, 10     # t1 = t1 mod 10

            addi $t2, $t2, -3    # t2 = (t2 - 3)
            rem $t2, $t2, 10     # t2 = t2 mod 10

            addi $t3, $t3, -3    # t3 = (t3 - 3)
            rem $t3, $t3, 10     # t3 = t3 mod 10

            addi $t4, $t4, -3    # t4 = (t4 - 3)
            rem $t4, $t4, 10     # t4 = t4 mod 10

            
            move $t8, $t1        # t1 = t8
            move $t1, $t3        # t1 = t3
            move $t3, $t8        # t3 = t8

            move $t9, $t2        # t2 = t9
            move $t2, $t4        # t2 = t4
            move $t4, $t9        # t4 = t9

            
            li $t10, 0
            mul $t10, $t1, 1000  # t10 = t1 * 1000
            mul $t11, $t2, 100   # t11 = t2 * 100
            mul $t12, $t3, 10    # t12 = t3 * 10
            add $t10, $t10, $t11
            add $t10, $t10, $t12
            add $t10, $t10, $t4  # t10 is the first input number

            move $a0, $t10       # copy the input number to a0 
            li $v0, 1            # print
            syscall

exit:
			li $v0, 10           # Exit the program
			syscall
