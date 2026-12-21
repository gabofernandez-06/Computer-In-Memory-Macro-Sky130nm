v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -80 390 -80 440 {lab=#net1}
N -80 440 100 440 {lab=#net1}
N 100 390 100 440 {lab=#net1}
N 0 440 0 480 {lab=#net1}
N 0 540 0 580 {lab=GND}
N -230 -20 -80 -20 {lab=SO}
N 100 -20 240 -20 {lab=SON}
N -0 -130 -0 -100 {lab=#net2}
N -220 -100 -0 -100 {lab=#net2}
N -230 -100 -220 -100 {lab=#net2}
N -230 -100 -230 -80 {lab=#net2}
N -80 -100 -80 -80 {lab=#net2}
N 0 -100 240 -100 {lab=#net2}
N 240 -100 240 -80 {lab=#net2}
N 100 -100 100 -80 {lab=#net2}
N -80 -20 -80 90 {lab=SO}
N 100 -20 100 90 {lab=SON}
N -0 -260 0 -190 {lab=VDD}
N -200 360 -120 360 {lab=inn}
N 140 360 160 360 {lab=inp}
N -10 240 20 240 {lab=EN}
N -50 270 60 270 {lab=#net3}
N 0 -220 300 -220 {lab=VDD}
N -40 -50 -40 -0 {lab=#net3}
N 60 -50 60 0 {lab=#net3}
N -250 510 -40 510 {lab=EN}
N -340 510 -250 510 {lab=EN}
N 0 180 0 240 {lab=EN}
N -260 180 0 180 {lab=EN}
N -260 180 -260 510 {lab=EN}
N 0 270 0 300 {lab=#net3}
N 280 -50 280 300 {lab=#net3}
N -0 300 280 300 {lab=#net3}
N 60 -0 280 -0 {lab=#net3}
N -270 -50 -270 300 {lab=#net3}
N -270 300 -0 300 {lab=#net3}
N -270 -0 -40 0 {lab=#net3}
N 60 180 60 210 {lab=VDD}
N 60 180 300 180 {lab=VDD}
N 300 -220 300 180 {lab=VDD}
N -50 190 -50 210 {lab=GND}
N -50 190 190 190 {lab=GND}
N 190 190 190 560 {lab=GND}
N -0 560 190 560 {lab=GND}
N -40 60 -40 120 {lab=SON}
N -40 60 100 60 {lab=SON}
N 60 80 60 120 {lab=SO}
N 60 70 60 80 {lab=SO}
N -80 70 60 70 {lab=SO}
N -80 150 -80 330 {lab=#net4}
N 100 150 100 330 {lab=#net5}
N 160 360 160 400 {lab=inp}
N -200 400 160 400 {lab=inp}
N -80 30 30 30 {lab=SO}
N -10 10 100 10 {lab=SON}
C {gnd.sym} 0 580 0 0 {name=l1 lab=GND}
C {vdd.sym} 0 -260 0 0 {name=l2 lab=VDD}
C {sky130_fd_pr/pfet3_01v8.sym} 80 -50 0 0 {name=M1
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
C {sky130_fd_pr/pfet3_01v8.sym} 260 -50 0 1 {name=M2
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
C {sky130_fd_pr/pfet3_01v8.sym} -60 -50 0 1 {name=M3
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
C {sky130_fd_pr/pfet3_01v8.sym} -250 -50 0 0 {name=M4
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
C {res.sym} 0 -160 0 0 {name=R2
value=1k
footprint=1206
device=resistor
m=1}
C {sky130_fd_pr/nfet3_01v8.sym} 120 360 0 1 {name=M5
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
C {sky130_fd_pr/nfet3_01v8.sym} -100 360 0 0 {name=M6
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
C {sky130_fd_pr/nfet3_01v8.sym} -60 120 0 1 {name=M7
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
C {sky130_fd_pr/nfet3_01v8.sym} 80 120 0 0 {name=M8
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
C {sky130_fd_pr/nfet3_01v8.sym} -20 510 0 0 {name=M9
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
C {sky130_fd_pr/pfet3_01v8.sym} 40 240 0 0 {name=M10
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
C {sky130_fd_pr/nfet3_01v8.sym} -30 240 2 0 {name=M11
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
C {ipin.sym} -340 510 0 0 {name=p3 lab=EN}
C {ipin.sym} -200 400 0 0 {name=p1 lab=inp}
C {ipin.sym} -200 360 0 0 {name=p7 lab=inn}
C {ipin.sym} -10 10 0 0 {name=p5 lab=SON}
C {ipin.sym} 30 30 2 0 {name=p6 lab=SO}
