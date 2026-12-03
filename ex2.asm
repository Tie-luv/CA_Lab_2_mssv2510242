.data
    prompt_a: .asciiz "\na="
    prompt_b: .asciiz "b="
    prompt_c: .asciiz "GCD="    
    prompt_d: .asciiz ", LCM="
    prompt_invalid: .asciiz "Invalid"

.text
.globl main

main:
    # --- 1. Nhập số a ---
    li   $v0, 4              # syscall in chuỗi
    la   $a0, prompt_a
    syscall

    li   $v0, 5              # syscall đọc số nguyên
    syscall
    move $s0, $v0            # Lưu giá trị a vào $s0
     
     slt $t8, $zero, $s0
     beq $t8, $zero, invalid_case
     
    # --- 2. Nhập số b ---
    li   $v0, 4              # syscall in chuỗi
    la   $a0, prompt_b
    syscall
    

    li   $v0, 5              # syscall đọc số nguyên
    syscall
    move $s1, $v0            # Lưu giá trị b vào $s1
   
    slt $t8, $zero, $s1
     beq $t8, $zero, invalid_case
   
    move $a0, $s0
    move $a1, $s1
    jal gcd
    
     beq $v0, $zero, invalid_case
    mul $s0, $s0, $s1
    div  $s0, $v0     
    mflo $s0          
    move $s1, $v0
    #s0 la LCM con s1 la GCD
   
    
    slt $t1, $s1, $zero 
    beq $t1, $zero, print
    sub $s1, $zero, $s1
   
    
  print: 
     li   $v0, 4              # syscall in chuỗi
    la   $a0, prompt_c
    syscall
    
    li   $v0, 1
    move $a0, $s1        # In giá trị GCD
    syscall
    
    li   $v0, 4              # syscall in chuỗi
    la   $a0, prompt_d
    syscall
    
    slt $t1, $s0, $zero 
    beq $t1, $zero, print_LCM
    sub $s0, $zero, $s0
    
print_LCM: 
    li   $v0, 1
    move $a0, $s0        # In giá trị LCM
    syscall
    
   
    # 5. Thoát chương trình
    li   $v0, 10
    syscall
    
gcd:
  addi $sp, $sp, -4
  sw $ra, 0($sp)
  
  beq $a1, $zero, base_case
  
   div $a0, $a1     
   add $a0, $zero, $a1
   mfhi $a1
   
   jal gcd
  
  
  lw $ra, 0($sp)
  addi $sp, $sp, 4
  jr $ra
  
base_case:
  move $v0, $a0
  lw $ra, 0($sp)
  addi $sp, $sp, 4
  jr $ra
  
invalid_case: 
     li   $v0, 4              # syscall in chuỗi
    la   $a0, prompt_invalid
    syscall
    j main
