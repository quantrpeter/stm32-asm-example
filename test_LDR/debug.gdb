target extended-remote | openocd -f openocd.cfg -c "gdb_port pipe; log_output /dev/stderr"
source load-ram.gdb
display/i $pc
frame
