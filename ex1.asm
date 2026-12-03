.data
    nums: .space 20             
    message1: .asciiz "\nInput number  ["  
    msg_end:  .asciiz "]: "         
    space:  .asciiz " "
.text
.globl main

main:
    # --- Khởi tạo các biến lặp và địa chỉ mảng ---
    addi $t0, $zero, 0              
    addi $t1, $zero, 5
    addi $t7, $zero, 0              
    la $s0, nums  
    li $s1,4                  
    
loop:
    # --- Kiểm tra điều kiện lặp nhập mảng (i < 5) ---
    slt $t2, $t0, $t1              
    beq $t2, $zero, print_loop           
    
    # In "Input number  ["
    li $v0, 4                       
    la $a0, message1                
    syscall
    
    # In chỉ số i
    li $v0, 1                       
    move $a0, $t0                   
    syscall
    
    # In "]: "
    li $v0, 4                       
    la $a0, msg_end                 
    syscall
    
    
    li $v0, 5                       
    syscall                         

    sll $t2, $t0, 2                 
    add $t2, $s0, $t2          
   
   div $v0,$s1      # Thực hiện: $rs / $rt
   mflo $t3          # $s0 = lo = 3 (thương)
   mfhi $t4          # $s1 = hi = 2 (dư)
   slt $t8, $t4,$zero
   bne $t8,$zero, negative_case
  
 continue: 
   bne $t4, $zero, round
 save_val: 
    sw $v0, 0($t2)                  
    
    addi $t0, $t0, 1                
    j loop
    
 round:
   sub $t6, $s1,$t4
   slt $t5, $t6,$t4
   
   bne $t5, $zero,  round_up
   sub $v0, $v0, $t4 #lam tron xuong 
   j  save_val
   
 round_up:
   add $v0, $v0, $t6 #lam tron len
   j save_val
   
print_loop:
    beq $t7, $t1, exit

    sll $t3, $t7, 2
    add $t3, $s0, $t3
    lw  $a0, 0($t3)         # Load nums[i]

    li $v0, 1               # In số nguyên
    syscall

    li $v0, 4               # In khoảng trắng
    la $a0, space
    syscall

    addi $t7, $t7, 1
    j print_loop

exit:
    li $v0, 10              # Thoát chương trình
    syscall

negative_case:
    add $t4, $t4,$s1 
   j continue