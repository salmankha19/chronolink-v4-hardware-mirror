# ES3C40P Desk Clock Case

Parametric OpenSCAD enclosure for the **ES3C40P 4.0" landscape display** on the
ChronoLink / WifiClock v4 mainboard (PCB 112.21 x 61.04 mm, 1.6 mm thick).
Two-piece shell held together by 4 **M3x20** screws through the PCB into **top-loading
M3 hex nut traps** in the front bosses, and a wedge desk stand. The status LED glows
through an **integrated 10 x 10 mm thin-wall window** in the back tub, fed by an internal
**14 x 14 / 10 x 10 light-shield tube** (no separate LED part).

> **M3x20 screws ONLY.** The head seat is at `Z 24.1`; an M3x25 would run its tip into
> the 1.4 mm bezel skin at `Z 1.4` and stop **0.9 mm short** of seating. See
> [Screw engagement](#screw-engagement-m3-x-20-only-fit-v4).

## glow-v6 changes (current, branch `fix/es3c40p-glow-v6`, base `case-final-v3`)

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
| `stl/front_bezel.stl` | Front shell: **84.22 x 56.6 display window centred at `X = -1.15`** (`WIN_OFF`, X `-43.26 … +40.96`), 1.9 mm lens pocket (lens front recessed **0.7**), 12 x 5 mm rounded USB-C port on the **left short edge** (`Z 7.1 … 12.1`, centred at `USB_ZC = 9.6` = `0.7 + M`, fully in the front half) with a **13 x 6 x 1.2 mm USB overmold shoulder seat**, 4 **Ø9** screw bosses (tops at `Z 6.8`), each with a **top-loading M3 hex nut trap** (`Z 4.3 … 6.9`, open at the boss top — drop the nut in, the PCB caps it) and a **1.4 mm** bezel skin on the screw axis. |
| `stl/back_tub.stl` | Rear shell: speaker pocket with **12.0 mm clear depth**, entirely inside the back tub (pocket walls `Z 15.7 … 27.7` — the rim is flush with the lip band bottom, **2.7 mm above the seam**, bottom wall + 2 x 2 side walls split by 12 mm wire slots, two **4 mm** retainer lips at `Z 15.7 … 19.7` that catch the speaker's back face), 20-hole cone grille, battery bay (1 mm recess + 2 x Ø3.5 zip-tie holes), cooling vents (**6 top long wall, 2 right short wall — the bottom long wall is solid**), integrated **10 x 10 mm LED glow window with a 0.6 mm membrane** (`GLOW_T = 0.6`, `Z 28.7 … 29.3`, 0.8 mm outer recess `Z 29.3 … 30.1`) fed by an internal **14 x 14 / 10 x 10 light-shield tube** (`Z 9.9 … 27.8`, **1.2 mm** above the PCB back), 4 **Ø9** screw bosses (`Z 8.9 … 27.7`) with **Ø7.0 x 6.0 mm counterbores for 6 mm heads** (head seat `Z 24.1`). |
| `stl/desk_stand.stl` | Wedge stand, 15 deg viewing angle. |
| `stl/fit_test_coupon.stl` | Small coupon that reproduces the lens pocket depth, screw clearance and counterbore (`Ø7`). **Not regenerated in fit-v3 or fit-v4** — it still models the old **Ø2.6 self-tapping pilot** with a 3.2 mm deep counterbore and does **not** cover the nut trap, the USB shoulder seat or the 6.0 mm head seat; verify those on the printed bezel. |
| `stl/hole_pattern_gauge.stl` | 4-pin hole-pattern gauge: PCB outline plate with Ø3.1 x 4 pins at the mounting-hole centres (`HOLE_DX` x `HOLE_DY`). |

## Hardware

* **4x M3x20 screws — M3x20 ONLY, nothing longer** — inserted from the back: they pass
  through the **back bosses** (Ø3.4 mm clearance, **Ø7.0 x 6.0 mm counterbore** for the
  head), through the **PCB mounting holes**, and thread into **4x M3 hex nuts** trapped
  in the **front bosses**. The front bosses no longer self-tap — **`PILOT` is unused**
  (see [Screw engagement](#screw-engagement-m3-x-20-only-fit-v4)).
  **Do not substitute M3x25**: with the seat at `Z 24.1` its tip reaches `Z -0.9` and it
  bottoms out on the **1.4 mm bezel skin** at `Z 1.4`, leaving the head **0.9 mm proud**
  of the counterbore floor.
* **4x M3 hex nuts** — standard 5.5 mm across-flats, 2.4 mm thick. They are **dropped
  into the top of the front bosses** from the case interior (there is **no side slot**
  any more) and sit on the trap floor; the PCB, sandwiched by the two shells, **caps
  them** so they cannot climb out. Fit the nuts before the module, and hold them with
  tweezers while driving the screw.
* **Screw heads: max 6 mm dia** (Ø7.0 counterbore). Head seat is at `Z 24.1`, so the
  heads finish **6.0 mm below the back surface** — a normal pan/button/socket head sits
  flush inside the counterbore; a countersunk head would not seat on the flat floor.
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

### Screw engagement: M3 x 20 ONLY (fit-v4)

The front bosses no longer self-tap: the pilot difference line is **gone** and `PILOT`
is **unused** (the parameter is kept only so the old names stay documented).
`module nut_boss()` is instanced once per corner (`corners() nut_boss();` in the front
union) and is now a **top-loading** trap — the fit-v3 slide-in channel and its 6.7 mm
side slot are gone:

```openscad
module nut_boss(){
 difference(){
  cz(BOSS_D, B1-FRONT_T, 0,0, FRONT_T);
  cz(SCREW, B1+0.5-1.4, 0,0, 1.4);                 // clearance Z 1.4..7.3, bezel skin 1.4
  translate([0,0,B1-2.5]) rotate([0,0,30]) cylinder(d=6.6, h=2.6, $fn=6); // AF 5.72, open top
 }
}
```

* **Ø9 boss**, `Z 2.6 … 6.8` (`FRONT_T` → `B1`), fused to the bezel face,
* **hex pocket** `Z 4.3 … 6.9` (`B1-2.5`, height `2.6`), **5.72 mm across flats / 6.6
  across corners**. It reaches `0.1 mm` **above** the boss top `6.8`, so the trap is
  **open at the top**: a **standard M3 hex nut (5.5 mm AF, 2.4 mm thick)** is **dropped
  in from the case interior** and lands on the trap floor. The PCB caps the pocket, so
  the nut cannot climb out while the screw is driven. **`NUT_H` is unused since
  fit-v4** (it only documents the 2.4 mm nut + 0.1 mm play).
* **trap floor 1.7 mm** (`Z 2.6 … 4.3`): the boss material under the nut, sitting on the
  2.6 mm bezel plate,
* **bezel skin 1.4 mm**: the Ø3.4 screw clearance runs `Z 1.4 … 7.3` and is cut **twice**
  — inside `nut_boss()` (boss material only) **and** by
  `corners() cz(SCREW, PART_Z-1.4+1, 0,0, 1.4)` in the `front()` inner difference,
  because the 2.6 mm bezel plate is a separate solid that `nut_boss()`'s own difference
  cannot reach. That second cut is what makes the skin `1.4` instead of `2.6`.
* **no side slot:** every cut is radial and stays inside the Ø9 boss, so the boss OD is
  solid all the way round the nut band and no wall is broken through.
* **Nothing reaches the outside:** no cut is applied to the shell walls, so the outer
  skin stays the full 2.4 mm wall everywhere (the fit-v3 probe found a 2.40 mm minimum
  skin along the corner arc; fit-v4 removes material only inside the Ø9 boss, and the
  boss OD is probed solid at every azimuth in the band — **no side slot**).

Probed on the rendered `front_bezel.stl` (**all four corners**): bezel face solid on the
screw axis `Z 0 … 1.40`, **Ø3.4 clearance empty from `1.40` up** (so an M3x25 stops at
`Z 1.4`), hex band **empty `4.3 … 6.9`** and **open at the boss top** (empty at `6.75`
inside the hex, boss OD solid at `6.75`, empty again at `6.9`), hex floor `4.30`
(= boss-side trap floor **1.70**), **AF 5.716** / **6.600 across corners**, boss OD
**solid at 12/12 points** around the band at `Z 5.0` and `Z 6.0` (**no side slot**),
front boss top `6.80`.

**Screw engagement — M3 x 20 ONLY:**

| Z (model) | Feature | Note |
|-----------|---------|------|
| `30.1` | back tub outer face (`BOZ`) | screw entry |
| `24.1 … 30.1` | Ø7.0 counterbore, **`CBORE_DP = 6.0`** (`= BOZ - 24.1`) | **head seat at `Z 24.1`** — 6.0 mm below the outer face; shoulder ring 1.8 mm, boss wall 1.0 mm |
| `8.90 … 27.7` | back boss (Ø9), Ø3.4 clearance | 18.8 mm long (`B2 = PBZ+0.2` … `BIZ`) |
| `8.70` | PCB back face | PCB `1.6` thick → front face `7.1` |
| `6.80` | front boss top (`B1`) | the hex pocket is **open** here |
| `6.90 … 4.30` | **hex nut band (2.6 mm tall pocket)** | the nut's 2.4 mm is fully contained |
| `4.30` | trap floor | the nut seats here (**1.7 mm** above the bezel plate) |
| **`4.10`** | **M3x20 screw tip** (`24.1 - 20.0`) | **`0.2 mm` below the nut floor** — full nut thickness engaged, nothing reaches the bezel skin |
| `1.40` | **bezel skin** (Ø3.4 hole bottom) | **an M3x25 ends at `-0.9` and bottoms out here**, 0.9 mm short of seating — **M3x20 only** |

Because the tip stops `0.2 mm` below the nut floor, the whole nut is used and nothing can
be pushed through the bezel face. **During assembly hold the nut with tweezers** while the
screw catches it (the 6.7 mm side slot no longer exists), and tighten by hand — the
engagement is on the nut's own thread, so there is no self-tapping torque to fight.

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
* **Top-loading front nut traps (fit-v4).** Each front boss is a Ø9 cylinder carrying a
  hex nut pocket (`Z 4.3 … 6.9`) **open at its top** — drop the nut in, the PCB caps it;
  the fit-v3 slide-in channel and its 6.7 mm side slot are gone and `PILOT` is unused.
  See [Screw engagement: M3 x 20 ONLY](#screw-engagement-m3-x-20-only-fit-v4).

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
| `front_bezel` | 15.73 |
| `back_tub` | 36.86 |
| `desk_stand` | 71.12 |
| `fit_test_coupon` | 1.99 |
| `hole_pattern_gauge` | 3.14 |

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

Hardware: **4x M3x20 screws — M3x20 ONLY — with heads <= 6 mm dia** and **4x M3 hex nuts**
(5.5 mm AF, 2.4 mm thick) TOTAL — one screw + one nut per corner. Each screw retains
the back cover and captures the PCB; there is no separate PCB screw set.

1. **Nuts first:** drop an M3 nut **into the top of each front boss** from the case
   interior (`Z 4.3 … 6.9`, hex AF 5.72, open at the boss top `6.8`) so it rests on the
   trap floor. There is **no side slot** any more — the nut cannot be slid in sideways;
   the module, once seated, **caps the pocket** and keeps it from climbing out.
   Hold it with tweezers when you drive the screw.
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
   0.2 mm above the PCB back). Drive the 4x **M3x20** from the BACK: Ø7.0 x **6.0**
   counterbore (head seat `Z 24.1`) -> back boss Ø3.4 clearance -> PCB hole Ø3.4 ->
   **M3 nut in the front boss trap** (`Z 4.3 … 6.9`). Hand-tight — the thread is the
   nut's own, so there is no self-tapping torque; stop when the head seats on the
   counterbore floor, do not overtighten. **An M3x25 will not seat** (it bottoms on the
   1.4 mm bezel skin at `Z 1.4` and stops 0.9 mm high) — use M3x20.

## Thermal note

The charge IC reaches **62 °C** and PLA softens at about **55 °C**:

* Keep the 6 top long-wall slots and the 2 right short-wall slots unblocked. The
  bottom long wall is now solid (its 5 slots were removed with the LED cutout), so
  airflow is exhaust-only at the top plus the right side — check the temperature
  rather than relying on a bottom intake.
* Check the case temperature during the first charge cycle.
* If the back runs hot, print the back tub in **PETG** instead of PLA.
