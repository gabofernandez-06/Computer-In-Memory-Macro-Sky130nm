v {xschem version=3.4.8RC file_version=1.3}
G {}
K {type=toplevel}
V {}
S {}
F {}
E {}
N 50 -50 130 -50 {lab=Q_bar}
N -200 -110 10 -110 {lab=Q}
N -150 -10 50 -10 {lab=Q_bar}
N 190 -50 300 -50 {lab=BLB}
N -150 -160 -150 -10 {lab=Q_bar}
N 10 -160 10 -110 {lab=Q}
N -280 -370 -280 -90 {lab=WL}
N 160 -370 160 -90 {lab=WL}
N 50 -300 50 -190 {lab=VDD}
N -200 140 50 140 {lab=GND}
N -160 40 -150 40 {lab=Q_bar}
N -200 -300 -200 -190 {lab=VDD}
N -160 -160 -150 -160 {lab=Q_bar}
N -200 -110 -200 -50 {lab=Q}
N -250 -50 -200 -50 {lab=Q}
N 50 70 50 140 {lab=GND}
N 50 -130 50 -50 {lab=Q_bar}
N 50 -50 50 -10 {lab=Q_bar}
N 50 -10 50 10 {lab=Q_bar}
N -200 -130 -200 -110 {lab=Q}
N 10 -110 10 40 {lab=Q}
N -260 40 -260 140 {lab=GND}
N -260 140 -200 140 {lab=GND}
N 50 40 110 40 {lab=GND}
N 110 40 110 140 {lab=GND}
N 50 140 110 140 {lab=GND}
N 160 -50 160 140 {lab=GND}
N 110 140 160 140 {lab=GND}
N -280 -50 -280 140 {lab=GND}
N -280 140 -260 140 {lab=GND}
N 50 -160 100 -160 {lab=VDD}
N 100 -300 100 -160 {lab=VDD}
N 50 -300 100 -300 {lab=VDD}
N -250 -160 -200 -160 {lab=VDD}
N -250 -300 -250 -160 {lab=VDD}
N -250 -300 -200 -300 {lab=VDD}
N -200 -50 -200 10 {lab=Q}
N -260 40 -200 40 {lab=GND}
N -200 70 -200 140 {lab=GND}
N -150 -10 -150 40 {lab=Q_bar}
N 520 -60 520 -20 {lab=Q}
N 550 40 630 40 {lab=LAS}
N 450 150 760 150 {lab=XMB}
N 450 40 450 150 {lab=XMB}
N 450 40 490 40 {lab=XMB}
N 450 -180 760 -180 {lab=XM}
N 450 -180 450 -100 {lab=XM}
N 660 -160 660 -100 {lab=Q}
N 470 -160 660 -160 {lab=Q}
N 470 -160 470 -20 {lab=Q}
N 630 -30 630 40 {lab=LAS}
N 760 100 760 150 {lab=XMB}
N 790 -100 790 -30 {lab=LAC}
N 790 -30 790 60 {lab=LAC}
N 660 -100 730 -100 {lab=Q}
N 760 -180 760 -140 {lab=XM}
N 420 -100 450 -100 {lab=XM}
N 450 -100 490 -100 {lab=XM}
N 550 -100 630 -100 {lab=LAS}
N 430 -20 470 -20 {lab=Q}
N -280 -370 160 -370 {lab=WL}
N 470 -20 520 -20 {lab=Q}
N 520 -20 520 -0 {lab=Q}
N 680 60 730 60 {lab=GND}
N 760 20 760 60 {lab=GND}
N 710 20 760 20 {lab=GND}
N 680 20 680 60 {lab=GND}
N 520 40 520 110 {lab=GND}
N 520 110 680 110 {lab=GND}
N 680 60 680 110 {lab=GND}
N 760 -100 760 -30 {lab=GND}
N 710 -30 760 -30 {lab=GND}
N 710 -30 710 20 {lab=GND}
N 520 -200 520 -100 {lab=VDD}
N 420 40 450 40 {lab=XMB}
N -440 -50 -310 -50 {lab=BL}
N 630 -100 630 -30 {lab=LAS}
N -200 -300 50 -300 {lab=VDD}
N 650 60 680 60 {lab=GND}
N 680 20 710 20 {lab=GND}
N 790 -30 850 -30 {lab=LAC}
N 850 -30 890 -30 {lab=LAC}
N 790 -100 790 -30 {lab=LAC}
N 790 -30 790 60 {lab=LAC}
N 890 -30 920 -30 {lab=LAC}
N 610 -40 630 -40 {lab=LAS}
C {gnd.sym} -70 140 0 0 {name=l2 lab=GND}
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/pfet_01v8.sym} -180 -160 2 0 {name=M2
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
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/pfet_01v8.sym} 30 -160 0 0 {name=M3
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
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/nfet_01v8.sym} 160 -70 1 0 {name=M4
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
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/nfet_01v8.sym} 30 40 0 0 {name=M5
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
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/nfet_01v8.sym} -280 -70 1 0 {name=M7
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
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/nfet_01v8.sym} -180 40 0 1 {name=M8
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
C {vdd.sym} -60 -300 0 0 {name=l4 lab=VDD}
C {lab_show.sym} -200 -160 2 0 {name=p6 lab=B}
C {lab_show.sym} 50 -160 0 0 {name=p11 lab=B}
C {lab_show.sym} 160 -50 1 0 {name=p12 lab=B}
C {lab_show.sym} 110 100 0 0 {name=p13 lab=B}
C {lab_show.sym} -280 -50 1 0 {name=p14 lab=B}
C {lab_show.sym} -260 80 2 0 {name=p15 lab=B}
C {ipin.sym} 420 -100 0 0 {name=p16 lab=XM}
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/nfet_01v8.sym} 760 80 1 1 {name=M1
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
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/nfet_01v8.sym} 760 -120 3 1 {name=M6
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
C {gnd.sym} 650 60 1 0 {name=l1 lab=GND}
C {ipin.sym} 420 40 0 0 {name=p18 lab=XMB}
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/nfet_01v8.sym} 520 20 1 0 {name=M9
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
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/pfet_01v8.sym} 520 -80 3 0 {name=M10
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
C {ipin.sym} -60 -370 1 0 {name=p1 lab=WL}
C {ipin.sym} -440 -50 0 0 {name=p4 lab=BL}
C {ipin.sym} 300 -50 2 0 {name=p2 lab=BLB}
C {vdd.sym} 520 -200 0 0 {name=l3 lab=VDD}
C {lab_show.sym} 520 -170 0 0 {name=p5 lab=B}
C {lab_show.sym} 680 30 0 0 {name=p7 lab=B}
C {lab_pin.sym} -200 -90 0 0 {name=p8 sig_type=std_logic lab=Q}
C {lab_pin.sym} 50 -100 2 0 {name=p9 sig_type=std_logic lab=Q_bar}
C {lab_pin.sym} 430 -20 0 0 {name=p17 sig_type=std_logic lab=Q}
C {ipin.sym} 610 -40 0 0 {name=p3 lab=LAS}
C {ipin.sym} 920 -30 2 0 {name=p10 lab=LAC}
