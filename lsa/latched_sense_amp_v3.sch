v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 860 -280 860 -240 {lab=VDD}
N 900 -210 1010 -210 {lab=EN}
N 860 -180 860 -110 {lab=#net1}
N 860 -110 930 -110 {lab=#net1}
N 790 -110 860 -110 {lab=#net1}
N 890 -80 890 -50 {lab=inn}
N 830 -80 830 -50 {lab=inp}
N 1010 -210 1030 -210 {lab=EN}
N 930 330 950 330 {lab=GND}
N 750 260 790 260 {lab=GND}
N 1000 -210 1000 300 {lab=EN}
N 970 300 1000 300 {lab=EN}
N 1000 300 1000 360 {lab=EN}
N 740 360 1000 360 {lab=EN}
N 740 290 740 360 {lab=EN}
N 740 290 750 290 {lab=EN}
N 890 270 930 270 {lab=out}
N 790 320 830 320 {lab=outB}
N 790 -50 790 -10 {lab=#net2}
N 930 -50 930 -20 {lab=#net3}
N 790 -10 790 20 {lab=#net2}
N 930 -20 930 20 {lab=#net3}
N 790 80 790 120 {lab=outB}
N 930 80 930 120 {lab=out}
N 790 180 790 190 {lab=GND}
N 790 190 930 190 {lab=GND}
N 930 180 930 190 {lab=GND}
N 860 190 860 200 {lab=GND}
N 830 100 830 320 {lab=outB}
N 790 100 830 100 {lab=outB}
N 890 100 890 270 {lab=out}
N 890 100 930 100 {lab=out}
N 750 50 750 150 {lab=out}
N 970 50 970 150 {lab=outB}
N 830 110 970 110 {lab=outB}
N 890 90 890 100 {lab=out}
N 750 90 890 90 {lab=out}
N 830 80 830 100 {lab=outB}
N 890 70 890 90 {lab=out}
C {sky130_fd_pr/pfet3_01v8.sym} 880 -210 0 1 {name=M13
W=4
L=0.15
body=VDD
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
C {vdd.sym} 860 -280 0 0 {name=l3 lab=VDD}
C {ipin.sym} 1030 -210 2 0 {name=p2 lab=EN}
C {sky130_fd_pr/pfet3_01v8.sym} 810 -80 0 1 {name=M14
W=1
L=0.15
body=VDD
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
C {ipin.sym} 890 -50 3 0 {name=p4 lab=inn}
C {ipin.sym} 830 -50 3 0 {name=p8 lab=inp}
C {sky130_fd_pr/pfet3_01v8.sym} 910 -80 0 0 {name=M15
W=1
L=0.15
body=VDD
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
C {sky130_fd_pr/nfet3_01v8.sym} 950 150 0 1 {name=M16
W=3
L=0.15
body=GND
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
C {sky130_fd_pr/nfet3_01v8.sym} 770 150 0 0 {name=M17
W=3
L=0.15
body=GND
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
C {sky130_fd_pr/nfet3_01v8.sym} 770 290 2 1 {name=M18
W=3
L=0.15
body=GND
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
C {sky130_fd_pr/nfet3_01v8.sym} 950 300 0 1 {name=M19
W=3
L=0.15
body=GND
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
C {gnd.sym} 950 330 3 0 {name=l4 lab=GND}
C {gnd.sym} 750 260 1 0 {name=l5 lab=GND}
C {sky130_fd_pr/pfet3_01v8.sym} 770 50 0 0 {name=M1
W=3
L=0.15
body=VDD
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
C {sky130_fd_pr/pfet3_01v8.sym} 950 50 0 1 {name=M2
W=3
L=0.15
body=VDD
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
C {gnd.sym} 860 200 0 1 {name=l1 lab=GND}
C {opin.sym} 830 80 3 0 {name=p1 lab=outB}
C {opin.sym} 890 70 3 0 {name=p3 lab=out}
