/* ES3C40P desk-clock case — set part, F6 render, F7 export STL. Print coupon FIRST. */
part = "front";   // front | back | led | stand | coupon | assembly
$fn = 64;
PCB_W=112.21; PCB_H=61.04; PCB_T=1.6;
HOLE_DX=104.21; HOLE_DY=53.04;   // VERIFY: holes 4mm from each edge
MODULE_T=11.45;                  // lens front->PCB back worst case; if coupon gaps, set 6.0
CLR=0.30; WALL=2.4; FRONT_T=2.6; BACK_T=2.4; R_OUT=6;
POCKET_D=1.9; POCKET_CLR=0.21; OPEN_X=84.8; OPEN_Y=57.0;
GAP=12.45; PART_Z=13.0; TONGUE_H=1.5; TONGUE_W=1.2; JCLR=0.2;
LED_POS=[13.9,-4.5];             // VERIFY
SPK_POS=[-27,-13]; SPK=[40.6,28.1,1.2];   // speaker footprint (40.6 x 28.1 x 1.2 rim)
SPK_ZH=9.0;                              // speaker pocket wall height: BIZ-SPK_ZH (=15.6) .. BIZ
SPK_LIP=2.0;                             // lips at the OPEN end: BIZ-SPK_ZH (=15.6) .. +SPK_LIP (=17.6)
BATT_EN=true; BATT_POS=[38,-14]; BATT=[30,20,2];   // battery bay: 1 mm recess + 2x dia3.5 zip holes
BTN_X=52; BTN_Y=[-10,10]; BTN_D=2.5;    // VERIFY
BTN_EN=false;  // BOOT/RESET face rear; no front pinholes
WIN=7; WIN_T=0.6; TUN=1.2; LED_HOLE=12.2; LED_PLATE=12.0; LED_FLANGE=16;
BOSS_D=7; PILOT=2.6; SCREW=3.4; CBORE=6.2; CBORE_DP=3;   // 4x M3x20
IW=PCB_W+2*CLR; IH=PCB_H+2*CLR; OW=IW+2*WALL; OH=IH+2*WALL;
LFZ=FRONT_T-POCKET_D; PBZ=LFZ+MODULE_T; PFZ=PBZ-PCB_T;
B1=PFZ-0.3; BIZ=PBZ+GAP; BOZ=BIZ+BACK_T; B2=PBZ+0.2;
HX=HOLE_DX/2; HY=HOLE_DY/2;
// NOTE: rounding = offset(r)offset(-r); requires w>2r AND h>2r.
//       h==2r degenerates the eroded core -> shape renders EMPTY.
module rrect(w,h,r,z0,z1){translate([0,0,z0])linear_extrude(z1-z0)offset(r=r)offset(r=-r)square([w,h],center=true);}
module cz(d,h,x,y,z0){translate([x,y,z0])cylinder(d=d,h=h);}
module bz(w,h,d,x,y,z0){translate([x-w/2,y-h/2,z0])cube([w,h,d]);}
module usb(){ translate([-OW/2,0,13]) rotate([0,90,0]) rrect(5,12,2.0,-4,4); }
module corners(){for(x=[HX,-HX])for(y=[HY,-HY])translate([x,y,0])children();}
module front(){
 difference(){
  union(){
   difference(){
    rrect(OW,OH,R_OUT,0,PART_Z);
    rrect(IW,IH,3.6,FRONT_T,PART_Z+1);
    rrect(94.57+2*POCKET_CLR,60.88+2*POCKET_CLR,2.5,LFZ,FRONT_T+0.01);
    rrect(OPEN_X,OPEN_Y,1.5,-0.5,LFZ+0.01);
    if(BTN_EN)for(y=BTN_Y)cz(BTN_D,FRONT_T+1,BTN_X,y,-0.5);
   }
   corners()cz(BOSS_D,B1-FRONT_T,0,0,FRONT_T);
   difference(){rrect(IW+2*TONGUE_W,IH+2*TONGUE_W,4.2,PART_Z,PART_Z+TONGUE_H);
                rrect(IW,IH,3.6,PART_Z-0.1,PART_Z+TONGUE_H+0.1);}
  }
  corners()cz(PILOT,7,0,0,B1-7+0.01);
  usb();                  // OUTER: cuts the rim AND the tongue (connector straddles the seam)
 }}
module back(){
 difference(){
  union(){
   difference(){
    rrect(OW,OH,R_OUT,PART_Z,BOZ);
    rrect(IW+0.2,IH+0.2,3.6,PART_Z-0.01,BIZ);
    difference(){rrect(IW+2*TONGUE_W+2*JCLR,IH+2*TONGUE_W+2*JCLR,4.4,PART_Z-0.01,PART_Z+TONGUE_H+JCLR);
                 rrect(IW-2*JCLR,IH-2*JCLR,3.4,PART_Z-0.1,PART_Z+TONGUE_H+JCLR+0.1);}
    usb();
    for(vx=[-45,-33,-21,5,15])bz(8,8,2.2,vx,-OH/2,15);
    for(vx=[-40,-25,-10,5,20,35])bz(8,8,2.2,vx,OH/2,19);
    for(vy=[-18,-10])bz(8,6,2.2,OW/2,vy,17);
    translate(LED_POS)bz(LED_HOLE,LED_HOLE,BACK_T+1,0,0,BIZ-0.5);
   }
   corners()cz(BOSS_D,BIZ-B2,0,0,B2);
   spk_pocket();
  }
  corners(){cz(SCREW,BOZ-B2+1,0,0,B2-0.5); cz(CBORE,CBORE_DP+0.5,0,0,BOZ-CBORE_DP);}
  translate(SPK_POS)for(gx=[-16:8:16])for(gy=[-10,-3,3,10])
   translate([gx,gy,0])cz(3.0,BOZ-BIZ+1,0,0,BIZ-0.5);          // 20 floor grille holes in front of cone
  if(BATT_EN){
   translate([38,-14,0]) rrect(30,20,2, BIZ-0.01, BIZ+1.0);
   for(bx=[30,46]) translate([bx,-14,0]) cz(3.5, BOZ-BIZ+1, 0,0, BIZ-0.5);
  }
 }}
module spk_pocket(){
 translate(SPK_POS){
  translate([0,-15.25,0]) rrect(42,2.5,0.8, BIZ-SPK_ZH, BIZ);
  for(sx=[-21.25,21.25]) for(sy=[-10,10])
    translate([sx,sy,0]) rrect(2.5,8,0.8, BIZ-SPK_ZH, BIZ);
  translate([0, 9.75,0]) rrect(42,4.5,1.5, BIZ-SPK_ZH, BIZ-SPK_ZH+SPK_LIP);
  translate([0,-9.75,0]) rrect(42,4.5,1.5, BIZ-SPK_ZH, BIZ-SPK_ZH+SPK_LIP);
 }
}
module led(){
 difference(){
  union(){
   translate(LED_POS)rrect(LED_PLATE,LED_PLATE,1,BIZ,BOZ);
   translate(LED_POS)rrect(LED_FLANGE,LED_FLANGE,1.5,BIZ-1.2,BIZ);
   translate(LED_POS)difference(){rrect(WIN+2*TUN,WIN+2*TUN,1,PBZ+0.5,BIZ-1.2);
                                  rrect(WIN,WIN,0.5,PBZ+0.4,BIZ-1.1);}
  }
  translate(LED_POS)rrect(WIN,WIN,0.5,BIZ-0.01,BOZ-WIN_T);
 }}
module stand(){
 difference(){
  bz(110,50,32,0,0,0);
  translate([0,-6,6])rotate([-15,0,0])bz(112,28.5,50,0,0,0);
  bz(114,40,25,0,-27,12);
  bz(16,34,7,0,10,6);
 }}
module coupon(){
 difference(){
  union(){
   difference(){bz(36,22,2.6,0,0,0); bz(16,12,1.91,-9,0,0.7);}
   cz(7,7.65,12,0,2.6);
   cz(3.1,5,4,0,2.6);
  }
  cz(2.6,7,12,0,3.25);
 }}
module gauge(){
 difference(){
   bz(PCB_W,PCB_H,1.2,0,0,0);
   bz(PCB_W-16,PCB_H-16,1.3,0,0,-0.05);   // 8 mm rim, lightened centre
 }
 corners()cz(3.1,4,0,0,1.2);               // 4x Ø3.1 x 4 pins at hole centres
}
module skeleton(){
 // A speaker DEPTH gauge: open box, internal 40.6x28.1 x 10.5 deep, floor 2.4
 translate([-60,0,0]) difference(){ bz(46,33,12.9,0,0,0); bz(40.6,28.1,10.5,0,0,2.4); }
 // B STACK gauge: lens pocket floor 0.7 (1.9 deep) + boss top at 0.7+7.3=8.0
 translate([0,0,0]) difference(){
   union(){ difference(){ bz(36,22,2.6,0,0,0); bz(16,12,1.91,-9,0,0.7); }
            cz(7,5.4,12,0,2.6); cz(3.1,5,4,0,2.6); }
   cz(2.6,7,12,0,3.25); }
 // C WINDOW ring: lens-OD outline, VA opening offset +2.875 in X, 2mm thick
 translate([60,90,0]) difference(){ bz(95,61,2,0,0,0);
   translate([2.875,0,0]) bz(84.4,56.6,3,0,0,-0.5); }
}
if(part=="front")front();
else if(part=="back")translate([0,0,-PART_Z])back();
else if(part=="led")translate([0,0,BOZ])rotate([180,0,0])translate([-LED_POS[0],-LED_POS[1],0])led();
else if(part=="stand")stand();
else if(part=="coupon")coupon();
else if(part=="gauge")gauge();
else if(part=="skeleton")skeleton();
else{color("white")front();color("gray")back();color("white")led();
     color("green",0.4)translate([0,0,PFZ])bz(PCB_W,PCB_H,PCB_T,0,0,0);}