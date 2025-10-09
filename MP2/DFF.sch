v {xschem version=3.4.7RC file_version=1.2}
G {}
K {}
V {}
S {}
E {}
N 40 -70 40 50 {lab=CLK}
N 190 460 310 460 {lab=VN}
N 310 460 410 460 {lab=VN}
N 10 250 10 370 {lab=VN}
N 10 370 10 460 {lab=VN}
N 10 460 190 460 {lab=VN}
N 70 250 130 250 {lab=#net1}
N 70 370 130 370 {lab=#net2}
N 30 190 40 190 {lab=CLK}
N 40 190 40 210 {lab=CLK}
N 40 210 40 330 {lab=CLK}
N 100 -110 130 -110 {lab=#net3}
N 100 -110 100 180 {lab=#net3}
N 190 180 190 250 {lab=#net3}
N 130 10 130 150 {lab=#net4}
N 210 150 210 370 {lab=#net4}
N 190 370 210 370 {lab=#net4}
N 190 10 290 10 {lab=VP}
N 190 -110 290 -110 {lab=VP}
N 240 -110 240 10 {lab=VP}
N 150 -70 150 210 {lab=#net4}
N 150 -70 160 -70 {lab=#net4}
N 150 210 160 210 {lab=#net4}
N 160 50 170 50 {lab=#net3}
N 170 50 170 330 {lab=#net3}
N 160 330 170 330 {lab=#net3}
N 40 50 40 190 {lab=CLK}
N 320 -70 320 50 {lab=CLK}
N 40 -160 40 -70 {lab=CLK}
N 40 -160 320 -160 {lab=CLK}
N 320 -160 320 -70 {lab=CLK}
N 350 -110 410 -110 {lab=#net5}
N 350 10 410 10 {lab=#net6}
N 410 460 470 460 {lab=VN}
N 470 370 470 460 {lab=VN}
N 470 250 470 370 {lab=VN}
N 390 370 410 370 {lab=Q}
N 390 150 390 370 {lab=Q}
N 470 10 470 150 {lab=Q}
N 410 180 410 250 {lab=nQ}
N 500 -110 500 180 {lab=nQ}
N 470 -110 500 -110 {lab=nQ}
N 440 210 450 210 {lab=Q}
N 450 -70 450 210 {lab=Q}
N 440 -70 450 -70 {lab=Q}
N 430 50 440 50 {lab=nQ}
N 430 50 430 330 {lab=nQ}
N 430 330 440 330 {lab=nQ}
N 130 150 150 150 {lab=#net4}
N 150 150 210 150 {lab=#net4}
N 100 180 170 180 {lab=#net3}
N 170 180 190 180 {lab=#net3}
N 70 10 130 10 {lab=#net4}
N 70 -110 100 -110 {lab=#net3}
N 450 150 470 150 {lab=Q}
N 390 150 450 150 {lab=Q}
N 410 180 430 180 {lab=nQ}
N 430 180 500 180 {lab=nQ}
N 470 10 510 10 {lab=Q}
N 210 370 290 370 {lab=#net4}
N 350 370 390 370 {lab=Q}
N 190 250 290 250 {lab=#net3}
N 350 250 410 250 {lab=nQ}
N 320 210 320 330 {lab=CLK}
N 320 50 320 210 {lab=CLK}
C {sky130_fd_pr/corner.sym} -570 70 0 0 {name=CORNER only_toplevel=true lvs_ignore=true corner=tt}
C {code_shown.sym} -580 -180 0 0 {name=SPICE only_toplevel=true lvs_ignore=true value=".tran 0.01ns 100ns
.save all
.control
  run
  write DFF.raw
.endc"}
C {madvlsi/vsource.sym} -290 -130 0 0 {name=VDD
only_toplevel=true
lvs_ignore=true
value=1.8}
C {lab_pin.sym} -290 -100 0 0 {name=p6 sig_type=std_logic only_toplevel=true lvs_ignore=true lab=VN}
C {madvlsi/vsource.sym} -290 -30 0 0 {name=VinCLK
only_toplevel=true lvs_ignore=true
value="pulse(0 1.8 1ns 1ns 1ns 8ns 20ns)"}
C {lab_pin.sym} -290 0 0 0 {name=p7 sig_type=std_logic only_toplevel=true lvs_ignore=true lab=VN}
C {lab_pin.sym} -290 -60 0 0 {name=p1 sig_type=std_logic only_toplevel=true lvs_ignore=true lab=CLK}
C {gnd.sym} -200 -100 0 0 {name=l1 lab=GND only_toplevel=true lvs_ignore=true}
C {madvlsi/vsource.sym} -200 -130 0 0 {name=Vss
only_toplevel=true
lvs_ignore=true
value=0}
C {lab_pin.sym} -200 -160 2 0 {name=p15 sig_type=std_logic only_toplevel=true lvs_ignore=true lab=VN}
C {lab_pin.sym} -290 -160 0 0 {name=p5 sig_type=std_logic only_toplevel=true lvs_ignore=true lab=VP}
C {iopin.sym} 240 -110 3 0 {name=p8 lab=VP}
C {sky130_fd_pr/nfet3_01v8.sym} 320 350 1 0 {name=M3
L=0.30
W=0.5
body=VN
nf=1 mult=1
model=nfet_01v8
spiceprefix=X
}
C {iopin.sym} 310 460 3 1 {name=p10 lab=VN}
C {opin.sym} 510 10 0 0 {name=p14 sig_type=std_logic lab=Q}
C {ipin.sym} 10 10 0 0 {name=p9 sig_type=std_logic lab=D sim_pinnumber=0}
C {ipin.sym} 10 -110 0 0 {name=p11 sig_type=std_logic lab=nD sim_pinnumber=0}
C {opin.sym} 500 -110 0 0 {name=p16 sig_type=std_logic lab=nQ}
C {ipin.sym} 30 190 0 0 {name=p20 sig_type=std_logic lab=CLK sim_pinnumber=0}
C {lab_pin.sym} -290 30 0 0 {name=p3 sig_type=std_logic only_toplevel=true lvs_ignore=true lab=D}
C {madvlsi/vsource.sym} -290 60 0 0 {name=VinD
only_toplevel=true lvs_ignore=true
value="pulse(0 1.8 1ns 1ns 1ns 40ns 80ns)"}
C {madvlsi/vsource.sym} -290 150 0 0 {name=VinnD
only_toplevel=true lvs_ignore=true
value="pulse(1.8 0 1ns 1ns 1ns 40ns 80ns)"}
C {lab_pin.sym} -290 120 0 0 {name=p17 sig_type=std_logic only_toplevel=true lvs_ignore=true lab=nD}
C {gnd.sym} -290 90 0 0 {name=l13 lab=GND
only_toplevel=true
lvs_ignore=true}
C {gnd.sym} -290 180 0 0 {name=l14 lab=GND
only_toplevel=true
lvs_ignore=true}
C {sky130_fd_pr/pfet3_01v8.sym} 40 30 3 0 {name=M1
L=0.15
W=0.5
body=VP
nf=1 mult=1
model=pfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/pfet3_01v8.sym} 40 -90 3 0 {name=M2
L=0.15
W=0.5
body=VP
nf=1 mult=1
model=pfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/nfet3_01v8.sym} 320 230 1 0 {name=M4
L=0.30
W=0.5
body=VN
nf=1 mult=1
model=nfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/nfet3_01v8.sym} 40 230 1 0 {name=M5
L=0.15
W=0.5
body=VN
nf=1 mult=1
model=nfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/nfet3_01v8.sym} 160 230 1 0 {name=M6
L=0.15
W=0.5
body=VN
nf=1 mult=1
model=nfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/nfet3_01v8.sym} 160 350 1 0 {name=M7
L=0.15
W=0.5
body=VN
nf=1 mult=1
model=nfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/pfet3_01v8.sym} 160 -90 3 0 {name=M8
L=0.15
W=0.5
body=VP
nf=1 mult=1
model=pfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/pfet3_01v8.sym} 160 30 3 0 {name=M9
L=0.15
W=0.5
body=VP
nf=1 mult=1
model=pfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/pfet3_01v8.sym} 320 -90 3 0 {name=M10
L=0.15
W=0.5
body=VP
nf=1 mult=1
model=pfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/pfet3_01v8.sym} 440 -90 3 0 {name=M11
L=0.15
W=0.5
body=VP
nf=1 mult=1
model=pfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/pfet3_01v8.sym} 440 30 3 0 {name=M12
L=0.15
W=0.5
body=VP
nf=1 mult=1
model=pfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/nfet3_01v8.sym} 440 230 1 0 {name=M13
L=0.15
W=0.5
body=VN
nf=1 mult=1
model=nfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/nfet3_01v8.sym} 440 350 1 0 {name=M14
L=0.15
W=0.5
body=VN
nf=1 mult=1
model=nfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/nfet3_01v8.sym} 40 350 1 0 {name=M15
L=0.15
W=0.5
body=VN
nf=1 mult=1
model=nfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/pfet3_01v8.sym} 320 30 3 0 {name=M16
L=0.15
W=0.5
body=VP
nf=1 mult=1
model=pfet_01v8
spiceprefix=X
}
