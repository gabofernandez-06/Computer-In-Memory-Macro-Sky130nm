v {xschem version=3.4.8RC file_version=1.3}
G {}
K {type=subcircuit
format="@name @pinlist @symname"
spectre_format="@name ( @pinlist ) @symname"
template="name=x1"
}
V {}
S {}
F {}
E {}
N -220 380 -180 380 {lab=LAC[3]}
N -220 420 -180 420 {lab=LAS[3]}
N -220 300 -180 300 {lab=LAS[2]}
N -220 260 -190 260 {lab=LAC[2]}
N -190 260 -180 260 {lab=LAC[2]}
N -300 20 -300 460 {lab=LDAT_SEL0}
N -300 460 -180 460 {lab=LDAT_SEL0}
N -300 340 -180 340 {lab=LDAT_SEL0}
N -300 220 -180 220 {lab=LDAT_SEL0}
N -300 100 -180 100 {lab=LDAT_SEL0}
N -220 60 -180 60 {lab=LAS[0]}
N -220 20 -180 20 {lab=LAC[0]}
N -220 140 -180 140 {lab=LAC[1]}
N -220 180 -180 180 {lab=LAS[1]}
N -100 400 -50 400 {lab=#net1}
N -100 40 -50 40 {lab=#net2}
N -100 160 -50 160 {lab=#net3}
N -100 280 -50 280 {lab=#net4}
N -80 20 -80 440 {lab=LDAT_EN}
N -80 440 -50 440 {lab=LDAT_EN}
N -80 320 -50 320 {lab=LDAT_EN}
N -80 200 -50 200 {lab=LDAT_EN}
N -80 80 -50 80 {lab=LDAT_EN}
N 70 420 140 420 {lab=#net5}
N 70 300 140 300 {lab=#net6}
N 70 180 140 180 {lab=#net7}
N 70 60 140 60 {lab=#net8}
N 100 40 140 40 {lab=LDAT_CLK}
N 100 20 100 40 {lab=LDAT_CLK}
N 100 40 100 400 {lab=LDAT_CLK}
N 100 400 140 400 {lab=LDAT_CLK}
N 100 280 140 280 {lab=LDAT_CLK}
N 100 160 140 160 {lab=LDAT_CLK}
N 320 40 360 40 {lab=S0}
N 320 160 360 160 {lab=S1}
N 320 280 360 280 {lab=S2}
N 320 400 360 400 {lab=S3}
C {ipin.sym} -300 20 1 0 {name=p1 lab=LDAT_SEL0}
C {ipin.sym} -80 20 1 0 {name=p3 lab=LDAT_EN}
C {sky130_stdcells/mux2_2.sym} -140 40 0 0 {name=x1 VGND=VGND VNB=VNB VPB=VPB VPWR=VPWR prefix=sky130_fd_sc_hd__ }
C {sky130_stdcells/and2_2.sym} 10 60 0 0 {name=x2 VGND=VGND VNB=VNB VPB=VPB VPWR=VPWR prefix=sky130_fd_sc_hd__ }
C {sky130_stdcells/dfxtp_2.sym} 230 50 0 0 {name=x3 VGND=VGND VNB=VNB VPB=VPB VPWR=VPWR prefix=sky130_fd_sc_hd__ }
C {sky130_stdcells/mux2_2.sym} -140 160 0 0 {name=x4 VGND=VGND VNB=VNB VPB=VPB VPWR=VPWR prefix=sky130_fd_sc_hd__ }
C {sky130_stdcells/mux2_2.sym} -140 280 0 0 {name=x5 VGND=VGND VNB=VNB VPB=VPB VPWR=VPWR prefix=sky130_fd_sc_hd__ }
C {sky130_stdcells/mux2_2.sym} -140 400 0 0 {name=x6 VGND=VGND VNB=VNB VPB=VPB VPWR=VPWR prefix=sky130_fd_sc_hd__ }
C {ipin.sym} -220 20 0 0 {name=p13 lab=LAC[0]}
C {ipin.sym} -220 60 0 0 {name=p14 lab=LAS[0]}
C {ipin.sym} -220 140 0 0 {name=p15 lab=LAC[1]}
C {ipin.sym} -220 180 0 0 {name=p16 lab=LAS[1]}
C {ipin.sym} -220 260 0 0 {name=p17 lab=LAC[2]}
C {ipin.sym} -220 300 0 0 {name=p18 lab=LAS[2]}
C {ipin.sym} -220 420 0 0 {name=p19 lab=LAS[3]}
C {ipin.sym} -220 380 0 0 {name=p20 lab=LAC[3]}
C {sky130_stdcells/and2_2.sym} 10 180 0 0 {name=x7 VGND=VGND VNB=VNB VPB=VPB VPWR=VPWR prefix=sky130_fd_sc_hd__ }
C {sky130_stdcells/and2_2.sym} 10 300 0 0 {name=x8 VGND=VGND VNB=VNB VPB=VPB VPWR=VPWR prefix=sky130_fd_sc_hd__ }
C {sky130_stdcells/and2_2.sym} 10 420 0 0 {name=x9 VGND=VGND VNB=VNB VPB=VPB VPWR=VPWR prefix=sky130_fd_sc_hd__ }
C {sky130_stdcells/dfxtp_2.sym} 230 170 0 0 {name=x10 VGND=VGND VNB=VNB VPB=VPB VPWR=VPWR prefix=sky130_fd_sc_hd__ }
C {sky130_stdcells/dfxtp_2.sym} 230 290 0 0 {name=x11 VGND=VGND VNB=VNB VPB=VPB VPWR=VPWR prefix=sky130_fd_sc_hd__ }
C {sky130_stdcells/dfxtp_2.sym} 230 410 0 0 {name=x12 VGND=VGND VNB=VNB VPB=VPB VPWR=VPWR prefix=sky130_fd_sc_hd__ }
C {ipin.sym} 100 20 1 0 {name=p2 lab=LDAT_CLK}
C {opin.sym} 360 40 0 0 {name=p4 lab=S0}
C {opin.sym} 360 160 0 0 {name=p5 lab=S1}
C {opin.sym} 360 280 0 0 {name=p6 lab=S2}
C {opin.sym} 360 400 0 0 {name=p7 lab=S3}
