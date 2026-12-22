# Auto-placement & routing MUX 4:1 (Sky130A) - DRC=0 target
load mux4_auto
snap internal

set y_pmos 10.0
set y_nmos 0.0
set y_vdd  13.0
set y_gnd  -2.5
set cols {2.0 7.5 13.0 18.5 24.0 29.5 35.0 40.5}

array set track_y {
    S0  7.00
    S0B 6.40
    S1  5.80
    S1B 5.20
    A   4.60
    B   4.00
    Y   3.40
    I0  2.80
    I1  2.80
    I2  2.80
    I3  2.80
}

proc paint_rect {layer x1 y1 x2 y2} {
    set lx [expr {min($x1, $x2)}]
    set ly [expr {min($y1, $y2)}]
    set hx [expr {max($x1, $x2)}]
    set hy [expr {max($y1, $y2)}]
    box ${lx}um ${ly}um ${hx}um ${hy}um
    paint $layer
}

proc add_via1 {cx cy} {
    paint_rect via1 [expr {$cx - 0.13}] [expr {$cy - 0.13}] [expr {$cx + 0.13}] [expr {$cy + 0.13}]
    paint_rect m1   [expr {$cx - 0.18}] [expr {$cy - 0.18}] [expr {$cx + 0.18}] [expr {$cy + 0.18}]
    paint_rect m2   [expr {$cx - 0.18}] [expr {$cy - 0.18}] [expr {$cx + 0.18}] [expr {$cy + 0.18}]
}

proc place_dev {inst cell cx cy} {
    box ${cx}um ${cy}um ${cx}um ${cy}um
    getcell $cell child 0 0
    identify $inst
}

# 1. Rail Power VDD & GND
paint_rect m1 0.0 [expr {$y_vdd - 0.40}] 42.5 [expr {$y_vdd + 0.40}]
paint_rect m1 0.0 [expr {$y_gnd - 0.40}] 42.5 [expr {$y_gnd + 0.40}]

# 2. Bulk straps (li1 + viali)
foreach cx $cols {
    paint_rect li1   [expr {$cx - 0.25}] [expr {$y_pmos + 1.75}] [expr {$cx + 0.25}] [expr {$y_vdd + 0.25}]
    paint_rect viali [expr {$cx - 0.18}] [expr {$y_vdd - 0.18}]  [expr {$cx + 0.18}] [expr {$y_vdd + 0.18}]
    paint_rect li1   [expr {$cx - 0.25}] [expr {$y_gnd - 0.25}]  [expr {$cx + 0.25}] [expr {$y_nmos - 1.20}]
    paint_rect viali [expr {$cx - 0.18}] [expr {$y_gnd - 0.18}]  [expr {$cx + 0.18}] [expr {$y_gnd + 0.18}]
}

# 3. Placement & Routing 16 transistor (langsung sambung m1 ke m1 bawaan pcell)
set devices {
    {XM1  P 0 S0B S0  VDD}
    {XM2  N 0 S0B S0  GND}
    {XM3  P 1 S1B S1  VDD}
    {XM4  N 1 S1B S1  GND}
    {XM5  P 2 A   S0  I0 }
    {XM6  N 2 I0  S0B A  }
    {XM7  N 3 A   S0  I1 }
    {XM8  P 3 I1  S0B A  }
    {XM9  P 4 B   S0  I2 }
    {XM10 N 4 I2  S0B B  }
    {XM11 N 5 B   S0  I3 }
    {XM12 P 5 I3  S0B B  }
    {XM13 P 6 Y   S1  A  }
    {XM14 N 6 A   S1B Y  }
    {XM15 N 7 Y   S1  B  }
    {XM16 P 7 B   S1B Y  }
}

array set net_xs {}

foreach d $devices {
    lassign $d inst dtype col d_net g_net s_net
    set cx [lindex $cols $col]
    if {$dtype eq "P"} {
        set cy $y_pmos
        place_dev $inst sky130_fd_pr__pfet_01v8_VJT448 $cx $cy
        # Cap m1 pada pad gate bawah agar memenuhi met1.6 min area
        paint_rect m1 [expr {$cx - 0.19}] [expr {$cy - 1.45}] [expr {$cx + 0.19}] [expr {$cy - 1.22}]
        set pins [list \
            [list L [expr {$cx - 0.22}] $cy                  [expr {$cx - 1.65}] $d_net] \
            [list G $cx                 [expr {$cy + 1.32}]  [expr {$cx - 0.35}] $g_net] \
            [list R [expr {$cx + 0.22}] $cy                  [expr {$cx + 0.95}] $s_net] \
        ]
    } else {
        set cy $y_nmos
        place_dev $inst sky130_fd_pr__nfet_01v8_34VMYE $cx $cy
        # Cap m1 pada pad gate bawah agar memenuhi met1.6 min area
        paint_rect m1 [expr {$cx - 0.19}] [expr {$cy - 0.96}] [expr {$cx + 0.19}] [expr {$cy - 0.73}]
        set pins [list \
            [list L [expr {$cx - 0.22}] $cy                  [expr {$cx - 1.00}] $d_net] \
            [list G $cx                 [expr {$cy + 0.90}] [expr {$cx + 0.30}] $g_net] \
            [list R [expr {$cx + 0.22}] $cy                  [expr {$cx + 1.60}] $s_net] \
        ]
    }

    foreach p $pins {
        lassign $p side px py xl net
        if {$side eq "L"} {
            paint_rect m1 [expr {$xl - 0.18}] [expr {$py - 0.12}] [expr {$px + 0.06}] [expr {$py + 0.12}]
        } elseif {$side eq "R"} {
            paint_rect m1 [expr {$px - 0.06}] [expr {$py - 0.12}] [expr {$xl + 0.18}] [expr {$py + 0.12}]
        } else {
            paint_rect m1 [expr {min($px, $xl) - 0.18}] [expr {$py - 0.12}] [expr {max($px, $xl) + 0.18}] [expr {$py + 0.12}]
        }
        add_via1 $xl $py
        if {$net eq "VDD"} {
            paint_rect m2 [expr {$xl - 0.11}] $py [expr {$xl + 0.11}] $y_vdd
            add_via1 $xl $y_vdd
        } elseif {$net eq "GND"} {
            paint_rect m2 [expr {$xl - 0.11}] $y_gnd [expr {$xl + 0.11}] $py
            add_via1 $xl $y_gnd
        } else {
            set ty $track_y($net)
            paint_rect m2 [expr {$xl - 0.11}] [expr {min($py, $ty)}] [expr {$xl + 0.11}] [expr {max($py, $ty)}]
            add_via1 $xl $ty
            lappend net_xs($net) $xl
        }
    }
}

# 4. Bus horizontal m1
foreach net [array names net_xs] {
    set xs [lsort -real $net_xs($net)]
    set x1 [lindex $xs 0]
    set x2 [lindex $xs end]
    set ty $track_y($net)
    paint_rect m1 [expr {$x1 - 0.18}] [expr {$ty - 0.11}] [expr {$x2 + 0.18}] [expr {$ty + 0.11}]
}

# 5. Label & Port Pin
proc add_port {name x y layer} {
    box [expr {$x - 0.15}]um [expr {$y - 0.10}]um [expr {$x + 0.15}]um [expr {$y + 0.10}]um
    label $name FreeSans 0.25um 0 0 0 center $layer
    port make
}

add_port VDD 1.0 $y_vdd m1
add_port GND 1.0 $y_gnd m1
foreach p {S0 S1 I0 I1 I2 I3 Y} {
    set xs [lsort -real $net_xs($p)]
    set xm [expr {([lindex $xs 0] + [lindex $xs end]) / 2.0}]
    add_port $p $xm $track_y($p) m1
}

foreach n {S0B S1B A B} {
    set xs [lsort -real $net_xs($n)]
    set xm [expr {([lindex $xs 0] + [lindex $xs end]) / 2.0}]
    box [expr {$xm - 0.15}]um [expr {$track_y($n) - 0.10}]um [expr {$xm + 0.15}]um [expr {$track_y($n) + 0.10}]um
    label $n FreeSans 0.20um 0 0 0 center m1
}

select top cell
expand
view
save mux4_auto
drc check
drc catchup
