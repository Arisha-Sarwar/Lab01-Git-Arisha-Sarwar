.data
.data 0x100
a: .byte 1, 2, 3, 4          # Array a (bytes)

.data 0x200
b: .half 10, 20, 30, 40      # Array b (shorts)

.text
.globl main
main:
li x5, 0x100   #a
li x6, 0x200   #b
li x8, 0x300   #c
# i=0
lb x20, 0(x5)
lhu x21, 0(x6)
add x23, x20, x21
sw x23, 0(x8)
# i=1
lb x20, 1(x5)
lhu x21, 2(x6)
add x23, x20, x21
sw x23, 4(x8)
# i=2
lb x20, 2(x5)
lhu x21, 4(x6)
add x23, x20, x21
sw x23, 8(x8)
# i=3
lb x20, 3(x5)
lhu x21, 6(x6)
add x23, x20, x21
sw x23, 12(x8)

end:
j end


