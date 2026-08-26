#Task 4:
main:
# store x10 as unsigned integer at address 0x100
li x10, 0x78786464
sw x10, 0x100(x0)

# store x11 as unsigned integer at address 0x1F0
li x11, 0xA8A81919
sw x11, 0x1F0(x0)

# load an unsigned short integer(two bytes) from address 0x100 in x12
lhu x12, 0x100(x0)

#load a short integer from address 0x1F0 in register x13:
lh x13, 0x1F0(x0)

#load a signed character from address 0x1F0 in register x14:
lb x14, 0x1F0(x0)

end:
j end