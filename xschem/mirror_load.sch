v {xschem version=3.4.8RC file_version=1.2}
G {}
K {}
V {}
S {}
E {}
N 160 -80 220 -80 {lab=#net1}
N 120 -140 120 -110 {lab=#net1}
N 120 -140 180 -140 {lab=#net1}
N 180 -140 180 -80 {lab=#net1}
N 120 -50 120 -20 {lab=VGND}
N 260 -50 260 -20 {lab=VGND}
N 120 -180 120 -140 {lab=#net1}
N 120 -280 120 -240 {lab=iref}
N -80 -50 -80 -20 {lab=VGND}
N -80 -140 120 -140 {lab=#net1}
N -80 -140 -80 -110 {lab=#net1}
N -200 -100 -180 -100 {lab=#net2}
N -180 -100 -180 -80 {lab=#net2}
N -180 -80 -120 -80 {lab=#net2}
N -200 -140 -180 -140 {lab=#net3}
N -180 -210 -180 -140 {lab=#net3}
N -180 -210 80 -210 {lab=#net3}
N -560 -120 -500 -120 {lab=ena}
N -560 -160 -540 -160 {lab=VDPWR}
N -540 -160 -540 -140 {lab=VDPWR}
N -540 -140 -500 -140 {lab=VDPWR}
N -520 -160 -500 -160 {lab=VAPWR}
N -520 -200 -520 -160 {lab=VAPWR}
N -560 -200 -520 -200 {lab=VAPWR}
N -560 -280 120 -280 {lab=iref}
N -560 -20 260 -20 {lab=VGND}
N -520 -80 -500 -80 {lab=VGND}
N -520 -80 -520 -20 {lab=VGND}
N -560 -360 260 -360 {lab=rail}
N 260 -360 260 -110 {lab=rail}
C {devices/title.sym} -490 120 0 0 {name=l1 author="Sylvain Munaut"}
C {devices/iopin.sym} -560 -280 0 1 {name=p1 lab=iref sim_pinnumber=5}
C {devices/ipin.sym} -560 -20 0 0 {name=p2 lab=VGND sim_pinnumber=1}
C {devices/ipin.sym} -560 -160 0 0 {name=p3 lab=VDPWR sim_pinnumber=2}
C {devices/ipin.sym} -560 -200 0 0 {name=p4 lab=VAPWR sim_pinnumber=3}
C {gf180mcu_fd_pr/nfet3_05v0.sym} 140 -80 0 1 {name=M1
L=1.50u
W=20.0u
body=VGND
nf=2
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=nfet_05v0
spiceprefix=X
}
C {gf180mcu_fd_pr/nfet3_05v0.sym} 240 -80 0 0 {name=M2
L=1.50u
W=1000u
body=VGND
nf=100
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=nfet_05v0
spiceprefix=X
}
C {gf180mcu_fd_pr/nfet3_05v0.sym} 100 -210 0 0 {name=M3
L=0.60u
W=20.0u
body=VGND
nf=2
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=nfet_05v0
spiceprefix=X
}
C {lv2hv.sym} -350 -120 0 0 {name=x1}
C {devices/ipin.sym} -560 -120 0 0 {name=p7 lab=ena sim_pinnumber=4}
C {gf180mcu_fd_pr/nfet3_05v0.sym} -100 -80 0 0 {name=M4
L=0.60u
W=20.0u
body=VGND
nf=2
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=nfet_05v0
spiceprefix=X
}
C {devices/iopin.sym} -560 -360 0 1 {name=p8 lab=rail sim_pinnumber=6}
