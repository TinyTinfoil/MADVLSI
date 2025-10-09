v {xschem version=3.4.7RC file_version=1.2}
G {}
K {}
V {}
S {}
E {}
N -20 60 110 60 {lab=VN}
N 110 60 240 60 {lab=VN}
N 240 60 370 60 {lab=VN}
N -20 -50 10 -50 {lab=VP}
N 10 -70 10 -50 {lab=VP}
N 10 -70 370 -70 {lab=VP}
N 370 -70 370 -50 {lab=VP}
N 240 -70 240 -50 {lab=VP}
N 110 -70 110 -50 {lab=VP}
C {DFF.sym} -30 0 0 0 {name=x1}
C {DFF.sym} 100 0 0 0 {name=x2}
C {sky130_fd_pr/corner.sym} -450 -50 0 0 {name=CORNER only_toplevel=true lvs_ignore=true corner=ss}
C {madvlsi/vsource.sym} -230 100 0 0 {name=VinCLK
only_toplevel=true lvs_ignore=true
value="pulse(0 1.8 5ns 1ns 1ns 8ns 20ns)"}
C {lab_pin.sym} -230 70 0 0 {name=p1 sig_type=std_logic only_toplevel=true lvs_ignore=true lab=CLK}
C {ipin.sym} -90 30 0 0 {name=p20 sig_type=std_logic lab=CLK sim_pinnumber=0}
C {lab_pin.sym} -230 160 0 0 {name=p3 sig_type=std_logic only_toplevel=true lvs_ignore=true lab=D}
C {madvlsi/vsource.sym} -230 190 0 0 {name=VinD
only_toplevel=true lvs_ignore=true
value="pulse(0 1.8 0.01ns 1ns 1ns 15ns 100ns)"}
C {ipin.sym} -90 -10 0 0 {name=p9 sig_type=std_logic lab=D sim_pinnumber=0}
C {madvlsi/vsource.sym} -230 280 0 0 {name=VinnD
only_toplevel=true lvs_ignore=true
value="pulse(1.8 0 1ns 1ns 1ns 15ns 100ns)"}
C {lab_pin.sym} -230 250 0 0 {name=p17 sig_type=std_logic only_toplevel=true lvs_ignore=true lab=nD}
C {ipin.sym} -90 10 0 0 {name=p11 sig_type=std_logic lab=nD sim_pinnumber=0}
C {opin.sym} 430 10 0 0 {name=p16 sig_type=std_logic lab=nQ}
C {code_shown.sym} 50 150 0 0 {name=SPICE only_toplevel=true lvs_ignore=true value="
.ic v(Q)=0 v(Q0)=0 v(Q1)=0 v(Q2)=0 
.tran 0.01ns 100ns
.save all
.control
  run
  plot v(D) v(Q) v(CLK)
  write shiftreg.raw
.endc"}
C {lab_pin.sym} 40 30 0 0 {name=p13 sig_type=std_logic lab=CLK}
C {DFF.sym} 230 0 0 0 {name=x3}
C {lab_pin.sym} 170 30 0 0 {name=p4 sig_type=std_logic lab=CLK}
C {DFF.sym} 360 0 0 0 {name=x4}
C {lab_pin.sym} 300 30 0 0 {name=p5 sig_type=std_logic lab=CLK}
C {gnd.sym} -230 130 0 0 {name=l12 lab=GND only_toplevel=true lvs_ignore=true}
C {gnd.sym} -230 220 0 0 {name=l13 lab=GND only_toplevel=true lvs_ignore=true}
C {gnd.sym} -230 310 0 0 {name=l14 lab=GND only_toplevel=true lvs_ignore=true}
C {madvlsi/vsource.sym} -210 400 0 0 {name=VDD
only_toplevel=true
lvs_ignore=true
value=1.8}
C {lab_pin.sym} -210 430 0 0 {name=p8 sig_type=std_logic only_toplevel=true lvs_ignore=true lab=VN}
C {gnd.sym} -120 430 0 0 {name=l2 lab=GND only_toplevel=true lvs_ignore=true}
C {madvlsi/vsource.sym} -120 400 0 0 {name=Vss
only_toplevel=true
lvs_ignore=true
value=0}
C {lab_pin.sym} -120 370 2 0 {name=p15 sig_type=std_logic only_toplevel=true lvs_ignore=true lab=VN}
C {lab_pin.sym} -210 370 0 0 {name=p10 sig_type=std_logic only_toplevel=true lvs_ignore=true lab=VP}
C {iopin.sym} -20 -50 3 0 {name=p12 lab=VP}
C {opin.sym} 300 -10 3 0 {name=p2 sig_type=std_logic lab=Q0}
C {opin.sym} 430 -10 0 0 {name=p6 sig_type=std_logic lab=Q}
C {opin.sym} 170 -10 3 0 {name=p18 sig_type=std_logic lab=Q1}
C {opin.sym} 40 -10 3 0 {name=p19 sig_type=std_logic lab=Q2}
C {iopin.sym} 370 60 3 1 {name=p26 lab=VN}
