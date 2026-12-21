v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 280 -50 340 -50 {lab=prod[0]}
N 280 -10 340 -10 {lab=prod[1]}
N 300 40 340 40 {lab=prod[0]}
N 320 80 340 80 {lab=prod[1]}
N 460 60 480 60 {lab=#net1}
N 300 -50 300 40 {lab=prod[0]}
N 310 -10 310 80 {lab=prod[1]}
N 310 80 320 80 {lab=prod[1]}
N 460 -30 480 -30 {lab=sum[0]}
N 480 -30 500 -30 {lab=sum[0]}
N 480 60 520 60 {lab=#net1}
N 640 80 690 80 {lab=sum[1]}
N 650 190 670 190 {lab=#net2}
N 480 170 530 170 {lab=#net1}
N 480 60 480 170 {lab=#net1}
N 460 100 520 100 {lab=prod[2]}
N 500 100 500 210 {lab=prod[2]}
N 500 210 530 210 {lab=prod[2]}
N 810 210 880 210 {lab=sum[2]}
N 670 190 690 190 {lab=#net2}
N 620 230 690 230 {lab=prod[3]}
N 660 190 660 290 {lab=#net2}
N 660 290 700 290 {lab=#net2}
N 670 330 700 330 {lab=prod[3]}
N 670 230 670 330 {lab=prod[3]}
N 820 310 880 310 {lab=#net3}
N 1000 330 1050 330 {lab=sum[3]}
N 840 350 880 350 {lab=out[0]}
C {ipin.sym} 280 -10 0 0 {name=p1 lab=prod[1]}
C {opin.sym} 500 -30 3 0 {name=p3 lab=sum[0]}
C {opin.sym} 1050 330 3 0 {name=p4 lab=sum[3]}
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_stdcells/xor2_1.sym} 400 -30 0 0 {name=x6 VGND=VGND VNB=VNB VPB=VPB VPWR=VPWR prefix=sky130_fd_sc_hd__ }
C {ipin.sym} 460 100 0 0 {name=p5 lab=prod[2]}
C {ipin.sym} 620 230 0 0 {name=p6 lab=prod[3]}
C {opin.sym} 690 80 3 0 {name=p7 lab=sum[1]}
C {opin.sym} 880 210 3 0 {name=p8 lab=sum[2]}
C {ipin.sym} 280 -50 0 0 {name=p9 lab=prod[0]}
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_stdcells/and2_1.sym} 400 60 0 0 {name=x8 VGND=VGND VNB=VNB VPB=VPB VPWR=VPWR prefix=sky130_fd_sc_hd__ }
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_stdcells/xor2_1.sym} 580 80 0 0 {name=x10 VGND=VGND VNB=VNB VPB=VPB VPWR=VPWR prefix=sky130_fd_sc_hd__ }
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_stdcells/and2_1.sym} 590 190 0 0 {name=x9 VGND=VGND VNB=VNB VPB=VPB VPWR=VPWR prefix=sky130_fd_sc_hd__ }
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_stdcells/xor2_1.sym} 750 210 0 0 {name=x12 VGND=VGND VNB=VNB VPB=VPB VPWR=VPWR prefix=sky130_fd_sc_hd__ }
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_stdcells/and2_1.sym} 760 310 0 0 {name=x13 VGND=VGND VNB=VNB VPB=VPB VPWR=VPWR prefix=sky130_fd_sc_hd__ }
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_stdcells/xor2_1.sym} 940 330 0 0 {name=x14 VGND=VGND VNB=VNB VPB=VPB VPWR=VPWR prefix=sky130_fd_sc_hd__ }
C {ipin.sym} 840 350 0 0 {name=p10 lab=out[0]}
