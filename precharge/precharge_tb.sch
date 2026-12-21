v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -110 -240 -110 -190 {lab=VDD}
N -110 -240 -50 -240 {lab=VDD}
N -50 -240 20 -240 {lab=VDD}
N 20 -240 50 -240 {lab=VDD}
N 50 -240 50 -190 {lab=VDD}
N -110 200 70 200 {lab=BL[0]}
N -170 -130 -110 -130 {lab=BL[0]}
N -170 -130 -170 200 {lab=BL[0]}
N -170 200 -110 200 {lab=BL[0]}
N 50 -130 130 -130 {lab=BLB[0]}
N 130 -130 130 200 {lab=BLB[0]}
N 90 200 130 200 {lab=BLB[0]}
N -150 -280 -150 -160 {lab=precharge}
N 90 -280 90 -160 {lab=precharge}
N -170 -40 -50 -40 {lab=BL[0]}
N 10 -40 130 -40 {lab=BLB[0]}
N -190 0 -20 0 {lab=precharge}
N -190 -280 -190 0 {lab=precharge}
N -240 -280 -210 -280 {lab=precharge}
N -210 -280 -190 -280 {lab=precharge}
N -190 -280 -150 -280 {lab=precharge}
N -150 -280 90 -280 {lab=precharge}
N 70 160 70 200 {lab=BL[0]}
N 90 160 90 200 {lab=BLB[0]}
N -700 -330 -700 -300 {lab=GND}
N -700 -410 -700 -390 {lab=VDD}
N -790 -220 -790 -190 {lab=GND}
N -790 -300 -790 -280 {lab=precharge}
C {lab_pin.sym} 70 160 1 0 {name=p3 sig_type=std_logic lab=BL[0]}
C {lab_pin.sym} 90 160 1 0 {name=p4 sig_type=std_logic lab=BLB[0]}
C {sky130_fd_pr/pfet3_01v8.sym} -130 -160 0 0 {name=M1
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
C {sky130_fd_pr/pfet3_01v8.sym} -20 -20 3 0 {name=M2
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
C {sky130_fd_pr/pfet3_01v8.sym} 70 -160 0 1 {name=M3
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
C {lab_pin.sym} -240 -280 0 0 {name=p43 sig_type=std_logic lab=precharge}
C {vdd.sym} -30 -240 0 0 {name=l1 lab=VDD}
C {vdd.sym} -700 -410 0 0 {name=l2 lab=VDD}
C {vsource.sym} -700 -360 0 0 {name=V1 value=1.8 savecurrent=false}
C {gnd.sym} -700 -300 0 0 {name=l3 lab=GND}
C {vsource.sym} -790 -250 0 0 {name=VPRE value= "pulse(1.8 0 10n 100p 100p 20n 50n)" savecurrent=false}
C {gnd.sym} -790 -190 0 0 {name=l5 lab=GND}
C {ipin.sym} -790 -300 1 0 {name=p1 lab=precharge}
C {code.sym} -570 -410 0 0 {name=s1 only_toplevel=false value=".title Bitline Precharge and Equalization Testbench Verification

* --- Model Include ---
.lib \\"/foss/pdks/ciel/sky130/versions/7b70722e33c03fcb5dabcf4d479fb0822d9251c9/sky130A/libs.tech/ngspice/sky130.lib.spice\\" tt

* --- Globals ---
.GLOBAL VDD GND

* --- Initial Conditions for Bitlines ---
* Force BL[0] to 0V and BLB[0] to 1.8V to test precharge and equalization action
.ic v(BL[0])=0 v(BLB[0])=1.8

* --- Simulation Setup ---
.tran 100p 60n uic
.save all

.control
run

echo \\"=== Precharge Circuit Verification Metrics ===\\"

* Measure Precharge Recovery Time: Time for BL[0] to rise from 0V to 1.71V (95% VDD)
meas tran t_precharge TRIG v(precharge) VAL=0.9 FALL=1 TARG v(BL[0]) VAL=1.71 RISE=1

* Measure settled bitline voltages during precharge (t = 25ns)
meas tran v_bl0 FIND v(BL[0]) AT=25n
meas tran v_blb0 FIND v(BLB[0]) AT=25n

* Plot Bitline Restoration and Control (Quoted to fix bracket parsing)
plot v(precharge) \\"v(BL[0])\\" \\"v(BLB[0])\\" title \\"Precharge and Equalization Transient Response\\"
.endc
.end"}
