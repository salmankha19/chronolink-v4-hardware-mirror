/* ES3C40P desk-clock case — set part, F6 render, F7 export STL. Print coupon FIRST. */
part = "front";   // front | back | stand | coupon | gauge | assembly
$fn = 64;
PCB_W=112.21; PCB_H=61.04; PCB_T=1.6;
HOLE_DX=104.21; HOLE_DY=53.04;   // VERIFY: holes 4mm from each edge
MODULE_T=8.0;                    // lens front->PCB back (fit-v3: lens recess 0.7, boss top = LFZ+MODULE_T = 8.7)
CLR=0.30; WALL=2.4; FRONT_T=2.6; BACK_T=2.4; R_OUT=6;
POCKET_D=1.9; POCKET_CLR=0.21; OPEN_X=83.82+0.4; OPEN_Y=56.6;   // fit-v4 aperture = LENS VA 83.82 + 0.4
WIN_L=4.2; WIN_R=6.5;            // BLACK border left / right of the lit area (user-observed; UPDATE if measured)
WIN_OFF=(WIN_L-WIN_R)/2;         // =-1.15 -> aperture centre, shifted toward the USB / left edge
GAP=19.0; PART_Z=13.0; TONGUE_H=1.5; TONGUE_W=1.2; JCLR=0.2;    // fit-v4 GAP 19: pocket walls start at
                                 // BIZ-SPK_ZH = 13.7, i.e. 0.7 ABOVE the seam PART_Z=13 -> the whole speaker
                                 // pocket (walls + lips) stays inside the back tub
USB_ZC=9.6;                      // = 0.7 + M  (M = lens-front to USB-C centre; UPDATE if user supplies M)
                                 // port is centred at USB_ZC and lies FULLY below the seam (PART_Z=13),
                                 // so the left tongue stays continuous
LED_POS=[15.9,1.5];              // measured LED centre
GLOW_T=0.6;                      // LED glow membrane thickness (0.6 = 3 layers @0.2; 0.4 = max)
SPK_POS=[-27,-13]; SPK=[40.6,28.1,1.2];   // speaker footprint (40.6 x 28.1 x 1.2 rim)
SPK_ZH=12.0;                             // speaker pocket walls: BIZ-SPK_ZH (=15.7) .. BIZ (=27.7) = lip band bottom
SPK_LIP=2.0;                             // UNUSED since fit-v3: the two retainer lips are now a literal
                                         // 4 mm band (BIZ-12 .. BIZ-8 = 15.7..19.7), see spk_pocket()
BATT_EN=true; BATT_POS=[38,-14]; BATT=[30,20,2];   // battery bay: 1 mm recess + 2x dia3.5 zip holes
BTN_X=52; BTN_Y=[-10,10]; BTN_D=2.5;    // VERIFY
BTN_EN=false;  // BOOT/RESET face rear; no front pinholes
WIN=7; WIN_T=0.6; TUN=1.2; LED_HOLE=12.2; LED_PLATE=12.0; LED_FLANGE=16;
BOSS_D=9; PILOT=2.6; SCREW=3.4; CBORE=7.0; CBORE_DP=7.1;   // 4x M3x20 ONLY, bosses Ø9,
                                         // nut-v7: head seat 23.0 -> M3x20 tip 3.0 into lowered nut
                                         // (seat = BOZ-CBORE_DP = 30.1-7.1 = 23.0, cut Z 23.0..30.1); PILOT unused
NUT_H=2.5;                               // UNUSED since fit-v4 (nut-v7: the hex pocket is a literal h=2.5
                                         // from FRONT_T, Z 2.6..5.1, in nut_boss()); kept so the M3 hex nut
                                         // thickness (2.4, 0.1 clear) stays documented
USB_SEAT_D=1.2; USB_SEAT_W=13.0; USB_SEAT_H=6.0;   // USB overmold shoulder seat: 13(Y) x 6(Z) x 1.2 deep
IW=PCB_W+2*CLR; IH=PCB_H+2*CLR; OW=IW+2*WALL; OH=IH+2*WALL;
LFZ=FRONT_T-POCKET_D; PBZ=LFZ+MODULE_T; PFZ=PBZ-PCB_T;
B1=PFZ-0.3; BIZ=PBZ+GAP; BOZ=BIZ+BACK_T; B2=PBZ+0.2;
HX=HOLE_DX/2; HY=HOLE_DY/2;
// NOTE: rounding = offset(r)offset(-r); requires w>2r AND h>2r.
//       h==2r degenerates the eroded core -> shape renders EMPTY.
module rrect(w,h,r,z0,z1){translate([0,0,z0])linear_extrude(z1-z0)offset(r=r)offset(r=-r)square([w,h],center=true);}
module cz(d,h,x,y,z0){translate([x,y,z0])cylinder(d=d,h=h);}
module bz(w,h,d,x,y,z0){translate([x-w/2,y-h/2,z0])cube([w,h,d]);}
module usb(){ translate([-OW/2,0,USB_ZC]) rotate([0,90,0]) rrect(5,12,2.0,-4,4); }
module corners(){for(x=[HX,-HX])for(y=[HY,-HY])translate([x,y,0])children();}
module nut_boss(cx, cy){
 a = atan2(-cy, -cx);                 // inward diagonal toward case centre (cx,cy from corners())
 difference(){
  cz(BOSS_D, B1-FRONT_T, 0,0, FRONT_T);
  translate([0,0,FRONT_T]) rotate([0,0,a+60]) cylinder(d=6.6, h=2.5, $fn=6); // flat faces channel
  translate([0,0,FRONT_T]) rotate([0,0,a]) translate([0,-3.45,0]) cube([6.5,6.9,2.5]);   // x' 0..6.5 = INWARD
  cz(SCREW, B1+0.5-5.1, 0,0, 5.1);
 }
}
module front(){
 difference(){
  union(){
   difference(){
    rrect(OW,OH,R_OUT,0,PART_Z);
    rrect(IW,IH,3.6,FRONT_T,PART_Z+1);
    rrect(94.57+2*POCKET_CLR,60.88+2*POCKET_CLR,2.5,LFZ,FRONT_T+0.01);
    translate([WIN_OFF,0,0]) rrect(OPEN_X, OPEN_Y, 1.5, -0.5, LFZ+0.01);
                           // fit-v4 window: 84.22 wide @ -1.15 -> X -43.26..+40.96, covers 4.03 (L)
                           // and 6.33 (R) of the 94.57 module outline = the measured black borders
    if(BTN_EN)for(y=BTN_Y)cz(BTN_D,FRONT_T+1,BTN_X,y,-0.5);
                           // nut-v7: the Ø3.4 plate punch is GONE -> the bezel face is solid across the
                           // corners (plate 0..2.6); the ceiling hole of nut_boss() ends at 7.3 and the
                           // screw stops at the nut, an M3x25 bottoms on the plate top at Z 2.6 (banned)
   }
   for(cy=[HY,-HY])for(cx=[HX,-HX])translate([cx,cy,0]) nut_boss(cx,cy);
                           // nut-v8: the slide-in channel runs along the DIAGONAL toward the case
                           // centre; cx,cy are the corner coords (nut_boss() needs them as
                           // ARGUMENTS - OpenSCAD variables are definition-scoped, so a
                           // zero-argument module could not see a caller's loop variables)
   difference(){rrect(IW+2*TONGUE_W,IH+2*TONGUE_W,4.2,PART_Z,PART_Z+TONGUE_H);
                rrect(IW,IH,3.6,PART_Z-0.1,PART_Z+TONGUE_H+0.1);}
  }
  usb();                  // OUTER: USB-C port, fully in the FRONT half (Z USB_ZC+-2.5 = 7.1..12.1,
                          //        top edge 0.9 below the seam) -> the left tongue stays continuous
  translate([-OW/2,0,USB_ZC]) rotate([0,90,0]) rrect(USB_SEAT_H,USB_SEAT_W,2.5,-1,USB_SEAT_D);
                          // OUTER: USB overmold shoulder seat, concentric with the port:
                          //        13 (Y) x 6 (Z) x 1.2 deep from the outer face (Z 6.6..12.6)
 }}
module back(){
 difference(){
  union(){
   difference(){
    rrect(OW,OH,R_OUT,PART_Z,BOZ);
    rrect(IW+0.2,IH+0.2,3.6,PART_Z-0.01,BIZ);
    difference(){rrect(IW+2*TONGUE_W+2*JCLR,IH+2*TONGUE_W+2*JCLR,4.4,PART_Z-0.01,PART_Z+TONGUE_H+JCLR);
                 rrect(IW-2*JCLR,IH-2*JCLR,3.4,PART_Z-0.1,PART_Z+TONGUE_H+JCLR+0.1);}
    usb();                 // no-op now: the port sits at Z 7.1..12.1, below the seam at PART_Z=13,
                           // kept so the port position has a single definition for both halves
    for(vx=[-40,-25,-10,5,20,35])bz(8,8,2.2,vx,OH/2,19);
    for(vy=[-18,-10])bz(8,6,2.2,OW/2,vy,17);
    translate(LED_POS)bz(10,10,1.6,0,0,BOZ-0.8);   // glow window, OUTER recess (0.8 deep)
    translate(LED_POS)bz(10,10,BACK_T-GLOW_T,0,0,BIZ-0.8);   // glow window, INNER bore: cut up to
                                                   // BOZ-0.8-GLOW_T -> solid membrane GLOW_T thick
                                                   // at BOZ-0.8-GLOW_T .. BOZ-0.8 (28.7..29.3)
   }
   corners()cz(BOSS_D,BIZ-B2,0,0,B2);
   spk_pocket();
   translate(LED_POS) difference(){                // LED light-shield TUBE 14x14 outer / 10x10 inner:
     rrect(14,14,1, PBZ+1.2, BIZ+0.1);             // Z 9.9..27.8 = 1.2 above the PCB back (8.7), fused
     rrect(10,10,1, PBZ+1.1, BIZ+0.2);             // 0.1 into the floor (BIZ=27.7); inner 10x10 lines
   }                                               // up with the glow-window bore -> continuous path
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
  translate([0, 9.75,0]) rrect(42,4.5,1.5, BIZ-12, BIZ-8);
  translate([0,-9.75,0]) rrect(42,4.5,1.5, BIZ-12, BIZ-8);
 }
}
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
if(part=="front")front();
else if(part=="back")translate([0,0,-PART_Z])back();
else if(part=="stand")stand();
else if(part=="coupon")coupon();
else if(part=="gauge")gauge();
else{color("white")front();color("gray")back();
     color("green",0.4)translate([0,0,PFZ])bz(PCB_W,PCB_H,PCB_T,0,0,0);}