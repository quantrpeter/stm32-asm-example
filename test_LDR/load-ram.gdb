# Load the RAM-linked ELF, then set the reset state without resetting again.
monitor reset halt
load
set $msp = (unsigned int)&stack_top
set $xpsr = 0x01000000
set $pc = (unsigned int)&reset_handler & ~1
set {unsigned int}0xe000ed08 = (unsigned int)&vector_table
