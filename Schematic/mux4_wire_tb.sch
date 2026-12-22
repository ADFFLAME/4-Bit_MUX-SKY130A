v {xschem version=3.4.5 file_version=1.2
}
G {}
K {}
V {}
S {}
E {}
T {MUX 4:1 (1 bit) - pohon transmission gate, sky130 (sambungan sinyal pakai wire)
S1 S0 = 00 -> I0, 01 -> I1, 10 -> I2, 11 -> I3} -320 -820 0 0 0.5 0.5 {}
T {Inverter S0 -> S0B} 140 -740 0 0 0.35 0.35 {}
T {MUX A (S0)} 400 -520 0 0 0.35 0.35 {}
T {MUX B (S0)} 400 -160 0 0 0.35 0.35 {}
T {MUX C (S1)} 780 -380 0 0 0.35 0.35 {}
T {Inverter S1 -> S1B} 140 250 0 0 0.35 0.35 {}
C {sky130_fd_pr/pfet_01v8.sym} 200 -650 0 0 {name=M1
W=2
L=0.15
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/nfet_01v8.sym} 200 -530 0 0 {name=M2
W=1
L=0.15
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {devices/lab_pin.sym} 220 -680 0 1 {name=p1 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} 220 -650 0 1 {name=p2 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} 220 -530 0 1 {name=p3 sig_type=std_logic lab=GND}
C {devices/lab_pin.sym} 220 -500 0 1 {name=p4 sig_type=std_logic lab=GND}
N 180 -650 180 -530 {lab=}
N 220 -620 220 -560 {lab=}
C {sky130_fd_pr/pfet_01v8.sym} 200 330 0 0 {name=M3
W=2
L=0.15
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/nfet_01v8.sym} 200 450 0 0 {name=M4
W=1
L=0.15
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {devices/lab_pin.sym} 220 300 0 1 {name=p5 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} 220 330 0 1 {name=p6 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} 220 450 0 1 {name=p7 sig_type=std_logic lab=GND}
C {devices/lab_pin.sym} 220 480 0 1 {name=p8 sig_type=std_logic lab=GND}
N 180 330 180 450 {lab=}
N 220 360 220 420 {lab=}
C {sky130_fd_pr/pfet_01v8.sym} 400 -400 0 0 {name=M5
W=2
L=0.15
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/nfet_01v8.sym} 540 -400 0 1 {name=M6
W=1
L=0.15
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {devices/lab_pin.sym} 420 -400 0 1 {name=p9 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} 520 -400 0 0 {name=p10 sig_type=std_logic lab=GND}
N 420 -430 520 -430 {lab=}
N 420 -370 520 -370 {lab=}
C {sky130_fd_pr/nfet_01v8.sym} 400 -250 0 0 {name=M7
W=1
L=0.15
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/pfet_01v8.sym} 540 -250 0 1 {name=M8
W=2
L=0.15
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {devices/lab_pin.sym} 420 -250 0 1 {name=p11 sig_type=std_logic lab=GND}
C {devices/lab_pin.sym} 520 -250 0 0 {name=p12 sig_type=std_logic lab=VDD}
N 420 -280 520 -280 {lab=}
N 420 -220 520 -220 {lab=}
C {sky130_fd_pr/pfet_01v8.sym} 400 -50 0 0 {name=M9
W=2
L=0.15
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/nfet_01v8.sym} 540 -50 0 1 {name=M10
W=1
L=0.15
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {devices/lab_pin.sym} 420 -50 0 1 {name=p13 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} 520 -50 0 0 {name=p14 sig_type=std_logic lab=GND}
N 420 -80 520 -80 {lab=}
N 420 -20 520 -20 {lab=}
C {sky130_fd_pr/nfet_01v8.sym} 400 100 0 0 {name=M11
W=1
L=0.15
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/pfet_01v8.sym} 540 100 0 1 {name=M12
W=2
L=0.15
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {devices/lab_pin.sym} 420 100 0 1 {name=p15 sig_type=std_logic lab=GND}
C {devices/lab_pin.sym} 520 100 0 0 {name=p16 sig_type=std_logic lab=VDD}
N 420 70 520 70 {lab=}
N 420 130 520 130 {lab=}
C {sky130_fd_pr/pfet_01v8.sym} 800 -250 0 0 {name=M13
W=2
L=0.15
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/nfet_01v8.sym} 940 -250 0 1 {name=M14
W=1
L=0.15
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {devices/lab_pin.sym} 820 -250 0 1 {name=p17 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} 920 -250 0 0 {name=p18 sig_type=std_logic lab=GND}
N 820 -280 920 -280 {lab=}
N 820 -220 920 -220 {lab=}
C {sky130_fd_pr/nfet_01v8.sym} 800 -100 0 0 {name=M15
W=1
L=0.15
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/pfet_01v8.sym} 940 -100 0 1 {name=M16
W=2
L=0.15
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {devices/lab_pin.sym} 820 -100 0 1 {name=p19 sig_type=std_logic lab=GND}
C {devices/lab_pin.sym} 920 -100 0 0 {name=p20 sig_type=std_logic lab=VDD}
N 820 -130 920 -130 {lab=}
N 820 -70 920 -70 {lab=}
N 380 -400 380 -250 {lab=}
N 560 -400 560 -250 {lab=}
N 380 -250 380 -50 {lab=}
N 560 -250 560 -50 {lab=}
N 380 -50 380 100 {lab=}
N 560 -50 560 100 {lab=}
N 780 -250 780 -100 {lab=}
N 960 -250 960 -100 {lab=}
N -100 -590 180 -590 {lab=}
N 140 -590 140 -400 {lab=}
N 140 -400 380 -400 {lab=}
N 220 -590 560 -590 {lab=}
N 560 -590 560 -400 {lab=}
N -100 390 180 390 {lab=}
N 140 390 140 260 {lab=}
N 140 260 780 260 {lab=}
N 780 260 780 -100 {lab=}
N 220 390 960 390 {lab=}
N 960 390 960 -100 {lab=}
N -100 -470 470 -470 {lab=}
N 470 -470 470 -430 {lab=}
N -100 -190 470 -190 {lab=}
N 470 -190 470 -220 {lab=}
N -200 -110 470 -110 {lab=}
N 470 -110 470 -80 {lab=}
N -100 160 470 160 {lab=}
N 470 160 470 130 {lab=}
N 470 -370 470 -280 {lab=}
N 470 -325 870 -325 {lab=}
N 870 -325 870 -280 {lab=}
N 470 -20 470 70 {lab=}
N 470 25 870 25 {lab=}
N 870 25 870 -70 {lab=}
N 870 -220 870 -130 {lab=}
N 870 -175 1100 -175 {lab=}
C {devices/capa.sym} 1100 -145 0 0 {name=C1
m=1
value=10f
footprint=1206
device="ceramic capacitor"}
C {devices/lab_pin.sym} 1100 -115 0 1 {name=p21 sig_type=std_logic lab=GND}
C {devices/lab_pin.sym} 1100 -175 0 1 {name=p22 sig_type=std_logic lab=Y}
C {devices/lab_pin.sym} 470 -325 0 1 {name=p23 sig_type=std_logic lab=A}
C {devices/lab_pin.sym} 470 25 0 1 {name=p24 sig_type=std_logic lab=B}
C {devices/lab_pin.sym} 220 -590 0 1 {name=p25 sig_type=std_logic lab=S0B}
C {devices/lab_pin.sym} 220 390 0 1 {name=p26 sig_type=std_logic lab=S1B}
C {devices/vsource.sym} -100 -560 0 0 {name=VS0 value="pulse(0 1.8 0 50p 50p 19.95n 40n)" savecurrent=false}
C {devices/lab_pin.sym} -100 -590 0 0 {name=p27 sig_type=std_logic lab=S0}
C {devices/lab_pin.sym} -100 -530 0 0 {name=p28 sig_type=std_logic lab=GND}
C {devices/vsource.sym} -100 -440 0 0 {name=VI0 value="pulse(0 1.8 0 50p 50p 1.95n 4n)" savecurrent=false}
C {devices/lab_pin.sym} -100 -470 0 0 {name=p29 sig_type=std_logic lab=I0}
C {devices/lab_pin.sym} -100 -410 0 0 {name=p30 sig_type=std_logic lab=GND}
C {devices/vsource.sym} -100 -160 0 0 {name=VI1 value="pulse(0 1.8 0 50p 50p 3.95n 8n)" savecurrent=false}
C {devices/lab_pin.sym} -100 -190 0 0 {name=p31 sig_type=std_logic lab=I1}
C {devices/lab_pin.sym} -100 -130 0 0 {name=p32 sig_type=std_logic lab=GND}
C {devices/vsource.sym} -200 -80 0 0 {name=VI2 value="pulse(0 1.8 0 50p 50p 7.95n 16n)" savecurrent=false}
C {devices/lab_pin.sym} -200 -110 0 0 {name=p33 sig_type=std_logic lab=I2}
C {devices/lab_pin.sym} -200 -50 0 0 {name=p34 sig_type=std_logic lab=GND}
C {devices/vsource.sym} -100 190 0 0 {name=VI3 value="pulse(0 1.8 0 50p 50p 4.95n 10n)" savecurrent=false}
C {devices/lab_pin.sym} -100 160 0 0 {name=p35 sig_type=std_logic lab=I3}
C {devices/lab_pin.sym} -100 220 0 0 {name=p36 sig_type=std_logic lab=GND}
C {devices/vsource.sym} -100 420 0 0 {name=VS1 value="pulse(0 1.8 0 50p 50p 39.95n 80n)" savecurrent=false}
C {devices/lab_pin.sym} -100 390 0 0 {name=p37 sig_type=std_logic lab=S1}
C {devices/lab_pin.sym} -100 450 0 0 {name=p38 sig_type=std_logic lab=GND}
C {devices/vsource.sym} -320 -560 0 0 {name=VDD1 value=1.8 savecurrent=false}
C {devices/lab_pin.sym} -320 -590 0 0 {name=p39 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} -320 -530 0 0 {name=p40 sig_type=std_logic lab=GND}
C {sky130_fd_pr/corner.sym} -300 600 0 0 {name=CORNER only_toplevel=true corner=tt}
C {devices/code_shown.sym} 400 560 0 0 {name=SIM only_toplevel=false value="
.control
  save all
  tran 10p 80n
  plot v(s1)+12 v(s0)+10 v(i3)+8 v(i2)+6 v(i1)+4 v(i0)+2 v(y)
.endc
"}
