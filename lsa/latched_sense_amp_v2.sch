v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -80 220 -80 270 {lab=#net1}
N -80 270 100 270 {lab=#net1}
N 100 220 100 270 {lab=#net1}
N 0 270 0 310 {lab=#net1}
N 0 370 0 410 {lab=GND}
N -230 -60 -80 -60 {lab=SO}
N 100 -60 240 -60 {lab=SON}
N -220 -140 0 -140 {lab=VDD}
N -230 -140 -220 -140 {lab=VDD}
N -230 -140 -230 -120 {lab=VDD}
N -80 -140 -80 -120 {lab=VDD}
N 0 -140 240 -140 {lab=VDD}
N 240 -140 240 -120 {lab=VDD}
N 100 -140 100 -120 {lab=VDD}
N -80 -60 -80 50 {lab=SO}
N 100 -60 100 50 {lab=SON}
N -200 190 -120 190 {lab=inn}
N 140 190 160 190 {lab=inp}
N -250 340 -40 340 {lab=EN}
N -340 340 -250 340 {lab=EN}
N 280 -90 280 260 {lab=EN}
N 0 260 280 260 {lab=EN}
N -270 -90 -270 260 {lab=EN}
N -270 260 0 260 {lab=EN}
N -40 20 -40 80 {lab=SON}
N -40 20 100 20 {lab=SON}
N 60 40 60 80 {lab=SO}
N 60 30 60 40 {lab=SO}
N -80 30 60 30 {lab=SO}
N 160 190 160 230 {lab=inp}
N -200 230 160 230 {lab=inp}
N -80 110 -80 160 {lab=#net2}
N 100 110 100 160 {lab=#net3}
N -40 -90 -10 -90 {lab=SON}
N 40 -90 60 -90 {lab=SO}
N -0 -200 0 -140 {lab=VDD}
N 40 -40 100 -40 {lab=SON}
N -80 -40 -20 -40 {lab=SO}
N -20 -60 -20 -40 {lab=SO}
N 40 -60 40 -40 {lab=SON}
N -20 -60 40 -90 {lab=SO}
N -10 -90 40 -60 {lab=SON}
N -270 260 -270 340 {lab=EN}
C {gnd.sym} 0 410 0 0 {name=l1 lab=GND}
C {vdd.sym} 0 -200 0 0 {name=l2 lab=VDD}
C {sky130_fd_pr/pfet3_01v8.sym} 80 -90 0 0 {name=M1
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
C {sky130_fd_pr/pfet3_01v8.sym} 260 -90 0 1 {name=M2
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
C {sky130_fd_pr/pfet3_01v8.sym} -60 -90 0 1 {name=M3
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
C {sky130_fd_pr/pfet3_01v8.sym} -250 -90 0 0 {name=M4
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
C {sky130_fd_pr/nfet3_01v8.sym} 120 190 0 1 {name=M5
W=1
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
C {sky130_fd_pr/nfet3_01v8.sym} -100 190 0 0 {name=M6
W=1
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
C {sky130_fd_pr/nfet3_01v8.sym} -60 80 0 1 {name=M7
W=8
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
C {sky130_fd_pr/nfet3_01v8.sym} 80 80 0 0 {name=M8
W=8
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
C {sky130_fd_pr/nfet3_01v8.sym} -20 340 0 0 {name=M9
W=8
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
C {ipin.sym} -340 340 0 0 {name=p3 lab=EN}
C {ipin.sym} -200 230 0 0 {name=p1 lab=inp}
C {ipin.sym} -200 190 0 0 {name=p7 lab=inn}
C {ipin.sym} 40 -40 3 0 {name=p5 lab=SON}
C {ipin.sym} -20 -40 3 0 {name=p6 lab=SO}
