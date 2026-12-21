v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -0 -320 -0 -280 {lab=#net1}
N -0 -220 -0 -150 {lab=Vo_shared}
N 100 -320 100 -280 {lab=#net2}
N 100 -220 100 -150 {lab=Vo_shared}
N 200 -320 200 -280 {lab=#net3}
N 200 -220 200 -150 {lab=Vo_shared}
N 280 -320 280 -280 {lab=#net4}
N 280 -220 280 -150 {lab=Vo_shared}
N -0 -150 100 -150 {lab=Vo_shared}
N 100 -150 200 -150 {lab=Vo_shared}
N 200 -150 280 -150 {lab=Vo_shared}
N 150 -150 150 -130 {lab=Vo_shared}
N 220 -100 240 -100 {lab=GND}
N 160 -560 240 -560 {lab=clk}
N 155 -560 160 -560 {lab=clk}
N 60 -560 155 -560 {lab=clk}
N -60 -560 60 -560 {lab=clk}
N -60 -560 -60 -350 {lab=clk}
N -60 -315 -50 -315 {lab=GND}
N -50 -555 55 -555 {lab=GND}
N 150 -130 150 -60 {lab=Vo_shared}
N 150 -100 160 -100 {lab=Vo_shared}
N -110 -350 -100 -350 {lab=clk}
N -100 -350 -60 -350 {lab=clk}
N -50 -330 -50 -315 {lab=GND}
N -0 -560 0 -380 {lab=clk}
N 100 -560 100 -380 {lab=clk}
N 280 -560 280 -380 {lab=clk}
N 240 -560 280 -560 {lab=clk}
N 200 -560 200 -380 {lab=clk}
N 155 -555 230 -555 {lab=GND}
N -40 -440 -40 -350 {lab=LAC[0]}
N -50 -330 -40 -330 {lab=GND}
N 60 -440 60 -350 {lab=LAC[1]}
N 160 -440 160 -350 {lab=LAC[2]}
N 240 -440 240 -350 {lab=LAC[3]}
N -50 -555 -50 -330 {lab=GND}
N 55 -330 60 -330 {lab=GND}
N 50 -330 55 -330 {lab=GND}
N 50 -555 50 -330 {lab=GND}
N 150 -330 160 -330 {lab=GND}
N 150 -555 150 -330 {lab=GND}
N 55 -555 150 -555 {lab=GND}
N 150 -555 155 -555 {lab=GND}
N 230 -330 240 -330 {lab=GND}
N 230 -555 230 -330 {lab=GND}
C {ipin.sym} -40 -440 1 0 {name=p1 lab=LAC[0]}
C {capa.sym} 0 -250 2 0 {name=C1
m=1
value=1f
footprint=1206
device="ceramic capacitor"}
C {ipin.sym} 60 -440 1 0 {name=p4 lab=LAC[1]}
C {capa.sym} 100 -250 2 0 {name=C2
m=1
value=2f
footprint=1206
device="ceramic capacitor"}
C {ipin.sym} 160 -440 1 0 {name=p6 lab=LAC[2]}
C {capa.sym} 200 -250 2 0 {name=C3
m=1
value=4f
footprint=1206
device="ceramic capacitor"}
C {ipin.sym} 240 -440 1 0 {name=p8 lab=LAC[3]}
C {capa.sym} 280 -250 2 0 {name=C4
m=1
value=8f
footprint=1206
device="ceramic capacitor"}
C {switch_ngspice.sym} 0 -350 0 0 {name="S0" model=SW1
device_model=".MODEL SW1 SW 
+ VT=0.9 VH=0.01
+ RON=0.01 ROFF=10G "}
C {switch_ngspice.sym} 100 -350 0 0 {name="S_1" model=SW1
device_model=".MODEL SW1 SW 
+ VT=0.9 VH=0.01
+ RON=0.01 ROFF=10G "}
C {switch_ngspice.sym} 200 -350 0 0 {name="S2" model=SW1
device_model=".MODEL SW1 SW 
+ VT=0.9 VH=0.01
+ RON=0.01 ROFF=10G "}
C {switch_ngspice.sym} 280 -350 0 0 {name=S3 model=SW1
device_model=".MODEL SW1 SW 
+ VT=0.9 VH=0.01
+ RON=0.01 ROFF=10G "}
C {capa.sym} 190 -100 3 0 {name=C5
m=1
value=1f
footprint=1206
device="ceramic capacitor"}
C {gnd.sym} 240 -100 3 0 {name=l1 lab=GND}
C {ipin.sym} -110 -350 0 0 {name=p2 lab=clk}
C {gnd.sym} -60 -315 1 0 {name=l2 lab=GND}
C {opin.sym} 150 -60 1 0 {name=p3 lab=Vo_shared}
