.data
    nums:     .space 40           
    message:  .asciiz "\nPlease insert an element: "  
    message1: .asciiz "\nSecond largest value is "  
    message2: .asciiz ", found in index: "  
    invalid_mess: .asciiz "The second largest value can not be found!"  
    comma:    .asciiz ", "

.text
.globl main

main:

    li   $t0, 0             
    li   $t1, 10            
    la   $s0, nums           

loop_input:
    bge  $t0, $t1, pre_find_max

    # In thông báo nhắc nhập
    li   $v0, 4
    la   $a0, message
    syscall

    # Nhập số nguyên
    li   $v0, 5
    syscall

    # Lưu vào nums[i]
    sll  $t2, $t0, 2         # offset = i * 4
    add  $t2, $s0, $t2
    sw   $v0, 0($t2)

    addi $t0, $t0, 1
    j    loop_input


pre_find_max:
    # Khởi tạo $s1 (max1) và $s2 (max2) bằng giá trị âm vô cùng (-2147483648)
  
    lui  $s1, 0x8000
    lui  $s2, 0x8000
    lui  $s7, 0x8000
    li   $t0, 0              # i = 0

loop_find:
    bge  $t0, $t1, pre_print

    sll  $t2, $t0, 2
    add  $t2, $s0, $t2
    lw   $t3, 0($t2)         # $t3 = nums[i]

   
    slt  $t4, $s1, $t3
    bne  $t4, $zero, change_max

    # Nếu nums[i] == max1 -> bỏ qua (không xét làm max2)
    beq  $t3, $s1, continue_find


    slt  $t4, $s2, $t3
    bne  $t4, $zero, change_second_max

    j    continue_find

change_max:
    move $s2, $s1            # max2=max1
    move $s1, $t3            # max1=nums[i]
    j    continue_find

change_second_max:
    move $s2, $t3            # max2=nums[i]
    j    continue_find

continue_find:
    addi $t0, $t0, 1
    j    loop_find
    
pre_print:
    beq $s2,  $s7, invalid_case
    
    # In "\nSecond largest value is "
    li   $v0, 4
    la   $a0, message1
    syscall

    # In giá trị max 2
    li   $v0, 1
    move $a0, $s2
    syscall

    # In ", found in index: "
    li   $v0, 4
    la   $a0, message2
    syscall

    li   $t0, 0              # i = 0
    li   $t8, 0              # $t8 là cờ đếm số lượng index đã in (để xử lý dấu phẩy)

loop_print_idx:
    bge  $t0, $t1, done

    sll  $t2, $t0, 2
    add  $t2, $s0, $t2
    lw   $t3, 0($t2)         # $t3 = nums[i]

    # Nếu nums[i] != max2 thì bỏ qua
    bne  $t3, $s2, continue_print_idx

    # Nếu đây không phải là index đầu tiên được in ($t8 > 0), in dấu phẩy trước
    beqz $t8, print_first_match
    li   $v0, 4
    la   $a0, comma
    syscall

print_first_match:
    # In đúng chỉ số i ($t0)
    li   $v0, 1
    move $a0, $t0
    syscall

    addi $t8, $t8, 1        

continue_print_idx:
    addi $t0, $t0, 1
    j    loop_print_idx


done:
    li   $v0, 10
    syscall
    
  invalid_case:
    li   $v0, 4
    la   $a0, invalid_mess
    syscall
    j done