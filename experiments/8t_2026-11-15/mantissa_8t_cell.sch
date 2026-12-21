v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -110 30 -30 30 {lab=Q_bar}
N -360 -30 -150 -30 {lab=Q}
N -310 70 -110 70 {lab=Q_bar}
N 30 30 140 30 {lab=BLB}
N -310 -80 -310 70 {lab=Q_bar}
N -150 -80 -150 -30 {lab=Q}
N -440 -290 -440 -10 {lab=WL}
N 0 -290 0 -10 {lab=WL}
N -110 -220 -110 -110 {lab=VDD}
N -360 220 -110 220 {lab=GND}
N -320 120 -310 120 {lab=Q_bar}
N -360 -220 -360 -110 {lab=VDD}
N -320 -80 -310 -80 {lab=Q_bar}
N -360 -30 -360 30 {lab=Q}
N -410 30 -360 30 {lab=Q}
N -110 150 -110 220 {lab=GND}
N -110 -50 -110 30 {lab=Q_bar}
N -110 30 -110 70 {lab=Q_bar}
N -110 70 -110 90 {lab=Q_bar}
N -360 -50 -360 -30 {lab=Q}
N -150 -30 -150 120 {lab=Q}
N -420 120 -420 220 {lab=GND}
N -420 220 -360 220 {lab=GND}
N -110 120 -50 120 {lab=GND}
N -50 120 -50 220 {lab=GND}
N -110 220 -50 220 {lab=GND}
N 0 30 0 220 {lab=GND}
N -50 220 0 220 {lab=GND}
N -440 30 -440 220 {lab=GND}
N -440 220 -420 220 {lab=GND}
N -110 -80 -60 -80 {lab=VDD}
N -60 -220 -60 -80 {lab=VDD}
N -110 -220 -60 -220 {lab=VDD}
N -410 -80 -360 -80 {lab=VDD}
N -410 -220 -410 -80 {lab=VDD}
N -410 -220 -360 -220 {lab=VDD}
N -360 30 -360 90 {lab=Q}
N -420 120 -360 120 {lab=GND}
N -360 150 -360 220 {lab=GND}
N -310 70 -310 120 {lab=Q_bar}
N 360 20 360 60 {lab=Q}
N 390 120 470 120 {lab=LAS}
N 290 230 600 230 {lab=XMB}
N 290 120 290 230 {lab=XMB}
N 290 120 330 120 {lab=XMB}
N 310 -80 500 -80 {lab=Q}
N 310 -80 310 60 {lab=Q}
N 470 50 470 120 {lab=LAS}
N 690 140 690 170 {lab=GND}
N 690 50 690 80 {lab=LAC}
N 600 180 600 230 {lab=XMB}
N 630 50 630 140 {lab=LAC}
N 260 -20 290 -20 {lab=XM}
N 290 -20 330 -20 {lab=XM}
N 390 -20 470 -20 {lab=LAS}
N 270 60 310 60 {lab=Q}
N -440 -290 0 -290 {lab=WL}
N 310 60 360 60 {lab=Q}
N 360 60 360 80 {lab=Q}
N 520 140 570 140 {lab=GND}
N 600 100 600 140 {lab=GND}
N 550 100 600 100 {lab=GND}
N 520 100 520 140 {lab=GND}
N 360 120 360 190 {lab=GND}
N 360 190 520 190 {lab=GND}
N 520 140 520 190 {lab=GND}
N 360 -120 360 -20 {lab=VDD}
N 260 120 290 120 {lab=XMB}
N -600 30 -470 30 {lab=BL}
N 470 -20 470 50 {lab=LAS}
N -360 -220 -110 -220 {lab=VDD}
N 490 140 520 140 {lab=GND}
N 520 100 550 100 {lab=GND}
N 730 50 750 50 {lab=LAC}
N 630 50 690 50 {lab=LAC}
N 690 50 730 50 {lab=LAC}
N 630 50 630 140 {lab=LAC}
N 730 -50 730 -30 {lab=GND}
N 730 30 730 50 {lab=LAC}
N 460 50 470 50 {lab=LAS}
N 380 50 400 50 {lab=GND}
N 500 -80 600 -80 {lab=Q}
N 600 -80 600 -60 {lab=Q}
N 550 60 600 60 {lab=GND}
N 280 -180 280 -20 {lab=XM}
N 280 -200 620 -200 {lab=XM}
N 280 -200 280 -180 {lab=XM}
N 650 -160 700 -160 {lab=GND}
N 620 -160 620 -130 {lab=GND}
N 620 -130 670 -130 {lab=GND}
N 670 -160 670 -130 {lab=GND}
N 550 60 550 100 {lab=GND}
N 600 -20 600 60 {lab=GND}
N 570 -160 570 -20 {lab=#net1}
N 570 -160 590 -160 {lab=#net1}
N 630 -20 660 -20 {lab=LAC}
N 660 -20 660 50 {lab=LAC}
C {gnd.sym} -230 220 0 0 {name=l2 lab=GND}
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/pfet_01v8.sym} -340 -80 2 0 {name=M2
W=0.42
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
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/pfet_01v8.sym} -130 -80 0 0 {name=M3
W=0.42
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
spiceprefix=X}
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/nfet_01v8.sym} 0 10 1 0 {name=M4
W=0.6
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
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/nfet_01v8.sym} -130 120 0 0 {name=M5
W=1.2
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
spiceprefix=X}
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/nfet_01v8.sym} -440 10 1 0 {name=M7
W=0.6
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
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/nfet_01v8.sym} -340 120 0 1 {name=M8
W=1.2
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
C {lab_pin.sym} -360 0 2 0 {name=p8 sig_type=std_logic lab=Q
}
C {lab_pin.sym} -110 -20 2 0 {name=p9 sig_type=std_logic lab=Q_bar
}
C {vdd.sym} -220 -220 0 0 {name=l4 lab=VDD}
C {lab_show.sym} -360 -80 2 0 {name=p6 lab=B}
C {lab_show.sym} -110 -80 0 0 {name=p11 lab=B}
C {lab_show.sym} 0 30 1 0 {name=p12 lab=B}
C {lab_show.sym} -50 180 0 0 {name=p13 lab=B}
C {lab_show.sym} -440 30 1 0 {name=p14 lab=B}
C {lab_show.sym} -420 160 2 0 {name=p15 lab=B}
C {ipin.sym} 260 -20 0 0 {name=p16 lab=XM}
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/nfet_01v8.sym} 600 160 1 1 {name=M1
W=0.42 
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
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/nfet_01v8.sym} 600 -40 1 0 {name=M6
W=0.42 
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
C {gnd.sym} 490 140 1 0 {name=l1 lab=GND}
C {lab_pin.sym} 270 60 0 0 {name=p17 sig_type=std_logic lab=Q
}
C {ipin.sym} 260 120 0 0 {name=p18 lab=XMB}
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/nfet_01v8.sym} 360 100 1 0 {name=M9
W=1.2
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
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/pfet_01v8.sym} 360 0 3 0 {name=M10
W=0.42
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
spiceprefix=X}
C {capa.sym} 690 110 0 0 {name=C1
m=1
value=50f
footprint=1206
device="ceramic capacitor"}
C {gnd.sym} 690 170 0 0 {name=l6 lab=GND}
C {ipin.sym} -220 -290 1 0 {name=p1 lab=WL}
C {ipin.sym} -600 30 0 0 {name=p4 lab=BL}
C {ipin.sym} 140 30 2 0 {name=p2 lab=BLB}
C {vdd.sym} 360 -120 0 0 {name=l3 lab=VDD}
C {lab_show.sym} 360 -90 0 0 {name=p5 lab=B}
C {lab_show.sym} 520 110 0 0 {name=p7 lab=B}
C {ipin.sym} 750 50 2 0 {name=p3 lab=LAC}
C {ipin.sym} 470 20 2 0 {name=p19 lab=LAS}
C {res.sym} 430 50 1 0 {name=R1
value=100k
footprint=1206
device=resistor
m=1}
C {res.sym} 730 0 0 0 {name=R2
value=100k
footprint=1206
device=resistor
m=1}
C {gnd.sym} 730 -50 2 0 {name=l5 lab=GND}
C {gnd.sym} 380 50 1 0 {name=l7 lab=GND}
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/nfet_01v8.sym} 620 -180 3 1 {name=M11
W=0.42 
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
C {gnd.sym} 700 -160 3 0 {name=l8 lab=GND}
