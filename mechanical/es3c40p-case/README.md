# ES3C40P Desk Clock Case

Parametric OpenSCAD enclosure for the **ES3C40P 4.0" landscape display** on the
ChronoLink / WifiClock v4 mainboard (PCB 112.21 x 61.04 mm, 1.6 mm thick).
Two-piece shell held together by 4 **M3x20** screws through the PCB into **inverted
M3 hex nut traps** in the front bosses (nut slid in **diagonally** from the cavity centre,
flat-first, clamped against the boss ceiling), and a wedge desk stand. The status LED glows
through an **integrated 10 x 10 mm thin-wall window** in the back tub, fed by an internal
**14 x 14 / 10 x 10 light-shield tube** (no separate LED part).

> **M3x20 screws ONLY (DIN 912) with M3 DIN 934 full nuts.** The head seat is at `Z 23.0`;
> an M3x25 would run its tip into the now **solid** bezel plate at `Z 2.6` and stop
> **4.6 mm short** of seating (head 0.5 mm proud of the back face). See
> [Screw engagement](#screw-engagement-m3-x-20-only-nut-v8).

## nut-v8 changes (current, on top of nut-v7 — branch `fix/es3c40p-nut-v7`, PR #18)

**Front only.** One module (`nut_boss`) was rewritten; the back tub, the screw stack, the
ceiling, the plate and every other part are untouched.

| # | Change | Where |
|---|--------|-------|
| 1 | **Channel now runs along the INWARD DIAGONAL** (corner -> case centre), not straight in `-X` / `+X`: `a = atan2(-cy, -cx)`, the 6.9 x 2.5 slot is cut from the boss axis **6.5 mm inward along that diagonal** | `module nut_boss(cx, cy)` |
| 2 | **Hex rotated so the nut slides in FLAT-FIRST**: `rotate([0,0,a+60]) cylinder(d=6.6, h=2.5, $fn=6)` — the flats are parallel to the insertion diagonal, so the 6.9 channel sees the nut's **5.5 mm across-flats** (0.70 mm/side), not its 6.35 across-corners | `module nut_boss(cx, cy)` |
| 3 | **Call site passes the corner coordinates**: `for(cy=[HY,-HY])for(cx=[HX,-HX])translate([cx,cy,0]) nut_boss(cx,cy);` (replaces `nut_boss(d)`) — see the two notes below | `front()` union |

`module nut_boss(cx, cy)` as it now stands:

```openscad
module nut_boss(cx, cy){
 a = atan2(-cy, -cx);                 // inward diagonal toward case centre (cx,cy from corners())
 difference(){
  cz(BOSS_D, B1-FRONT_T, 0,0, FRONT_T);
  translate([0,0,FRONT_T]) rotate([0,0,a+60]) cylinder(d=6.6, h=2.5, $fn=6); // flat faces channel
  translate([0,0,FRONT_T]) rotate([0,0,a]) translate([0,-3.45,0]) cube([6.5,6.9,2.5]);   // x' 0..6.5 = INWARD
  cz(SCREW, B1+0.5-5.1, 0,0, 5.1);
 }
}
```

**Two deviations from the requested verbatim text, both forced by the geometry — please
read these:**

1. **`nut_boss()` cannot be a zero-argument module.** OpenSCAD variables are *definition*
   scoped: `corners() nut_boss();` gives the module a translated child but **no** `cx`/`cy`
   in scope, so `atan2(-cy,-cx)` evaluates on `undef` (`WARNING: Ignoring unknown variable
   'cy'`, `rotate(a=[0,0,undef])`). The body is the requested text verbatim; only the
   parameter list gained `(cx, cy)` and the call site now binds them:
   `for(cy=[HY,-HY])for(cx=[HX,-HX])translate([cx,cy,0]) nut_boss(cx,cy);` (the same four
   corners `corners()` visits). This *is* the "per-corner angle" the request asked for.
2. **The verbatim cube points the channel OUTWARD, not inward.** In the frame rotated by
   `a = atan2(-cy,-cx)` the **local +X axis is the INWARD diagonal**, so
   `translate([-6.5,-3.45,0]) cube([6.5,6.9,2.5])` cuts `x' -6.5 … 0` = **outboard** — the
   mouth ends up on the case *corner* and the hex pocket stays sealed on the inboard side
   (measured on a verbatim render: inboard `t = 4.0` **solid**, outboard `t = 1 … 4` void,
   volume 15.6431 cm3 / 4052 triangles — nothing could be inserted). Fixed with
   `translate([0,-3.45,0]) cube([6.5,6.9,2.5])` (local `x' 0 … +6.5` = **inward**), which is
   what `CH_L = 6.5` ("6.5 mm inward along the diagonal") describes. `a` itself, the hex
   line and the ceiling-hole line are unchanged — and note the hex is **identical either
   way**, a hexagon repeats every 60 deg, so `a` vs `a+180` is the same pocket.

**Why the diagonal.** The v7 channel was axis-aligned, so the nut had to be threaded in
from the side of the boss with the pocket behind the plate edge; the v8 slot runs straight
out of the corner boss **toward the cavity centre** — the direction your tweezers naturally
come from — and the flat-first orientation means the nut is guided on its **flats**
(6.9 - 5.5 = 0.70 mm/side) instead of being wedged corner-first through a 6.9 slot
(6.35 across corners = 0.275/side, and the nut can rotate and jam).

**Retention (unchanged mechanics, corrected wording): the PCB does NOT cap the nut.**
The nut is held by:

* the **plate below** it (`Z 0 … 2.6`, solid at all 4 corner axes),
* the **boss ceiling above** it (`Z 5.1 … 6.8`, 1.7 mm, solid over pocket *and* channel,
  only the Ø3.4 screw hole) — the nut's 0.10 mm lift,
* the **screw through it** laterally: the M3x20 passes the ceiling's Ø3.4 and the nut; the
  nut cannot leave the boss while a screw is in it (0.70 mm/side of channel play, the screw
  pins it on the boss axis).

Nothing closes the **mouth** itself: with the module out and no screw driven, a nut can
still slide back out along the diagonal. **Slide the nuts in BEFORE seating the module (or
drive each screw as soon as its nut is in place).**

**Where the nut sits.** The channel (6.90) is wider than the pocket's across-flats
(5.716), so the pocket's **mouth-side flats are opened** by the channel (measured: the
channel's outboard end face is at `t = 0.001` from the boss axis); the nut is located by
the **outboard half-hex** (vertex at `t = -3.30`, flats at `s = ±2.858`), the **channel
side walls** and the **screw**. Fit: nut AF 5.5 in the 6.9 channel = **0.70 mm/side**
(AC 6.35 = 0.275/side), pocket AF 5.716 = 0.108/side, pocket height 2.5 vs nut 2.4 =
**0.10 mm lift**.

**Does it clear the cavity?** Yes. The mouth centre is at **`(±46.312, ±23.572)`** — 6.5 mm
from the boss axis `(±52.105, ±26.520)` along the 26.975 deg diagonal — well inside the
cavity opening (`|X| < 47.495`, `|Y| < 30.65`): 81/81 void samples per corner along the
diagonal at `Z 3.0 / 4.0 / 5.0` (`t = 1.0 … 6.3`, `s = ±3.2`). The **outboard** side stays
solid: the outward-diagonal ray is solid every 0.1 mm at `Z 3.0 / 4.0` from the hex vertex
(3.30) to the boss OD (4.50) and again from 4.65 to the outer surface, `+X` and `+Y` rays
32/32 solid each, **outer skin 2.428 mm** (outer surface 6.928 mm from the boss axis).
(The 0.03 mm crease between the Ø9 boss and the corner cavity arc at `t ~ 4.5` is void in
nut-v7 too — it is the pre-existing boss/corner-arc junction, not a new leak.)

**Printing: unchanged.** Front bezel **face down**, no supports. The ceiling at `Z 5.1`
bridges **7.80 mm** along the diagonal (outboard hex vertex 3.30 -> pillar edge 4.50) and
**6.90 mm** across the channel — slightly *longer* than nut-v7's 7.36 mm, because the slot
now reaches the pillar edge instead of dying inside the boss.

**Re-rendered: `stl/front_bezel.stl` only** — **15.6390 cm3**, 3924 triangles (nut-v7:
15.6390 cm3, 3908 triangles: the volume is **unchanged to 5 decimals**, the 16 extra facets
are the diagonal slot walls). `stl/back_tub.stl` (**36.7289 cm3**, 12104 triangles),
`desk_stand`, `fit_test_coupon` and `hole_pattern_gauge` were **not** re-rendered and are
**byte-identical** (sha256 prefixes `B725119EAF2CBFAE`, `39D74E8DF3E76E39`,
`727F8F487591EFB8`, `82942BF97E6A0938` before and after, and all four are clean against
`HEAD`; `front_bezel` went `0C0F77D09DA68EED` -> `B5BFAA3068E02FFF`). Note that OpenSCAD
2021.01 does **not** reproduce STL bytes on a re-render of the same source (facet order):
two renders of this exact model gave `CBEABB61430C834A` and `B5BFAA3068E02FFF` with the same
**15.6390 cm3 / 3924 triangles** — so byte-identity is only claimed for the four parts that
were **not** re-rendered. Gate: front **15.6390** is inside
`15.50 … 15.70` (the patch is volume-neutral because the diagonal slot removes the same
sliver the straight one did); back **36.7289** unchanged.

Probed on the rendered STLs with the nut-v8 script — **49 PASS, 0 FAIL, 0 WARN**, per corner
(all four): plate **solid `0 … 2.599`** at the corner axes and bezel face **120/120**
(5 radii x 12 angles x `Z 0.05 / 1.3`), hex pocket **open at the cavity floor**, ceiling
**`5.100 … 6.799`** over the pocket (8/8) *and* over the rotated channel (16/16 inside the
pillar, `Z 6.0`), ceiling hole **Ø3.398** on the axis only, boss OD **9.0**, channel
**6.90 x 2.50** (`Z 2.600 … 5.100`), hex **AF 5.716 / AC 6.600** with the 60 deg lattice
verified on the outboard half (`3.30 / 2.858 / 3.30 / 2.858 / 3.30` => flat-first), mouth
**`(±46.312, ±23.572)`**, outboard rays solid at `Z 3.0 / 4.0`, **screw stack unchanged**
(seat `23.000`, depth `7.100`, Ø7.00 / Ø3.40 / ring 1.80 / wall 1.00, head top `26.00` =
`4.10` below the back face, M3x20 tip `3.00` -> **2.0 mm** engagement, M3x25 banned, path
open `30.1 -> 8.4 -> Ø4 -> Ø3.4 -> nut`, boss top `6.8` vs PCB front `7.1` = `0.3`).
Regressions unchanged: window `-43.260 / +40.961`, USB seat `1.200`, glow membrane
`28.700 … 29.300`, LED tube `9.899`, pocket rim `15.700`, lip band `15.700 … 19.700`,
counterbore Ø7.00, grille `20/20`, vents `6 + 2`, back outer face `30.100`.

## nut-v7 changes (previous iteration — superseded by nut-v8 where they disagree)

| # | Change | Where |
|---|--------|-------|
| 1 | **Head seat 1.1 mm deeper**: `CBORE_DP` 6.0 -> **7.1** (`= BOZ - 23.0`), so the Ø7.0 counterbore runs `Z 23.0 … 30.1` and the head seats at `Z 23.0` | parameter block (`CBORE_DP`) |
| 2 | **Inverted nut trap**: the hex pocket is now **under a ceiling** — `Z 2.6 … 5.1`, **open at the cavity floor**, capped by a **1.7 mm ceiling** `Z 5.1 … 6.8` whose only opening is the Ø3.4 screw hole (`Z 5.1 … 7.3`) | `module nut_boss()` |
| 3 | **Slide-in channel 6.9 x 2.5** (`Z 2.6 … 5.1`) from the hex pocket out through the boss wall toward the **cavity centre**, so the inverted trap can actually be filled | `module nut_boss(d)`, called `for(x=[HX,-HX])for(y=[HY,-HY])translate([x,y,0]) nut_boss(x>0?-1:1);` |
| 4 | **Bezel face now fully solid**: the Ø3.4 plate punch `corners() cz(SCREW, PART_Z-1.4+1, 0,0, 1.4)` is **deleted**, so the 2.6 mm plate is solid `Z 0 … 2.6` at all 4 corner axes (no hole in the front face) | `front()` inner difference |

**Why the old open-top trap could not clamp.** In fit-v4 … glow-v6 the hex pocket was
`Z 4.3 … 6.9`, **open at the top** (the boss top `6.8`). Driving the screw from the back
pulls the nut **upward** (+Z) — an open-topped pocket gives it nothing to react against, so
the nut climbs out and lands on the **PCB back face** (`Z 8.7`, 0.3 mm above the boss top).
The clamp then runs nut -> PCB instead of nut -> front shell: the shell halves never close on
the seam, the preload is lost and the board takes the load.

**The new load path** (nut trapped, so the clamp closes on the shell itself):

`head` -> `counterbore shoulder (Z 23.0)` -> `back tub` -> `seam (PART_Z 13)` ->
`front half` -> **`boss ceiling (Z 5.1 … 6.8, 1.7 mm)`** -> **`nut (Z 2.6 … 5.0)`**

The nut rests on the plate inner face (`Z 2.6`) and can lift only **0.1 mm** before it bears
on the ceiling; the ceiling is part of the front print, and the plate behind the nut is
**solid** (no bezel-face hole any more — an M3x25 now bottoms on that plate at `Z 2.6`).

**Assembly order (nut-v7 wording — superseded: nut-v8 slides the nut in along the diagonal, and the PCB does NOT cap the nut; see the nut-v8 section above):**

1. with the module out, the cavity is open: slide each nut into its **6.9 x 2.5 channel**
   (`Z 2.6 … 5.1`) from the **inboard** side — mouth at `(±47.605, ±26.520, 3.85)` — with the
   hex flats parallel to the channel, until it drops into the hex pocket;
2. **then** seat the ES3C40P: the module PCB (`112.21 x 61.04`, `Z 7.1 … 8.7`) covers the
   whole channel footprint (`|X| 46.6 … 52.1`, `|Y| 23.1 … 30.0`), so a nut that has not yet
   been picked up by its screw still cannot leave the case;
3. drive the 4x **M3x20 DIN 912** into **M3 DIN 934 full nuts** — **full nuts only**: the
   pocket is 2.5 mm tall for a 2.4 mm nut, so a nyloc (~4 mm) will not fit and a thin/jam nut
   gives too little thread.

**Print the front bezel FACE DOWN** (bezel face on the bed): the pocket floor is the 2.6 mm
plate, the channel walls rise from it, and the boss ceiling at `Z 5.1` **bridges 7.36 mm**
over the channel + pocket (measured) — **no supports** anywhere.

Re-rendered: `stl/front_bezel.stl` (**15.6390 cm3**, 3908 triangles) and
`stl/back_tub.stl` (**36.7289 cm3**, 12104 triangles) only — `desk_stand`,
`fit_test_coupon` and `hole_pattern_gauge` are **byte-identical** to glow-v6. Front = glow-v6
`15.7303` **+ 0.0436** (the four Ø3.4 plate punches, `Z 1.4 … 2.6`, restored) **- 0.1351**
(the four slide-in channels, `13.51 mm2 x 2.5 mm`) = **15.6386 predicted vs 15.6390 measured**.
Back = glow-v6 `36.8581` **- 0.1294** (four counterbores 1.1 mm deeper, `π(3.5² - 1.7²) x 1.1`)
= **36.7287 predicted vs 36.7289 measured** — the `4 x π/4 x 3.5² x 1.1 = -0.1693` form
double-counts the Ø3.4 clearance that was **already** open in that slab.

Probed on the rendered STLs (**all four corners**): hex pocket **open at the cavity floor**,
`Z 2.600 … 5.100` (AF **5.716** / **6.600** across corners), **ceiling `5.100 … 6.800` =
1.699 mm** solid off-axis with only the **Ø3.4** hole on the axis, **plate solid `0 … 2.6`**
(bezel face solid at 5 radii x 12 angles x `Z 0.05 / 1.3` = 120/120), channel **6.90 x 2.50**
with the mouth **open inboard** and the outboard side **solid continuously to the outer
surface** (outer skin **2.20 mm**, no breach, both outboard rays every 0.1 mm at `Z 3.0 / 4.0`),
boss OD `9.0`; **screw stack**: seat **23.000** (depth 7.100), head top `26.00` = **4.10 mm
below the back face**, M3x20 tip **3.00** inside the nut band `2.6 … 5.0` => **2.0 mm
engagement**, M3x25 banned; **screw path** open `30.1 -> 8.4` -> PCB Ø4 (`7.1 … 8.7`) ->
ceiling Ø3.4 -> nut; boss top `6.8` vs PCB front `7.1` (**0.3** clear); **bridge 7.36 mm**.
Regression: window `-43.260 / +40.961`, USB seat `1.2` deep, glow membrane `0.600`
(`28.700 … 29.300`), LED tube `9.899`, pocket rim `15.70`, lip band `15.699 … 19.700`,
counterbore Ø7.00 / Ø3.40 / ring 1.80 / wall 1.00, grille `20/20`, vents `6 + 2`.

## glow-v6 changes (previous iteration — superseded by nut-v7 where they disagree)

| # | Change | Where |
|---|--------|-------|
| 1 | **LED glow membrane 0.8 -> 0.6 mm**: new parameter `GLOW_T = 0.6`, and only the **inner bore cut height** changed — `bz(10,10,1.6,0,0,BIZ-0.8)` -> `bz(10,10,BACK_T-GLOW_T,0,0,BIZ-0.8)` (= 1.8). The 10 x 10 inner bore now reaches `Z 26.9 … 28.7`, so the solid membrane is `Z 28.7 … 29.3` = **0.600 mm** | `GLOW_T` + the inner cut in `back()` |

**The outer recess is untouched**: `translate(LED_POS)bz(10,10,1.6,0,0,BOZ-0.8)` still cuts
`Z 29.3 … 30.1` = **0.8 mm deep** from the outer face, same 10 x 10 footprint, solid rim
around it. The membrane therefore sits at `BOZ-0.8-GLOW_T … BOZ-0.8` — thinning it only
raises the **inner** face of the window (`28.5 -> 28.7`), and the tube (`9.9 … 27.8`), the
10 x 10 bore, the pocket, the nut traps, the front window, the USB seat, the vents and the
grille are all unchanged.

* **`GLOW_T = 0.6` = 3 printed layers at 0.2 mm** (the layer height in
  [Print settings](#print-settings) — slice the back tub at 0.2 mm, not coarser, or the
  membrane comes out 2 or 1 layer). The **bridge starts 0.8 mm into the wall**: that is the
  fixed depth of the outer recess, and the membrane is the `GLOW_T` of solid material
  printed on top of it. **`0.4` (2 layers) is the thinnest safe value** — any thinner and
  the 10 x 10 bridge stops being dependable, pinholes leak light, and the window punches
  through. The membrane equals `GLOW_T` exactly, and the outer recess stays 0.8 deep
  whatever `GLOW_T` you choose.
* **Brightness note:** the membrane is plain gray PLA, and a lot of the LED's light also
  escapes *down* the open bottom of the tube. **Lining the inside of the 14 x 14 / 10 x 10
  tube with white tape / white paint (or a wrap of white paper) bounces that light back up
  to the window and visibly boosts the glow** without changing any geometry.
* Re-rendered: `stl/back_tub.stl` (**36.8581 cm3**, 12104 triangles) only — exactly
  `-0.0200 cm3` = the 10 x 10 mm bore plane x 0.2 mm (`100 mm2 x 0.2`, all faces flat so
  there is **no** tessellation residual). `stl/front_bezel.stl` (15.7303 cm3) and the three
  other STLs are **unchanged**.

## fit-v5 changes (previous iteration — superseded by glow-v6 where they disagree)

| # | Change | Where |
|---|--------|-------|
| 1 | **Speaker pocket walls 2 mm shorter**: `SPK_ZH` 14.0 -> **12.0**, so the walls span `Z 15.7 … 27.7` (`BIZ-SPK_ZH … BIZ`) = **2.7 mm above** the seam (`PART_Z = 13`), and the wall rim now ends **flush with the lip band bottom** (`BIZ-12 = 15.7`). Only the 4 corner bosses reach below `15.7` | parameter block (`SPK_ZH`) |

**The pocket depth is set by the lip band, not by the wall height.** Clear depth is
`floor 27.7 - lip bottom 15.7 = 12.0 mm`, and the lips are a literal `BIZ-12 … BIZ-8` band
in `spk_pocket()` — so shortening the walls changes **nothing** in the pocket: the 4 mm
retainer lips (`15.7 … 19.7`), the 12.0 mm clear depth, the speaker back plane at `18.7`
(1.0 mm inside the band) and the 12 mm wire slots are all as in fit-v4. What goes away is
**2 mm of dead wall that used to hang 2 mm below the lips**, toward the front half.

Re-rendered: `stl/back_tub.stl` (**36.8781 cm3**, 12104 triangles) only — the removed band
is `364.5 mm3` (`104.45 mm2` bottom wall + `4 x 19.45 mm2` posts, x 2.0 mm).
`stl/front_bezel.stl` (15.7303 cm3) and the other three STLs are **unchanged**. Walls,
lips, floor, grille, bosses, counterbore seat, LED tube and membrane keep their fit-v4
values (`15.7 / 15.7 … 19.7 / 27.7 / 20 holes / 8.9 … 27.7 / 24.1 / 9.9 … 27.8 / 0.8`;
the membrane `0.8` is thinned to **0.6** in glow-v6).

## fit-v4 changes (previous iteration — superseded by fit-v5 where they disagree)

| # | Change | Where |
|---|--------|-------|
| 1 | **Speaker pocket fully inside the back tub**: `GAP` 16.0 -> **19.0** (`BIZ 24.7 -> 27.7`, `BOZ 27.1 -> 30.1`). The pocket walls now start at `BIZ-SPK_ZH = 13.7`, i.e. **0.7 mm above the seam** (`PART_Z = 13`); in fit-v3 they stuck 2.3 mm out into the front bezel | parameter block (`GAP`) |
| 2 | **Deep head seat for M3x20**: `CBORE_DP` 3.2 -> **6.0** (`= BOZ - 24.1`), so the Ø7.0 counterbore runs `Z 24.1 … 30.1` and the head seats **6.0 mm below the back surface** | `back()` counterbore (`BOZ-CBORE_DP`) |
| 3 | **Top-loading nut traps, no side slot**: the hex pocket is `Z 4.3 … 6.9`, **open at the boss top** (`6.8`) — drop the nut in from the cavity, the PCB caps it. `NUT_H` is **unused** since fit-v4 | `module nut_boss()` |
| 4 | **Bezel skin 1.4 mm**: the Ø3.4 clearance now also passes through the 2.6 mm bezel plate down to `Z 1.4` (it was solid to `2.6`), so an M3x25 bottoms out at `Z 1.4` | `front()` inner difference (`corners() cz(SCREW, …)`) |
| 5 | **Window border fix**: `OPEN_X = 83.82 + 0.4 = 84.22` (lens VA + 0.4 clearance) and the aperture is centred at `WIN_OFF = (WIN_L-WIN_R)/2 = -1.15` instead of `+2.875` (`WIN_L = 4.2`, `WIN_R = 6.5` = the measured black borders) | parameter block + `front()` window cut |

Everything parametric simply followed `BIZ`: `SPK_ZH = 14.0` moves the pocket walls to
`13.7 … 27.7` (fit-v5 later shortened them to `15.7 … 27.7`) and the retainer lips to
`15.7 … 19.7` (`BIZ-12 … BIZ-8`), the LED tube to
`9.9 … 27.8` with the 0.8 mm membrane at `28.5 … 29.3`, and the back bosses to
`8.9 … 27.7` (18.8 mm tall). Window and aperture Y, USB port + shoulder seat, vents,
battery bay, grille and tongue/groove are untouched.

Re-rendered: `stl/front_bezel.stl` (**15.7303 cm3**) and `stl/back_tub.stl`
(**37.2309 cm3**) only. `desk_stand`, `fit_test_coupon` and `hole_pattern_gauge` are
byte-identical to `case-final-v2`. Derived values with `GAP = 19.0`: `LFZ 0.7`,
`PBZ 8.7`, `PFZ 7.1`, `B1 6.8`, `B2 8.9`, **`BIZ 27.7`**, **`BOZ 30.1`**.

## fit-v3 changes (previous iteration — superseded by fit-v4 where they disagree)

| # | Change | Where |
|---|--------|-------|
| 1 | **Slide-in M3 hex nut traps** in the front bosses (`Z 3.9 … 6.4`, 6.7 mm channel, open to the cavity); the Ø2.6 self-tapping pilot is gone and **`PILOT` is unused** | `module nut_boss()`, `corners() nut_boss();` |
| 2 | **6 mm-head counterbore**: `CBORE` 6.2 -> 7.0, `CBORE_DP` 3 -> 3.2 (head seat `Z 23.9`) | `back()` |
| 3 | **Flush lens**: `MODULE_T` 7.3 -> 8.0 → lens front sits **0.7 mm** below the bezel face; `PBZ 8.7 / PFZ 7.1 / BIZ 24.7 / BOZ 27.1 / B1 6.8 / B2 8.9` (`GAP = 16.0` unchanged) | parameter block |
| 4 | **USB overmold shoulder seat** 13 (Y) x 6 (Z) x 1.2 deep, concentric with the 12 x 5 port (`Z 6.6 … 12.6`) | `front()` outer difference |
| 5 | **LED tube clearance**: tube now starts at `Z 9.9`, i.e. **1.2 mm** above the PCB back (was 0.2 mm); membrane 0.8 mm unchanged | `back()` LED block |
| 6 | **Deeper speaker pocket + real lip retention**: `SPK_ZH` 12.5 -> 14.0 (clear depth **12.0**), lips now a **4 mm** band `Z 12.7 … 16.7` (`SPK_LIP` unused) | `spk_pocket()` |
| 7 | Bosses **Ø7 -> Ø9** in both shells; front bosses also carry the traps | parameter block |

Re-rendered: `stl/front_bezel.stl` (**15.5125 cm3**) and `stl/back_tub.stl`
(**34.2045 cm3**) only. `desk_stand`, `fit_test_coupon` and `hole_pattern_gauge` are
byte-identical to `case-final-v2`.

## Files

| File | Purpose |
|------|---------|
| `es3c40p_case.scad` | Parametric model. `part` selects the piece: `front`, `back`, `stand`, `coupon`, `gauge` (or anything else = assembly preview with PCB block). |
| `render_stl.ps1` | Batch-exports all 5 STLs into `stl/` with OpenSCAD 2021.01 (binary STL). |
| `stl/front_bezel.stl` | Front shell: **84.22 x 56.6 display window centred at `X = -1.15`** (`WIN_OFF`, X `-43.26 … +40.96`), 1.9 mm lens pocket (lens front recessed **0.7**), 12 x 5 mm rounded USB-C port on the **left short edge** (`Z 7.1 … 12.1`, centred at `USB_ZC = 9.6` = `0.7 + M`, fully in the front half) with a **13 x 6 x 1.2 mm USB overmold shoulder seat**, 4 **Ø9** screw bosses (tops at `Z 6.8`), each with an **inverted M3 hex nut trap** (`Z 2.6 … 5.1` under a **1.7 mm ceiling**, fed by a **6.9 x 2.5 slide-in channel** from the cavity interior) and a **fully solid** bezel face (no hole on the screw axes). |
| `stl/back_tub.stl` | Rear shell: speaker pocket with **12.0 mm clear depth**, entirely inside the back tub (pocket walls `Z 15.7 … 27.7` — the rim is flush with the lip band bottom, **2.7 mm above the seam**, bottom wall + 2 x 2 side walls split by 12 mm wire slots, two **4 mm** retainer lips at `Z 15.7 … 19.7` that catch the speaker's back face), 20-hole cone grille, battery bay (1 mm recess + 2 x Ø3.5 zip-tie holes), cooling vents (**6 top long wall, 2 right short wall — the bottom long wall is solid**), integrated **10 x 10 mm LED glow window with a 0.6 mm membrane** (`GLOW_T = 0.6`, `Z 28.7 … 29.3`, 0.8 mm outer recess `Z 29.3 … 30.1`) fed by an internal **14 x 14 / 10 x 10 light-shield tube** (`Z 9.9 … 27.8`, **1.2 mm** above the PCB back), 4 **Ø9** screw bosses (`Z 8.9 … 27.7`) with **Ø7.0 x 7.1 mm counterbores for 6 mm heads** (head seat `Z 23.0`). |
| `stl/desk_stand.stl` | Wedge stand, 15 deg viewing angle. |
| `stl/fit_test_coupon.stl` | Small coupon that reproduces the lens pocket depth, screw clearance and counterbore (`Ø7`). **Not regenerated in fit-v3 or fit-v4** — it still models the old **Ø2.6 self-tapping pilot** with a 3.2 mm deep counterbore and does **not** cover the nut trap, the USB shoulder seat or the 6.0 mm head seat; verify those on the printed bezel. |
| `stl/hole_pattern_gauge.stl` | 4-pin hole-pattern gauge: PCB outline plate with Ø3.1 x 4 pins at the mounting-hole centres (`HOLE_DX` x `HOLE_DY`). |

## Hardware

* **4x M3x20 DIN 912 screws — M3x20 ONLY, nothing longer** — inserted from the back: they pass
  through the **back bosses** (Ø3.4 mm clearance, **Ø7.0 x 7.1 mm counterbore** for the
  head), through the **PCB mounting holes**, and thread into **4x M3 DIN 934 hex nuts**
  trapped under the **ceiling of the front bosses**. The front bosses no longer self-tap —
  **`PILOT` is unused** (see
  [Screw engagement](#screw-engagement-m3-x-20-only-nut-v8)).
  **Do not substitute M3x25**: with the seat at `Z 23.0` its tip would reach `Z -2.0` and it
  bottoms out on the **solid bezel plate** at `Z 2.6`, leaving the head **4.6 mm above the
  counterbore floor** (0.5 mm proud of the back face).
* **4x M3 hex nuts — DIN 934 full nuts only** (5.5 mm across flats, 2.4 mm thick; the pocket
  is 2.5 mm tall, so **no nyloc** and no thin/jam nut). They are **slid into the front bosses
  along the diagonal, from the cavity centre toward the corner**, **flat-first**, through the
  **6.9 x 2.5 slide-in channel** (0.70 mm/side), and stop **under the 1.7 mm ceiling** — that
  ceiling is what the screw clamps against. Retention is the **plate below + ceiling above +
  screw laterally**; the module PCB does **not** cap the nut, so seat the nuts **before** the
  module goes in (or drive each screw straight after its nut). Hold them with tweezers while
  driving the screw.
* **Screw heads: max 6 mm dia** (Ø7.0 counterbore). Head seat is at `Z 23.0`, so a 3.0 mm
  socket head finishes **4.1 mm below the back surface** — a normal pan/button/socket head
  sits flush inside the counterbore; a countersunk head would not seat on the flat floor.
* Boss pattern: `HOLE_DX = 104.21`, `HOLE_DY = 53.04` (i.e. 4 mm in from each PCB edge).
* Nothing else is needed: the PCB is clamped between the two shells, the status LED
  glows through the integrated window in the back tub, and the stand is a friction fit.

## Print settings

* **0.2 mm layers, 3 perimeters, 15% grid infill, no supports** (all parts are
  designed to print without them).
* **Keep 0.2 mm layers for the back tub**: the LED glow membrane is `GLOW_T = 0.6`
  = **3 layers** printed on top of the 0.8 mm deep outer recess (the bridge starts 0.8 mm
  into the wall). At 0.3 mm it would come out 2 layers; `GLOW_T = 0.4` (2 layers) is the
  thinnest safe value.
* **Print the front bezel FACE DOWN** (bezel face on the bed, cavity up): the nut-trap
  pocket floor is the 2.6 mm plate, the channel walls print upward from it and the boss
  **ceiling at `Z 5.1` bridges 7.36 mm** over the channel + hex pocket — **no supports**.
  Print the nuts' channels clean through (the 6.9 x 2.5 mouth must be free of stringing).
* **Front: white PLA** (the bezel is the only white part left — the LED window is
  printed as part of the back tub).
* **Back + stand: gray PLA.**
* **Print `fit_test_coupon` AND `hole_pattern_gauge` first.** The PCB must drop
  onto all 4 gauge pins and its outline must match the gauge plate. If a pin
  misses, do not guess — measure the actual hole centre-to-centre spans and
  report. Test-fit the coupon against the real display module and an M3 screw
  before committing to the ~4 h full print.
* The skeleton fit gauges that pinned down the stack-up (lens-pocket floor 0.7,
  84.4 x 56.6 view area at +2.875 — **superseded in fit-v4** by the black-border
  aperture `84.22 x 56.6 @ -1.15` — and the speaker pocket depth) have been **consumed into the
  production model** — the gauge plate itself was removed from the model (see
  "Measured stack-up" below). fit-v3 re-cut the speaker pocket to **12.0 mm clear
  depth** and moved the boss top to `8.7` (`MODULE_T = 8.0`).

## VERIFY before the full print

Measure against the real parts and update these parameters in `es3c40p_case.scad`:

| Parameter | Current value | Check |
|-----------|---------------|-------|
| `MODULE_T` | `8.0` | Lens front to PCB back face. Lens-pocket floor `0.7` → PCB back `PBZ = 8.7` / PCB front `PFZ = 7.1`; front boss tops `B1 = PFZ - 0.3 = 6.8`; back cavity floor `BIZ = 27.7`, rim `BOZ = 30.1` (with **`GAP = 19.0`**). |
| `GAP` | `19.0` | Back cavity depth. `GAP` must keep `BIZ - SPK_ZH` **above** the seam `PART_Z = 13` (`27.7 - 12.0 = 15.7`, i.e. **2.7 mm** of clearance, exactly the lip band bottom): that is what keeps the whole speaker pocket inside the back tub. The pocket **depth** is not affected — it is set by the lip band (`BIZ-12 … BIZ-8`), not by the wall height. |
| `WIN_L` / `WIN_R` | `4.2` / `6.5` | **Measured black borders** left / right of the lit area on the real lens. The aperture is centred at `WIN_OFF = (WIN_L-WIN_R)/2 = -1.15` and is `OPEN_X = 83.82 + 0.4 = 84.22` wide (lens view area + 0.4 clearance). Re-measure these two numbers if the bezel still shows a border or clips pixels. |
| `LED_POS` | `[15.9, 1.5]` (measured) | Status-LED centre on the PCB; it is also the centre of the integrated 10 x 10 mm glow window **and** of the 14 x 14 / 10 x 10 light-shield tube in the back tub. |
| `GLOW_T` | `0.6` | LED glow membrane thickness = **3 layers at 0.2 mm**. `0.4` (2 layers) is the **thinnest safe value**; the outer recess stays 0.8 mm deep whatever you pick, so the membrane is `GLOW_T` thick from `Z 29.3` down. Slicing the back tub coarser than 0.2 mm changes the real thickness. |
| `CBORE_DP` | `7.1` | Head seat `= BOZ - CBORE_DP = 23.0`. Check the **real screw length** you buy: with a 3.0 mm head the top sits `4.1 mm` below the back face and an **M3x20** ends at `Z 3.0`, i.e. **2.0 mm** of thread in the nut (`Z 2.6 … 5.0`). A longer screw is banned — an **M3x25** bottoms on the solid bezel plate at `Z 2.6` and will not seat. |
| USB-C port position | left short edge, centred on `Y = 0`, `Z 7.1 … 12.1` → `USB_ZC = 9.6` | `usb()` sits on the **left short wall** (`x = -OW/2`), `12 mm` along `Y` x `5 mm` along `Z`, `r 2.0` corners, centred at `USB_ZC`. `USB_ZC = 0.7 + M`, where **`M` = lens front → USB-C centre** — `9.6` is a placeholder; **measure `M` and update `USB_ZC`**. The port lies fully in the front half (top edge `0.9 mm` below the seam at `Z 13`), so the **left tongue is continuous** and the back wall is uncut there. |
| `BTN_Y` | `[-10, 10]` (`BTN_X = 52`, `BTN_D = 2.5`) | Tactile-button Y offsets and Ø (front bezel holes). |
| Mounting-hole pattern | `HOLE_DX = 104.21`, `HOLE_DY = 53.04` | Measure the 4 PCB hole centres; they must be 4 mm from each edge. |

`SPK_POS` / `SPK` (speaker pocket) and `SPK_ZH` (pocket wall height, `12.0` — it only sets
how far the walls reach toward the front; the **depth** comes from the lip band) are worth
a quick caliper check too, as are `PCB_W` / `PCB_H`. **`SPK_LIP` is unused since
fit-v3** — the retainer lips are a literal `Z = BIZ-12 … BIZ-8` band in `spk_pocket()`.

`BTN_EN=false`: the front button pinholes are disabled, because the BOOT/RESET buttons
face the rear — service the board via USB auto-reset or by opening the case. The
`BTN_*` parameters stay in the model, so setting the flag to `true` brings the
pinholes back. `BATT_EN=true` enables the battery bay (see below).

## Measured stack-up (skeleton gauges, now baked into the model)

The three printed skeleton gauges (**A** speaker depth box, **B** lens-pocket / boss
stack, **C** window ring) were measured against the real speaker and ES3C40P module.
Their numbers are now the production parameters, so the gauge module
(`module skeleton()`, `part="skeleton"`) and the separate LED window part
(`module led()`, `part="led"`) have been **deleted from the model** and their STLs
removed from `stl/`. Both are still in git history if they are ever needed again
(`git show 40c7cf4:mechanical/es3c40p-case/stl/skeleton_fit_gauges.stl`,
`git show e2ef0ed:mechanical/es3c40p-case/stl/led_window_module.stl`).

| Measurement | Value | Where it now lives |
|-------------|-------|--------------------|
| Speaker depth | **12.0** clear (lip band `Z 15.7 … 19.7`, pocket floor `27.7`) | `spk_pocket()` lips: `rrect(42,4.5,1.5, BIZ-12, BIZ-8)` (literal, `SPK_LIP` unused) |
| Lens-pocket floor | **0.7** (1.9 deep) | `FRONT_T = 2.6` - `POCKET_D = 1.9` |
| PCB back / front face | **8.7** (`PBZ`) / **7.1** (`PFZ`) | `LFZ + MODULE_T` = `0.7 + 8.0` |
| Front boss top | **6.8** (`B1`) | `PFZ - 0.3` |
| View area (gauge C) | **84.4 x 56.6**, offset **+2.875** in X | superseded by the measured black borders — see next row |
| Bezel aperture (fit-v4) | **84.22 x 56.6** at **`X = -1.15`** (X `-43.26 … +40.96`) | `OPEN_X = 83.82+0.4`, `WIN_OFF = (WIN_L-WIN_R)/2`, `translate([WIN_OFF,0,0])` in `front()` |
| Black borders on the lens | **4.2** (left) / **6.5** (right) of the `94.57` module outline | `WIN_L`, `WIN_R` |
| Status-LED centre | **15.9, 1.5** | `LED_POS` |

### Screw engagement: M3 x 20 ONLY (nut-v8)

The front bosses no longer self-tap: the pilot difference line is **gone** and `PILOT`
is **unused** (the parameter is kept only so the old names stay documented).
`module nut_boss(cx, cy)` is instanced once per corner with the corner coordinates
(`for(cy=[HY,-HY])for(cx=[HX,-HX])translate([cx,cy,0]) nut_boss(cx,cy);` in the front union)
and is
an **inverted trap**: the nut pocket sits **under** a 1.7 mm ceiling and is filled by a
slide-in channel that runs along the **inward diagonal** (corner -> cavity centre), with the
hex rotated so the nut enters **flat-first**:

```openscad
module nut_boss(cx, cy){
 a = atan2(-cy, -cx);                 // inward diagonal toward case centre (cx,cy from corners())
 difference(){
  cz(BOSS_D, B1-FRONT_T, 0,0, FRONT_T);
  translate([0,0,FRONT_T]) rotate([0,0,a+60]) cylinder(d=6.6, h=2.5, $fn=6); // flat faces channel
  translate([0,0,FRONT_T]) rotate([0,0,a]) translate([0,-3.45,0]) cube([6.5,6.9,2.5]);   // x' 0..6.5 = INWARD
  cz(SCREW, B1+0.5-5.1, 0,0, 5.1);
 }
}
```

* **Ø9 boss**, `Z 2.6 … 6.8` (`FRONT_T` → `B1`), fused to the bezel face,
* **hex pocket** `Z 2.6 … 5.1` (height `2.5`), **5.716 mm across flats / 6.6 across corners**,
  rotated so the **flats are parallel to the insertion diagonal** (flat-first): a **standard
  M3 hex nut (5.5 mm AF, 6.35 across corners, 2.4 mm thick, DIN 934)** sits on the plate
  inner face (`Z 2.6`) with **0.108 / 0.125 mm** per side and can lift only **0.1 mm** before
  it bears on the ceiling. **`NUT_H` is unused** (it only documents the 2.4 mm nut + 0.1 mm
  play).
* **ceiling `Z 5.1 … 6.8` = 1.7 mm**, solid over the pocket **and** over the rotated channel;
  its only opening is the **Ø3.4** screw hole (`Z 5.1 … 7.3`). The ceiling is part of the
  front print, so the screw's clamp closes on the **shell**, not on the PCB — that was the
  whole point of inverting the trap.
* **slide-in channel 6.9 x 2.5** (`Z 2.6 … 5.1`), cut **inboard along the diagonal**
  (`a = atan2(-cy,-cx)`): the mouth faces the **cavity centre** at
  `(±46.312, ±23.572, 3.85)`, 6.5 mm from the boss axis, and the **outboard** side stays
  solid (no breach: outer skin **2.43 mm** from the boss OD to the outer surface, solid
  every 0.1 mm along both outboard rays at `Z 3.0` and `4.0`). The nut enters **flat-first**
  — **0.70 mm per side on the flats**, 0.275 mm per side across corners.
* **bezel face solid**: the fit-v4 Ø3.4 plate punch is **deleted**, so the 2.6 mm plate is
  solid `Z 0 … 2.6` at all 4 corner axes — nothing to see or feel on the front face, and
  nothing the screw can poke through.
* **Nothing reaches the outside:** every cut stays inside the Ø9 boss / the cavity, so the
  outer wall keeps the full 2.4 mm (`WALL`) thickness everywhere.
* **Retention is plate + ceiling + screw — NOT the PCB.** The nut sits on the plate
  (`Z 2.6`), is capped by the ceiling (`Z 5.1`), and is pinned laterally by the screw; the
  module PCB (`Z 7.1 … 8.7`) never touches it. The channel mouth stays open, so the nuts
  must go in **before** the module is seated (or each screw driven right after its nut).

Probed on the rendered `front_bezel.stl` (**all four corners**): plate **solid `0 … 2.600`**
on the screw axis (bezel face solid at 5 radii x 12 angles x `Z 0.05 / 1.3` = 120/120), hex
pocket **open at the cavity floor** `2.600 … 5.100`, **AF 5.716** / **AC 6.600** across the
channel axis (flat-first), **ceiling `5.100 … 6.800` = 1.699 mm** solid off-axis (`Z 6.0` at
`r = 2.5`, 8/8; channel roof 16/16 inside the pillar), ceiling hole **Ø3.398** (the nut's
6.6 cannot pass it), boss OD `9.0`, channel **6.90 x 2.50** along the inward diagonal, mouth
**81/81 void** per corner at `(±46.312, ±23.572)`, outboard rays **solid** at
`Z 3.0 / 4.0`, front boss top `6.800`.

**Screw engagement — M3x20 ONLY:**

| Z (model) | Feature | Note |
|-----------|---------|------|
| `30.1` | back tub outer face (`BOZ`) | screw entry |
| `23.0 … 30.1` | Ø7.0 counterbore, **`CBORE_DP = 7.1`** (`= BOZ - 23.0`) | **head seat at `Z 23.0`** — 7.1 mm below the outer face; shoulder ring 1.8 mm, boss wall 1.0 mm |
| `26.0` | head top (3.0 mm socket head) | **4.1 mm below the back surface** — head fully recessed |
| `8.90 … 27.7` | back boss (Ø9), Ø3.4 clearance | 18.8 mm long (`B2 = PBZ+0.2` … `BIZ`) |
| `8.70` / `7.10` | PCB back / front face | PCB `1.6` thick, Ø4 screw clearance |
| `5.10 … 7.30` | **ceiling Ø3.4 hole** | the screw passes the 1.7 mm ceiling and enters the nut |
| `2.60 … 5.10` | **hex nut pocket (2.5 mm tall)** | nut at rest `2.6 … 5.0`, lifts `0.1` to the ceiling |
| `2.60` | plate inner face = pocket floor | **solid plate `0 … 2.6`** behind the nut |
| **`3.00`** | **M3x20 screw tip** (`23.0 - 20.0`) | **`2.0 mm` of steel thread in the nut** — the nut's whole 2.4 mm is engaged |
| `2.60` | **plate top (solid)** | **an M3x25 wants `Z -2.0`, stops here**: head `4.6` above the seat, `0.5` proud of the back face — **M3x20 only** |

Assembly: **slide the nut in along the DIAGONAL, from the cavity centre toward the corner,
BEFORE seating the LCD module** — flat-first, so the nut's two parallel faces run on the
6.9 mm channel walls (0.70 mm/side) and its outboard half seats in the hex pocket under the
ceiling. Hold it with tweezers (or drive the screw immediately) — nothing caps the mouth: the
**plate below + ceiling above + screw laterally** are what retain the nut, the module PCB
does **not**. Tighten by hand: the engagement is on the nut's own thread, so there is no
self-tapping torque to fight. Do not overtighten: stop when the head seats on the
counterbore floor at `Z 23.0`.

## Case features (final production model)

* **USB-C port centred at `USB_ZC` (= `0.7 + M` from the lens front), fully in the
  front half; the left tongue is continuous.** The port is a 12 x 5 mm rounded
  opening (`r 2.0`) on the **LEFT short wall** (`x = -OW/2`), centred on `Y = 0`
  (symmetric: `33.22 mm` = `OH/2` from each outer end) and at `Z = USB_ZC = 9.6`,
  i.e. `Z 7.1 … 12.1`. `usb()` is
  `translate([-OW/2,0,USB_ZC]) rotate([0,90,0]) rrect(5, 12, 2.0, -4, 4)`.
  `USB_ZC = 0.7 + M` with **`M` = lens front → USB-C centre**; update `USB_ZC` when
  `M` is measured. Because the opening's top edge (`12.1`) is `0.9 mm` below the seam
  (`PART_Z = 13`), the cut stays **entirely inside the front bezel**: the front left
  **tongue** (`Z 13 … 14.5`) is **unbroken** — a full, continuous sealing tongue on
  all four walls — and `usb()` in `back()` is now a **no-op** (it removes nothing;
  the call is kept so the port position has a single definition). Probed: port
  `Z 7.100 … 12.100`, `Y ±6.000`, rounded end `8.234 … 10.966` at `y = 5.8`; tongue
  solid at `Z 13.2 / 13.7 / 14.4` for `y = 0, ±6`; back left wall uncut (solid above
  the tongue groove, `Z 14.7 … 30.1`); plug envelope `x -56 … -49`,
  `y ±6`, `Z 6 … 12` empty in both
  halves. There is **no 22 mm rectangle** anywhere — the old 22 x 8 mm notch and its
  `USB_W` / `USB_Z` / `USB_X` parameters are gone.
* **USB overmold shoulder seat (fit-v3).** A cable's overmold shoulder now has a
  **13 (Y) x 6 (Z) x 1.2 mm deep** seat around the port on the outside of the left
  wall, concentric with it:
  `translate([-OW/2,0,USB_ZC]) rotate([0,90,0]) rrect(USB_SEAT_H,USB_SEAT_W,2.5,-1,USB_SEAT_D)`
  → `Z 6.6 … 12.6`, `Y ±6.5`, floor at `x = -57.605`. The port itself
  (`12 x 5`, `Z 7.1 … 12.1`, `Y ±6.0`) opens in the middle of that seat, so the
  overmold bottoms on the seat's flat floor instead of on the thin bezel wall.
  The seat is a **pocket, not a cut through the wall**: below it (`Z < 6.6`) the wall
  is still the full `2.4 mm` (`WALL`) thick and solid (probed: solid at `Z 6.5`, empty
  at `Z 6.9`; seat depth `1.2` — empty at `x -57.7`, solid at `x -57.5`), and it stays
  **0.5 mm below the seam** (`12.6` vs `PART_Z = 13`), so the left tongue stays
  continuous and the back left wall is untouched.
* **Cooling vents — the bottom long wall is now solid.** The **bottom long wall** has
  **no openings at all**: the 5 old vent slots (`vx = -45, -33, -21, 5, 15`,
  `Z 15 … 17.2`) were deleted in the production model, together with the old LED
  cutout (there was never a USB opening there). The **top long wall** carries 6 slots
  (`8 x 8`, `vx = -40, -25, -10, 5, 20, 35`, `Z 19 … 21.2`) and the **right short
  wall** 2 (`8 x 6` at `vy = -18, -10`, `Z 17 … 19.2`). The left short wall carries
  no vents at all: on the back tub it is a plain wall (the USB-C port is cut into the
  **front bezel's** left wall only, `Z 7.1 … 12.1`).
* **No microSD cutout.** The microSD slot is unused on this build, so it is gone from
  the model entirely — the `sd()` module, its calls (`front()` and `back()`) and the
  `SD_Y` / `SD_W` / `SD_Z` / `SD_EN` parameters were deleted. Both shells are solid
  on the short (`±x`) walls and the rim there is uninterrupted.
* **Speaker pocket (rear shell, rel `SPK_POS`), cone-down — 12.0 mm clear depth, now
  entirely inside the back tub (fit-v4).** The speaker sits on the floor with its **cone
  facing the floor**; the pocket walls span `Z 15.7 … 27.7` (`BIZ-SPK_ZH … BIZ`,
  `SPK_ZH = 12.0`) and in fit-v5 end **flush with the lip band bottom** (`BIZ-12 = 15.7`).
  Walls are 2.5 mm thick: a bottom wall plus two side walls per side,
  each side wall split by a **12 mm wire slot centred on the speaker**. The **two
  retainer lips sit at the open (front) end** of the pocket — `42 x 4.5`,
  `Z 15.7 … 19.7`, a **literal 4 mm band** `rrect(42,4.5,1.5, BIZ-12, BIZ-8)` (`SPK_LIP`
  is unused since fit-v3) — one on each long side (`y = ±9.75` rel, both overhanging
  **inward**), and **catch the speaker's back face**. They are part of the pocket walls,
  **not fused to the floor**: the band between the lips and the floor (`Z 19.7 … 27.7`)
  is completely clear — that is the **12.0 mm clear depth**, which is set by the **lip
  band** and **not** by the wall height (`floor 27.7 - lip bottom 15.7 = 12.0`, probed:
  pocket walls `15.70`, lip band `15.70 … 19.70`, clear depth `12.0`, floor `27.7`; the
  wall bottom and the lip bottom are the same `15.70` — no unsupported ledge). Their inner edges
  are 15.0 mm apart against the 28.1 mm speaker, so each lip overhangs the speaker rim by
  ~6.5 mm per side; the 12 mm wire slots (rel `y = ±6`) stay uncovered and were probed
  **0/0 solid** (open `y -6 … +6`).
  **fit-v4 lifted the whole pocket clear of the seam, fit-v5 doubled the margin:** with
  `GAP = 19.0` and `SPK_ZH = 12.0` the walls start at `Z 15.7`, i.e. **2.7 mm above** the
  seam plane `PART_Z = 13` — exactly the lip band bottom, so no wall hangs below the lips
  (fit-v4 was `13.7`, 0.7 mm clear; fit-v3 had them protruding 2.3 mm into the front
  bezel). The back tub can therefore be printed, test-fitted and measured without any part
  of the pocket reaching into the front half. Probed: **no pocket material below `15.7`**
  (35 XY samples x `Z 13.05 / 13.3 / 14.0 / 15.0 / 15.6`, all empty); the only things
  below the seam are the 4 corner bosses (`8.9`).
  Retention: a speaker whose back face lands inside the 4 mm lip band is positively held,
  i.e. a **speaker height of 8.0 … 12.0 mm** (measured from the floor up) — a 9.0 mm
  speaker has its back plane at `Z 18.7`, which lies **1.0 mm inside** the band
  (probed solid at `18.7`). Anything taller does not fit the pocket, anything shorter
  needs a shim between speaker and floor. Fit it by **tilting and snapping** it under the
  lips: drop the speaker in cone-down, then press it in so the lips snap over its back
  face. Tape the rim to the floor as well. The speaker lead exits through **either 12 mm
  wire slot**.
* **Grille in front of the cone.** 20 x Ø3 mm holes (`gx = -16…16` step 8,
  `gy = -10, -3, 3, 10`) through the 2.4 mm floor, directly in front of the cone —
  not over the tape-sealed rim.
* **Battery bay — enabled (`BATT_EN=true`).** A `30 x 20 x 1 mm` recess in the floor
  at `+38, -14` (cut 1 mm into the floor from the inner face at `BIZ`) plus **two
  Ø3.5 mm round zip-tie holes** through the floor at `x = +30` and `x = +46`
  (`y = -14`). There are **no vertical strap slots**: the cell is held by its own
  tape plus a zip tie threaded through the two round holes.
* **Integrated status-LED glow window (no separate part).** The old `led()` window
  module, its 12.2 mm cutout and its `part="led"` STL are gone. The back tub now has a
  **10 x 10 mm window centred on `LED_POS = [15.9, 1.5]`** with a **0.6 mm membrane**
  (`GLOW_T = 0.6`, glow-v6): an outer recess (`Z 29.3 … 30.1` = `BOZ-0.8 … BOZ`,
  **unchanged**, still 0.8 mm deep) and an inner bore
  (`Z 26.9 … 28.7` = `BIZ-0.8 … BOZ-0.8-GLOW_T`, cut height `BACK_T-GLOW_T` = 1.8) leave
  solid material only at `Z 28.7 … 29.3` = **0.600 mm**. `GLOW_T` = 3 layers at 0.2 mm;
  **0.4 (2 layers) is the thinnest safe value** — thinner bridges are unreliable and
  pinholes leak. Lining the tube with white tape / paint bounces the light that escapes
  down the open tube back up to the window and boosts the glow. **LED light-shield tube
  14x14/10x10, raised in fit-v3 so it starts 1.2 mm above the PCB back; 0.6 mm glow
  membrane.** The tube (`translate(LED_POS)`,
  outer `rrect(14,14,1, PBZ+1.2, BIZ+0.1)`, inner cut `rrect(10,10,1, PBZ+1.1, BIZ+0.2)`)
  runs `Z 9.9 … 27.8`, i.e. it starts **1.2 mm above the PCB back face** (`PBZ = 8.7`;
  it was 0.2 mm above the then-`8.0` face), fuses 0.1 mm into the floor
  (`BIZ = 27.7`) and its 10 x 10 mm bore lines up exactly with the glow-window recesses
  so the light path is continuous. It replaces the old 14 x 14 ring that only ran
  `BIZ … BOZ-0.8`: the LED therefore glows through **0.6 mm** (`GLOW_T`) of gray PLA — no
  lens, no glue — with no light leaking back into the tub. Probed (glow-v6): tube lower
  end `Z 9.90`, membrane `0.600` (`28.70 … 29.30`), inner
  bore clear (10.00 x 10.00) from `Z 9.9` right up to the membrane, tube ring solid
  14 x 14 / 10 x 10 over its full height, tube fused to the floor (one solid from
  `Z 9.9` to the floor top `30.1`) and 0.100 mm clear of the battery recess
  (`X 22.9` vs `23.0`).
* **Front window: aperture centred on the measured black borders (fit-v4).**
  `front()` cuts `OPEN_X x OPEN_Y` = **84.22 x 56.6** with `translate([WIN_OFF, 0, 0])`,
  `WIN_OFF = (WIN_L-WIN_R)/2 = -1.15` — the aperture is **off-centre by 1.15 mm toward
  the USB / left edge** inside the centred 1.9 mm lens pocket (`94.99 x 61.3`), i.e.
  `X -43.26 … +40.96`, `Y -28.3 … +28.3` (probed `-43.260 / +40.961` and
  `-28.300 / +28.300`). `OPEN_X = 83.82 + 0.4` = the **lens view area plus 0.4 mm
  clearance**; `WIN_L = 4.2` / `WIN_R = 6.5` are the **black borders measured on the real
  lens** (left / right of the lit area, relative to the `94.57` module outline).
  Result: the bezel **covers 4.03 (L) and 6.33 (R)** of that outline, leaving only
  **0.175 mm / 0.176 mm of black border visible** per side and **clipping no pixels**
  (cover < border on both sides). Skeleton gauge C measured the *view area* as
  `84.4 x 56.6 @ +2.875` (bezel left wall `8.175`, right `2.425`, top/bottom `2.200`) —
  that offset is what fit-v3 used; fit-v4 replaced it with the border-based formula,
  because the lit area is not concentric with the view area.
* **Inverted front nut traps with a diagonal, flat-first slide-in (nut-v8).** Each front
  boss is a Ø9 pillar whose hex nut pocket (`Z 2.6 … 5.1`) sits **under a 1.7 mm ceiling**
  and is fed by a **6.9 x 2.5 slide-in channel** that runs **along the inward diagonal**
  (corner -> case centre, `a = atan2(-cy,-cx)`), the hex being rotated so the nut enters
  **flat-first** (its flats parallel to the channel, 0.70 mm/side). The screw clamps the
  shell itself instead of the PCB. Retention = **plate below + ceiling above + screw
  laterally** — the module PCB does **not** cap the nut, so the nuts go in along the
  diagonal from the cavity centre **before** the module is seated. The bezel face is
  **fully solid** (no plate punch) and `PILOT` is unused.
  See [Screw engagement: M3 x 20 ONLY](#screw-engagement-m3-x-20-only-nut-v8).

## Rendering the STLs

Run from this folder (Windows PowerShell 5.1):

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\render_stl.ps1
```

The script wipes `stl\*.stl`, renders the 5 parts with `--export-format binstl`
(OpenSCAD 2021.01 defaults to ASCII STL) and aborts if any render fails.
`render_stl.ps1` requires Windows PowerShell 5.1 (the -D quoting workaround is
5.1-specific; PS 7.3+ needs a different passing mode).

Expected mesh volumes (sanity check after rendering, +/-2%):

| Part | Volume (cm3) |
|------|--------------|
| `front_bezel` | 15.64 |
| `back_tub` | 36.73 |
| `desk_stand` | 71.12 |
| `fit_test_coupon` | 1.99 |
| `hole_pattern_gauge` | 3.14 |

nut-v8 measured: **`front_bezel` 15.6390 cm3** (3924 triangles) — the diagonal flat-first
slot is **volume-neutral vs nut-v7** (`15.6390`, 3908 triangles; delta `< 1e-5` cm3, +16
facets); **`back_tub` 36.7289 cm3** (12104 triangles) and `desk_stand`, `fit_test_coupon`,
`hole_pattern_gauge` are **not** re-rendered and are **byte-identical** to nut-v7 (sha256
prefixes `B725119EAF2CBFAE`, `39D74E8DF3E76E39`, `727F8F487591EFB8`, `82942BF97E6A0938`).
Probed: channel `6.90 x 2.50` (`Z 2.600 … 5.100`) along the inward diagonal, mouth
`(±46.312, ±23.572)` (81/81 void per corner, inside the cavity opening), hex `AF 5.716 /
AC 6.600` **flat-first** (60 deg lattice `3.30 / 2.858 / 3.30 / 2.858 / 3.30`), ceiling
`5.100 … 6.800` over pocket **and** rotated channel, plate solid `0 … 2.6`, bezel face
120/120, outboard rays solid with **outer skin 2.43 mm**, ceiling bridge **7.80 mm**;
screw stack and every regression unchanged.

nut-v7 measured: **`front_bezel` 15.6390 cm3** (3908 triangles) and **`back_tub`
36.7289 cm3** (12104 triangles); `desk_stand`, `fit_test_coupon` and `hole_pattern_gauge`
are **not** re-rendered and are **byte-identical** to glow-v6. Front = `15.7303 + 0.0436`
(4 plate punches restored) `- 0.1351` (4 slide-in channels) = **15.6386 predicted**; back =
`36.8581 - 0.1294` (4 counterbores `1.1` deeper, `π(3.5²-1.7²) x 1.1`) = **36.7287
predicted**. Probed: hex pocket `2.600 … 5.100` open at the cavity floor (AF 5.716 / AC
6.600), ceiling `5.100 … 6.800` (1.699) over pocket **and** channel, plate solid `0 … 2.600`
at all 4 axes (face 120/120), channel `6.90 x 2.50` with the mouth inboard and the outboard
skin solid (`2.20 mm`), counterbore seat **`23.000`** (depth `7.100`, Ø7.00 / Ø3.40 / ring
1.80 / wall 1.00), head top `26.00` (**4.10** below the back face), M3x20 tip **`3.00`** ->
**2.0 mm** engagement, ceiling bridge **7.36 mm**; regressions unchanged (window
`-43.260 / +40.961`, USB seat `1.2`, membrane `0.600` at `28.700 … 29.300`, tube `9.899`,
pocket rim `15.70`, lips `15.699 … 19.700`, grille `20/20`, vents `6 + 2`).

glow-v6 measured: **`back_tub` 36.8581 cm3** (12104 triangles, same facet count) —
`-0.0200` vs fit-v5, exactly the predicted `10 x 10 x 0.2 mm3` (`100 mm2` bore plane x
0.2 mm; every face involved is flat, so there is **no** tessellation residual). Probed on
the new tub: membrane solid `28.700 … 29.300` = **0.600** (`GLOW_T`), inner bore clear
10.00 x 10.00 from `Z 9.9` up to `28.700`, **outer recess unchanged** (empty `29.3 … 30.1`
= 0.8 deep over the whole 10 x 10, solid rim outside it), tube `9.9 … 27.8`, pocket rim
`15.70`, lip band `15.70 … 19.70`, counterbore seat `24.10`, grille `20`, vents `6 + 2`.
`front_bezel.stl` (15.7303 cm3, 4732 triangles) and the three other STLs are **not**
re-rendered and are byte-identical to fit-v5.

fit-v5 measured: **`back_tub` 36.8781 cm3** (12104 triangles, same facet count as fit-v4) —
`-0.3528` vs fit-v4 against `-0.3645` predicted (`104.45 mm2` bottom wall + `4 x 19.45 mm2`
posts = `182.25 mm2` of wall footprint x 2.0 mm); the `11.7 mm3` residual (3 % of the
delta) is STL tessellation. Probed on the new tub: wall bottom **and** lip bottom `15.70`
(flush, no unsupported ledge, 2.7 mm above the seam), lip band `15.70 … 19.70`, clear
depth `12.0`, floor `27.7`, speaker back plane `18.7` (1.0 mm overlap), wire slots `0/0`,
grille `20/20`, back bosses `8.9 … 27.7`, counterbore seat `24.1`, LED tube `9.9 … 27.8`,
membrane `0.8` (thinned to **0.6** in glow-v6). `front_bezel.stl` (15.7303 cm3) and the three other STLs are **not**
re-rendered and are byte-identical to fit-v4.

fit-v4 measured: **`front_bezel` 15.7303 cm3** (4732 triangles) and **`back_tub`
37.2309 cm3** (12104 triangles); `desk_stand`, `fit_test_coupon` and
`hole_pattern_gauge` were **not** re-rendered and are byte-identical to `case-final-v2`.
`GAP` went 16.0 -> 19.0, so the back tub is 3.0 mm deeper (`BIZ = 27.7`, `BOZ = 30.1`);
`LFZ 0.7`, `PBZ 8.7`, `PFZ 7.1`, `B1 6.8`, `B2 8.9` are unchanged.

* **front 15.5125 -> 15.7303 cm3 (+0.218).** All of it is the nut-trap rework: the 4
  **restored side slots** (`6.7 x 2.5` strip, 54.1 mm2 inside the Ø9 boss each) add
  **+0.25**, the new Ø3.4 hole through the bezel plate (`Z 1.4 … 2.6`, 10.9 mm3 per
  corner) takes **-0.04**, the hex band growing `2.5 -> 2.6` mm **-0.01**, and the
  window 0.18 mm narrower **+0.01** => **+0.21 predicted (15.72) vs +0.218 measured**.
* **back 34.2045 -> 37.2309 cm3 (+3.026).** Fully accounted for by the 3.0 mm stack
  increase: shell walls **+2.42** (`805.6 mm2` perimeter ring x 3.0), 4 x Ø9 bosses 3.0
  taller **+0.66** (`54.55 mm2` x 3.0), counterbore `3.2 -> 6.0` deep **-0.43**
  (`Ø7 x 2.8`), LED tube 3.0 longer **+0.29** (`96.0 mm2` x 3.0) => **+2.93 predicted
  (37.14) vs +3.026 measured**. The speaker pocket walls, lips, grille, battery bay and
  vents only **moved** with `BIZ` (identical length, so zero volume change) — which is
  exactly the point of the change: the pocket is not bigger, the tub is.
  Residual **97 mm3 (3%)** = STL tessellation + the 0.2 mm cavity clearance.

fit-v3 history (same file, previous commit): `front_bezel` 15.5125 cm3 and `back_tub`
34.2045 cm3 with `MODULE_T` 7.3 -> 8.0 and `GAP` still 16.0 (`BIZ 24.7`, `BOZ 27.1`):
front **-0.027** (new USB shoulder seat 0.019 + boss/nut-pocket swap cancelling), back
**+2.856** = shell +0.564, bosses Ø7 -> Ø9 +1.588, counterbore -0.130, pocket walls
+0.273, 4 mm lips +0.712, tube raised 1.7 mm -0.096 => +2.911 predicted.

If every file comes out at the same size (and the identical volume) the `-D part=`
override did not take effect and the assembly preview was exported instead of the
individual parts.

## Assembly

Hardware: **4x M3x20 DIN 912 screws — M3x20 ONLY — with heads <= 6 mm dia** and
**4x M3 DIN 934 full hex nuts** (5.5 mm AF, 2.4 mm thick) TOTAL — one screw + one nut per
corner. Each screw retains the back cover and captures the PCB; there is no separate PCB
screw set.

1. **Nuts first — slide them in along the DIAGONAL, from the cavity centre toward the
   corner:** with the module out, hold an M3 nut **flat-first** (two flats facing the channel
   walls) and push it into each front boss through the **6.9 x 2.5 channel** (`Z 2.6 … 5.1`,
   along the diagonal from the cavity centre — mouth at `(±46.3, ±23.6)`) until it sits in
   the hex pocket (`AF 5.716`, outboard half, flats at `s = ±2.86`) **under the 1.7 mm
   ceiling**: 0.70 mm/side on the flats, so it slides freely and cannot jam on a corner.
   **The PCB does NOT cap the nut** — retention is the plate below, the ceiling above and
   the screw through it — so nothing closes the mouth: seat all four nuts **before** the
   module goes in, and hold each one with tweezers (or drive its screw straight away) while
   the screw catches it.
2. Seat the module: lay the ES3C40P into the front bezel so the touch lens sits
   in the 1.9 mm pocket; align the 4 PCB holes over the front bosses.
3. Speaker: cone **down**. The **retainer lips at the open end catch the speaker's back
   face (tilt/snap under); they are not floor-fused** — drop the speaker into the pocket
   (bottom wall + two side walls, 12.0 mm clear depth) cone-down, then press it in until
   the lips (`Z 15.7 … 19.7`) snap over its back face. Press its tape to the floor too and
   take the lead out through **either** of the 12 mm side wire slots nearest the 1.25 mm
   jack. The 20-hole grille is in the floor directly in front of the cone. Battery:
   tape + zip tie — lay the cell in the 30 x 20 mm bay at `+38, -14` (1 mm recess in the
   floor) and thread the zip tie through the **two Ø3.5 round holes** at `x = +30` and
   `x = +46` (no vertical slots).
4. Status LED: nothing to fit — it glows through the integrated 10 x 10 mm, 0.6 mm
   thick window in the back tub (`GLOW_T = 0.6`), channelled by the internal 14 x 14 / 10 x 10
   light-shield tube that starts 1.2 mm above the PCB back and fuses into the floor.
   Power the board via USB and check the glow before closing the case.
5. Close: lay the back tub on (tongue-and-groove self-aligns; back bosses stop
   0.2 mm above the PCB back). Drive the 4x **M3x20** from the BACK: Ø7.0 x **7.1**
   counterbore (head seat `Z 23.0`, head top `26.0` = 4.1 mm below the back face) -> back
   boss Ø3.4 clearance -> PCB hole Ø3.4 -> **ceiling Ø3.4** -> **M3 nut under the boss
   ceiling** (`Z 2.6 … 5.1`). Hand-tight — the thread is the nut's own, so there is no
   self-tapping torque; stop when the head seats on the counterbore floor, do not
   overtighten. **An M3x25 will not seat** (it bottoms on the solid bezel plate at
   `Z 2.6` and stops 4.6 mm high, 0.5 mm proud) — use M3x20.

## Thermal note

The charge IC reaches **62 °C** and PLA softens at about **55 °C**:

* Keep the 6 top long-wall slots and the 2 right short-wall slots unblocked. The
  bottom long wall is now solid (its 5 slots were removed with the LED cutout), so
  airflow is exhaust-only at the top plus the right side — check the temperature
  rather than relying on a bottom intake.
* Check the case temperature during the first charge cycle.
* If the back runs hot, print the back tub in **PETG** instead of PLA.
