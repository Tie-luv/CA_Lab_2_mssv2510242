.data
    prompt:         .asciiz "\nEnter a non-negative integer: "
    error_msg:      .asciiz "\nA factorial for your number can not be found !"

.text
.globl main

main: 
    li   $v0, 4
    la   $a0, prompt
    syscall

    li   $v0, 5
    syscall
    move $s0, $v0         

    bltz $s0, invalid_input 


    move $a0, $s0         
    jal  factorial_rec     
    move $t0, $v0         

print_result:
    # In kết quả giai thừa
    li   $v0, 1
    move $a0, $t0
    syscall

    j    exit


factorial_rec:
    # Tạo stack frame: lưu $ra và giá trị hiện tại của $a0
    addi $sp, $sp, -8
    sw   $ra, 4($sp)
    sw   $a0, 0($sp)

    # Base case
    li   $t1, 1
    ble  $a0, $t1, base_case
   
    # Recursive call: gọi factorial(n - 1)
    addi $a0, $a0, -1       # $a0 = n - 1
    jal  factorial_rec    

   
    lw   $a0, 0($sp)       
    mul  $v0, $v0, $a0      # $v0 = n * (n - 1)!

    
    lw   $ra, 4($sp)
    addi $sp, $sp, 8
    jr   $ra

base_case:
    li   $v0, 1            
    lw   $ra, 4($sp)
    addi $sp, $sp, 8
    jr   $ra

invalid_input:
    li   $v0, 4
    la   $a0, error_msg
    syscall

exit:
    li   $v0, 10
    syscall