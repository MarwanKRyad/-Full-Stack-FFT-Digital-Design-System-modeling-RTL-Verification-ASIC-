vlib work
vlog -f src_files.list +define+SIM +cover=bcesxf -covercells
vsim -coverage -voptargs=+acc work.top 
add wave /top/inter_type/*
coverage save FFT.ucdb -onexit 
run -all
