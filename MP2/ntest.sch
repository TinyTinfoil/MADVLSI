v {xschem version=3.4.7RC file_version=1.2}
G {}
K {}
V {}
S {}
E {}
B 2 -270 -720 530 -320 {flags=graph
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
divx=5
subdivx=1
xlabmag=1.0
ylabmag=1.0
dataset=-1
unitx=1
logx=0
logy=0
autoload=1
y1=0
y2=1.8
hilight_wave=0
only_toplevel=true lvs_ignore=true
color="4 5 6"
node="time
Y
a"
sim_type=tran
rawfile=$netlist_dir/inverter.raw
x1=-7.1977233e-09
x2=3.7039071e-08}
N 90 100 90 130 {lab=VN}
N 60 70 90 70 {lab=Vg}
N 60 70 60 100 {lab=Vg}
N 120 100 130 100 {lab=Y}
N 130 100 200 100 {lab=Y}
C {madvlsi/vsource.sym} -190 -170 0 0 {name=Vdd
only_toplevel=true
lvs_ignore=true
value=1.8}
C {code_shown.sym} 260 -280 0 0 {name=SPICE only_toplevel=true lvs_ignore=true value="
.param Nscale=0.5
.param Lch=0.15
.dc Vin 0 1.8 0.01
.save all
.control
  run
  plot Vg i(vmeas)
  set wr_vecnames
  set wr_singlescale
  wrdata output.csv Vg i(vmeas)
.endc"}
C {ipin.sym} 60 100 0 0 {name=p1 sig_type=std_logic lab=Vg}
C {sky130_fd_pr/corner.sym} 260 -30 0 0 {name=CORNER only_toplevel=true lvs_ignore=true corner=tt}
C {opin.sym} 200 100 0 0 {name=p2 sig_type=std_logic lab=Y}
C {madvlsi/vsource.sym} -140 -70 0 0 {name=Vin
only_toplevel=true lvs_ignore=true
value="1.8"}
C {lab_pin.sym} -140 -100 0 0 {name=p3 sig_type=std_logic only_toplevel=true lvs_ignore=true lab=Vg}
C {lab_pin.sym} -140 -40 0 0 {name=p7 sig_type=std_logic only_toplevel=true lvs_ignore=true lab=VN}
C {lab_pin.sym} -190 -140 0 0 {name=p8 sig_type=std_logic only_toplevel=true lvs_ignore=true lab=VN}
C {lab_pin.sym} -190 -200 0 0 {name=p9 sig_type=std_logic only_toplevel=true lvs_ignore=true lab=VP}
C {gnd.sym} -100 -140 0 0 {name=l1 lab=GND only_toplevel=true lvs_ignore=true}
C {madvlsi/vsource.sym} -100 -170 0 0 {name=Vss
only_toplevel=true
lvs_ignore=true
value=0}
C {lab_pin.sym} -100 -200 2 0 {name=p4 sig_type=std_logic only_toplevel=true lvs_ignore=true lab=VN}
C {madvlsi/nmos4.sym} 90 100 1 0 {name=M3
L=\{Lch\}
W=\{Nscale\}
nf=1 
mult=1
ad="'int((nf+1)/2) * W/nf * 0.29'" 
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'" 
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {iopin.sym} 90 130 2 0 {name=p10 lab=VN}
C {gnd.sym} 130 160 0 0 {name=l10 lab=GND}
C {ammeter.sym} 130 130 0 0 {name=vmeas savecurrent=true spice_ignore=0}
