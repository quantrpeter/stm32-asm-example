ENTRY(reset_handler)

stack_top = 0x20020000;

SECTIONS
{
    . = image_base;
    vector_table = .;
    .vectors : { KEEP(*(.vectors)) }
    .text : { *(.text*) }
    data1 = .;
    mydata : { *(.mydata) }
}
