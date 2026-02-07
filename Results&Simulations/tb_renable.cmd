# ==========================================
# IRSIM TESTBENCH: 3 CYCLES (15-0) CHECK
# ==========================================

# 1. SETUP
# ------------------------------------------
stepsize 1000
analyzer clk rst enable q\[3\] q\[2\] q\[1\] q\[0\]
vector Q q\[3\] q\[2\] q\[1\] q\[0\]
ana Q

# Power Supply
h VPWR; l VGND
h vccd1; l vssd1
h Vdd; l Gnd
h VPB; l VNB

# ------------------------------------------
# SKENARIO 1: RESET AWAL
# ------------------------------------------
puts "--- 1. RESET ---"
l clk
h enable
h rst     ; # Reset Aktif
s 1

# Clock saat reset (pembersihan state)
h clk; s 1; l clk; s 1
h clk; s 1; l clk; s 1

puts "Status Setelah Reset: Q = [d Q]"

# ------------------------------------------
# SKENARIO 2: PERSIAPAN MENGHITUNG
# ------------------------------------------
puts "--- 2. PERSIAPAN COUNTING ---"
# PENTING: Matikan Reset agar counter bisa jalan
l rst     
h enable
h clk  
s 1
l clk; s 1; h clk; s 1
l rst
l clk; s 1; h clk; s 1
l enable
l clk; s 1; h clk; s 1
l clk; s 1; h clk; s 1
h enable
l clk; s 1; h clk; s 1
l clk; s 1; h clk; s 1
l clk; s 1; h clk; s 1
l clk; s 1; h clk; s 1
l clk; s 1; h clk; s 1
h rst
l clk; s 1; h clk; s 1

puts "--- PENGUJIAN SELESAI ---"