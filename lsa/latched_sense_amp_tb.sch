v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -160 0 -30 -0 {lab=inn}
N -220 20 -30 20 {lab=inp}
N -280 40 -30 40 {lab=EN}
N -210 -60 -170 -60 {lab=GND}
N -270 0 -220 0 {lab=GND}
N -370 40 -340 40 {lab=GND}
N -110 -60 -80 -60 {lab=VDD}
N -70 -40 -30 -40 {lab=SO}
N -90 -20 -30 -20 {lab=SON}
N -400 -40 -330 -40 {lab=GND}
N -270 -40 -70 -40 {lab=SO}
N -530 -20 -500 -20 {lab=GND}
N -440 -20 -90 -20 {lab=SON}
N -340 20 -220 20 {lab=inp}
N -430 20 -400 20 {lab=GND}
C {vsource.sym} -140 -60 1 0 {name=VVDD value=1.8 savecurrent=false}
C {vsource.sym} -190 0 1 0 {name=V_INN value="1.79" savecurrent=false}
C {vsource.sym} -370 20 1 0 {name="V_INP" value="1.8" savecurrent=false}
C {vsource.sym} -310 40 1 0 {name=V_EN value="pulse(0 1.8 5n 100p 100p 6n 12n)" savecurrent=false}
C {gnd.sym} -210 -60 1 0 {name=l2 lab=GND
}
C {gnd.sym} -270 0 1 0 {name=l3 lab=GND
}
C {gnd.sym} -370 40 1 0 {name=l4 lab=GND
}
C {vdd.sym} -80 -60 1 0 {name=l1 lab=VDD}
C {gnd.sym} -400 -40 1 0 {name=l5 lab=GND
}
C {gnd.sym} -530 -20 1 0 {name=l6 lab=GND
}
C {capa.sym} -300 -40 1 0 {name=C1
m=1
value=10f
footprint=1206
device="ceramic capacitor"}
C {capa.sym} -470 -20 1 0 {name=C2
m=1
value=10f
footprint=1206
device="ceramic capacitor"}
C {gnd.sym} -430 20 1 0 {name=l7 lab=GND
}
C {lab_pin.sym} -140 -20 3 0 {name=p1 sig_type=std_logic lab=SON}
C {lab_pin.sym} -40 40 3 0 {name=p2 sig_type=std_logic lab=EN}
C {lab_pin.sym} -70 20 3 0 {name=p3 sig_type=std_logic lab=inp}
C {lab_pin.sym} -100 0 3 0 {name=p4 sig_type=std_logic lab=inn}
C {lab_pin.sym} -240 -40 1 0 {name=p5 sig_type=std_logic lab=SO}
C {latched_sense_amp_v2.sym} 120 0 0 0 {name=x1}
