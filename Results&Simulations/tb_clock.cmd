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

# ------------------------------------------
# SKENARIO 3: PENGUJIAN 3 SIKLUS PENUH (15 ke 0)
# Counter 4-bit butuh 16 clock untuk 1 siklus penuh
# ------------------------------------------
puts "--- 3. MULAI LOOP 3 SIKLUS (3x 15-0) ---"

# Loop Luar: Mengulang 3 kali (Siklus 1, 2, 3)
for {set siklus 1} {$siklus <= 3} {incr siklus} {
    
    puts "=== MASUK SIKLUS KE-$siklus ==="
    
    # Loop Dalam: 16 kali detak clock (karena 4-bit = 16 angka)
    for {set i 0} {$i < 16} {incr i} {
        
        # 1 Detak Clock (High lalu Low)
        l clk
        s 1
        h clk
        s 1
        
        # Tampilkan nilai output saat ini
        # [d Q] menampilkan nilai desimal dari vector Q
        puts "Siklus $siklus - Step $i : Q = [d Q]"
    }
}

puts "--- PENGUJIAN SELESAI ---"