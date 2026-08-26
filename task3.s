#Task 3:
# int a = 5;
#  int b = 0 + 0;
#  a = b + 32;
#  int d = (a + b) - 5;
#  int e = (((a - d) + (b - a)) + d);
#  e = a + b + d + e;


li x5, 5                       #a = x5
li x6, 0                       #b = x21
li x20, 0                      #d = x22
                               #e = x23
add x21, x6, x20 #b=0+0              #(b-a) = x24
addi x5, x21, 32
add x22, x5, x21         #x22(d) = a+b
addi x22, x22, -5          #x22(d) = (a+b)-5
sub x23, x5, x22         #x23(e) = (a-d)
sub x24, x21, x5         # x24 = (b-a)
add x23, x23, x24
add x23, x23, x22        #  int e = (((a - d) + (b - a)) + d);
add x23, x5, x21         #  e = a + b + d + e;
add x23, x22, x23

end:
j end