# Nios II/e. Road A is the main road, road B is the secondary road.
# LEDR[2:0] = A green/yellow/red; LEDR[5:3] = B green/yellow/red.
# r8 holds phase duration in 100 ms ticks, r7 the LED pattern.
    br start
.org 0x20
exception:
    ori r7, r0, 0x09
    stwio r7, 0x4810(r0)
    br exception

start:
    # Clear pending timeout and start periodic timer (START | CONT).
    stwio r0, 0x4840(r0)
    ori r2, r0, 6
    stwio r2, 0x4844(r0)
    br all_red_b

a_green:
    ori r7, r0, 0x0c
    ori r8, r0, 120
    ori r9, r0, 1
    br phase
a_yellow:
    ori r7, r0, 0x0a
    ori r8, r0, 20
    ori r9, r0, 2
    br phase
all_red_a:
    ori r7, r0, 0x09
    ori r8, r0, 10
    ori r9, r0, 3
    br phase
b_green:
    ori r7, r0, 0x21
    ori r8, r0, 60
    ori r9, r0, 4
    br phase
b_yellow:
    ori r7, r0, 0x11
    ori r8, r0, 20
    ori r9, r0, 5
    br phase
all_red_b:
    ori r7, r0, 0x09
    ori r8, r0, 10
    ori r9, r0, 0
phase:
    stwio r7, 0x4810(r0)
    stwio r0, 0x4840(r0)
wait_tick:
    ldwio r2, 0x4800(r0)
    andi r3, r2, 0x80
    bne r3, r0, mirror
    ldwio r2, 0x4840(r0)
    andi r2, r2, 1
    beq r2, r0, wait_tick
    stwio r0, 0x4840(r0)
    addi r8, r8, -1
    bne r8, r0, wait_tick
    beq r9, r0, a_green
    ori r2, r0, 1
    beq r9, r2, a_yellow
    ori r2, r0, 2
    beq r9, r2, all_red_a
    ori r2, r0, 3
    beq r9, r2, b_green
    ori r2, r0, 4
    beq r9, r2, b_yellow
    br all_red_b

mirror:
    stwio r2, 0x4810(r0)
    ldwio r2, 0x4800(r0)
    andi r3, r2, 0x80
    bne r3, r0, mirror
    br all_red_b

