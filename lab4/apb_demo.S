# Nios II/e writes four words through the Avalon-MM -> APB bridge.
# On success the selected actual read-back byte is displayed on LEDR[7:0].
    br start
.org 0x20
exception:
    br failed

start:
    ori r8, r0, 20
    orhi r9, r0, 0x0501
    ori r9, r9, 0x2005
    orhi r10, r0, 0x544f
    ori r10, r10, 0x4d42
    orhi r11, r0, 0x4d49
    ori r11, r11, 0x4b48
    stwio r8, 0x4830(r0)
    stwio r9, 0x4834(r0)
    stwio r10, 0x4838(r0)
    stwio r11, 0x483c(r0)
    ldwio r2, 0x4830(r0)
    bne r2, r8, failed
    ldwio r2, 0x4834(r0)
    bne r2, r9, failed
    ldwio r2, 0x4838(r0)
    bne r2, r10, failed
    ldwio r2, 0x483c(r0)
    bne r2, r11, failed

display:
    ldwio r2, 0x4800(r0)
    andi r3, r2, 3
    ldwio r4, 0x4830(r0)
    beq r3, r0, byte_select
    addi r3, r3, -1
    ldwio r4, 0x4834(r0)
    beq r3, r0, byte_select
    addi r3, r3, -1
    ldwio r4, 0x4838(r0)
    beq r3, r0, byte_select
    ldwio r4, 0x483c(r0)
byte_select:
    srli r3, r2, 2
    andi r3, r3, 3
shift_byte:
    beq r3, r0, show
    srli r4, r4, 8
    addi r3, r3, -1
    br shift_byte
show:
    stwio r4, 0x4810(r0)
    br display

failed:
    ori r2, r0, 0xff
    stwio r2, 0x4810(r0)
    br failed
