v {xschem version=3.4.8RC file_version=1.2}
G {}
K {}
V {}
S {}
E {}
N -110 -330 -110 -320 {
lab=VAPWR}
N -110 -260 -110 -250 {
lab=GND}
N 0 -260 0 -250 {
lab=GND}
N 0 -330 0 -320 {
lab=ctrl}
N -200 -330 -200 -320 {
lab=VDPWR}
N -200 -260 -200 -250 {
lab=GND}
N -160 20 -160 40 {lab=GND}
N -160 20 -140 20 {lab=GND}
N -160 -40 -140 -40 {lab=VAPWR}
N -160 -20 -140 -20 {lab=VDPWR}
N -160 -0 -140 -0 {lab=ctrl}
N 160 -140 180 -140 {lab=VAPWR}
N 160 -40 180 -40 {lab=iref}
N 180 -140 260 -140 {lab=VAPWR}
N 260 -140 260 -100 {lab=VAPWR}
N 260 -40 260 -20 {lab=iref}
N 160 -20 260 -20 {lab=iref}
N 260 -20 360 -20 {lab=iref}
N 360 -40 360 -20 {lab=iref}
N 360 -140 360 -100 {lab=VAPWR}
N 260 -140 360 -140 {lab=VAPWR}
N 180 -140 180 -120 {lab=VAPWR}
N 180 -60 180 -40 {lab=iref}
C {devices/code.sym} 180 -330 0 0 {name=SIMULATION
only_toplevel=false 
value="
.model Dideal D (Ron=1u Roff=1Meg Vfwd=1m)
.param mc_mm_switch=0
.control
tran 100p 5u
write tb_rdson.raw
*quit 0
.endc
.end
"}
C {devices/vsource.sym} -110 -290 0 0 {name=V2 value=3.3 savecurrent=false}
C {devices/gnd.sym} -110 -250 0 0 {name=l2 lab=GND}
C {devices/lab_pin.sym} -110 -330 2 1 {name=p5 sig_type=std_logic lab=VAPWR
}
C {devices/vsource.sym} 0 -290 0 0 {name=V3 value="PULSE(3.3 0 5n 0 0 1u 2u)" savecurrent=false}
C {devices/gnd.sym} 0 -250 0 0 {name=l4 lab=GND}
C {devices/lab_pin.sym} 0 -330 2 1 {name=p3 sig_type=std_logic lab=ctrl
}
C {devices/vsource.sym} -200 -290 0 0 {name=V1 value=3.3 savecurrent=false}
C {devices/gnd.sym} -200 -250 0 0 {name=l5 lab=GND}
C {devices/lab_pin.sym} -200 -330 2 1 {name=p8 sig_type=std_logic lab=VDPWR
}
C {devices/lab_pin.sym} -160 -20 2 1 {name=p9 sig_type=std_logic lab=VDPWR
}
C {devices/isource.sym} 260 -70 0 0 {name=I1 value=100u savecurrent=true}
C {devices/gnd.sym} -160 40 0 0 {name=l8 lab=GND}
C {devices/lab_pin.sym} -160 -40 2 1 {name=p12 sig_type=std_logic lab=VAPWR
}
C {devices/code.sym} 320 -330 0 0 {name=TT_MODELS
only_toplevel=true
format="tcleval( @value )"
value="
.include design.ngspice
.lib sm141064.ngspice typical
"
spice_ignore=false}
C {mirror_load.sym} 10 -10 0 0 {name=x1}
C {devices/lab_pin.sym} -160 0 2 1 {name=p2 sig_type=std_logic lab=ctrl
}
C {devices/lab_pin.sym} 160 -140 2 1 {name=p1 sig_type=std_logic lab=VAPWR
}
C {devices/diode.sym} 360 -70 2 0 {name=D1 model=Dideal area=1}
C {devices/lab_pin.sym} 360 -20 2 0 {name=p4 sig_type=std_logic lab=iref
}
C {devices/res.sym} 180 -90 0 0 {name=R1
value=10
footprint=1206
device=resistor
m=1}
C {devices/lab_pin.sym} 180 -40 2 0 {name=p6 sig_type=std_logic lab=rail
}
