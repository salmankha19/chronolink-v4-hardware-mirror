# ES3C40P Desk Clock Case

Parametric OpenSCAD enclosure for the **ES3C40P 4.0" landscape display** on the
ChronoLink / WifiClock v4 mainboard (PCB 112.21 x 61.04 mm, 1.6 mm thick).
Two-piece shell held together by 4 screws through the PCB into **slide-in M3 hex nut
traps** in the front bosses, and a wedge desk stand. The status LED glows through an
**integrated 10 x 10 mm thin-wall window** in the back tub, fed by an internal
**14 x 14 / 10 x 10 light-shield tube** (no separate LED part).

## fit-v3 changes (branch `fix/es3c40p-fit-v3`, base `case-final-v2`)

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
| `stl/front_bezel.stl` | Front shell: **84.4 x 56.6 display window offset +2.875 mm in X**, 1.9 mm lens pocket (lens front recessed **0.7**), 12 x 5 mm rounded USB-C port on the **left short edge** (`Z 7.1 … 12.1`, centred at `USB_ZC = 9.6` = `0.7 + M`, fully in the front half) with a **13 x 6 x 1.2 mm USB overmold shoulder seat**, 4 **Ø9** screw bosses (tops at `Z 6.8`), each with a **slide-in M3 hex nut trap** (`Z 3.9 … 6.4`, 6.7 mm slot open to the case interior). |
| `stl/back_tub.stl` | Rear shell: speaker pocket with **12.0 mm clear depth** (bottom wall, 2 x 2 side walls split by 12 mm wire slots, two **4 mm** retainer lips at `Z 12.7 … 16.7` that catch the speaker's back face), 20-hole cone grille, battery bay (1 mm recess + 2 x Ø3.5 zip-tie holes), cooling vents (**6 top long wall, 2 right short wall — the bottom long wall is solid**), integrated **10 x 10 mm LED glow window with a 0.8 mm membrane** fed by an internal **14 x 14 / 10 x 10 light-shield tube** (`Z 9.9 … 24.8`, **1.2 mm** above the PCB back), 4 **Ø9** screw bosses with **Ø7.0 x 3.2 mm counterbores for 6 mm heads** (head seat `Z 23.9`). |
| `stl/desk_stand.stl` | Wedge stand, 15 deg viewing angle. |
| `stl/fit_test_coupon.stl` | Small coupon that reproduces the lens pocket depth, screw clearance and counterbore (`Ø7`). **Not regenerated in fit-v3** — it still models the old **Ø2.6 self-tapping pilot** and does **not** cover the new nut trap or the USB shoulder seat; verify those on the printed bezel. |
| `stl/hole_pattern_gauge.stl` | 4-pin hole-pattern gauge: PCB outline plate with Ø3.1 x 4 pins at the mounting-hole centres (`HOLE_DX` x `HOLE_DY`). |

## Hardware

* **4x M3x20 screws** — inserted from the back: they pass through the **back bosses**
  (Ø3.4 mm clearance, **Ø7.0 x 3.2 mm counterbore** for the head), through the **PCB
  mounting holes**, and thread into **4x M3 hex nuts** trapped in the **front bosses**.
  The front bosses no longer self-tap — **`PILOT` is unused** (see
  [Front nut traps](#front-nut-traps--screw-engagement-fit-v3)).
* **4x M3 hex nuts** — standard 5.5 mm across-flats, 2.4 mm thick. They slide into the
  front bosses from the case interior; **tape over the side slot while assembling** so
  a nut cannot drop out before the screw catches it.
* **Screw heads: max 6 mm dia** (Ø7.0 counterbore). Head seat is at `Z 23.9`, so the
  heads finish **3.2 mm below the back surface** — a normal pan/button/socket head sits
  flush inside the counterbore; a countersunk head would not seat on the flat floor.
* Boss pattern: `HOLE_DX = 104.21`, `HOLE_DY = 53.04` (i.e. 4 mm in from each PCB edge).
* Nothing else is needed: the PCB is clamped between the two shells, the status LED
  glows through the integrated window in the back tub, and the stand is a friction fit.

## Print settings

* **0.2 mm layers, 3 perimeters, 15% grid infill, no supports** (all parts are
  designed to print without them).
* **Front: white PLA** (the bezel is the only white part left — the LED window is
  printed as part of the back tub).
* **Back + stand: gray PLA.**
* **Print `fit_test_coupon` AND `hole_pattern_gauge` first.** The PCB must drop
  onto all 4 gauge pins and its outline must match the gauge plate. If a pin
  misses, do not guess — measure the actual hole centre-to-centre spans and
  report. Test-fit the coupon against the real display module and an M3 screw
  before committing to the ~4 h full print.
* The skeleton fit gauges that pinned down the stack-up (lens-pocket floor 0.7,
  84.4 x 56.6 opening at +2.875, speaker pocket depth) have been **consumed into the
  production model** — the gauge plate itself was removed from the model (see
  "Measured stack-up" below). fit-v3 re-cut the speaker pocket to **12.0 mm clear
  depth** and moved the boss top to `8.7` (`MODULE_T = 8.0`).

## VERIFY before the full print

Measure against the real parts and update these parameters in `es3c40p_case.scad`:

| Parameter | Current value | Check |
|-----------|---------------|-------|
| `MODULE_T` | `8.0` | Lens front to PCB back face. Lens-pocket floor `0.7` → PCB back `PBZ = 8.7` / PCB front `PFZ = 7.1`; front boss tops `B1 = PFZ - 0.3 = 6.8`; back cavity floor `BIZ = 24.7`, rim `BOZ = 27.1` (with `GAP = 16.0` unchanged). |
| `LED_POS` | `[15.9, 1.5]` (measured) | Status-LED centre on the PCB; it is also the centre of the integrated 10 x 10 mm glow window **and** of the 14 x 14 / 10 x 10 light-shield tube in the back tub. |
| USB-C port position | left short edge, centred on `Y = 0`, `Z 7.1 … 12.1` → `USB_ZC = 9.6` | `usb()` sits on the **left short wall** (`x = -OW/2`), `12 mm` along `Y` x `5 mm` along `Z`, `r 2.0` corners, centred at `USB_ZC`. `USB_ZC = 0.7 + M`, where **`M` = lens front → USB-C centre** — `9.6` is a placeholder; **measure `M` and update `USB_ZC`**. The port lies fully in the front half (top edge `0.9 mm` below the seam at `Z 13`), so the **left tongue is continuous** and the back wall is uncut there. |
| `BTN_Y` | `[-10, 10]` (`BTN_X = 52`, `BTN_D = 2.5`) | Tactile-button Y offsets and Ø (front bezel holes). |
| Mounting-hole pattern | `HOLE_DX = 104.21`, `HOLE_DY = 53.04` | Measure the 4 PCB hole centres; they must be 4 mm from each edge. |

`SPK_POS` / `SPK` (speaker pocket) and `SPK_ZH` (pocket wall height, `14.0`) are worth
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
| Speaker depth | **12.0** clear (lip band `Z 12.7 … 16.7`, pocket floor `24.7`) | `spk_pocket()` lips: `rrect(42,4.5,1.5, BIZ-12, BIZ-8)` (literal, `SPK_LIP` unused) |
| Lens-pocket floor | **0.7** (1.9 deep) | `FRONT_T = 2.6` - `POCKET_D = 1.9` |
| PCB back / front face | **8.7** (`PBZ`) / **7.1** (`PFZ`) | `LFZ + MODULE_T` = `0.7 + 8.0` |
| Front boss top | **6.8** (`B1`) | `PFZ - 0.3` |
| View-area opening | **84.4 x 56.6**, offset **+2.875** in X | `OPEN_X`, `OPEN_Y`, `translate([2.875,0,0])` in `front()` |
| Status-LED centre | **15.9, 1.5** | `LED_POS` |

### Front nut traps + screw engagement (fit-v3)

The front bosses no longer self-tap: the pilot difference line is **gone** and
`PILOT` is **unused** (the parameter is kept only so the old names stay documented).
`module nut_boss()` replaces it and is instanced once per corner
(`corners() nut_boss();` in the front union):

* **Ø9 boss**, `Z 2.6 … 6.8` (`FRONT_T` → `B1`), fused to the bezel face,
* **Ø3.4 through clearance** (`SCREW`), `Z 2.1 … 7.3`, so the bezel face stays solid
  (probed: solid at `Z 0.05 / 0.5 / 1.0 / 2.0 / 2.5 / 2.58` on the boss axis),
* **M3 nut pocket** `Z 3.9 … 6.4` (`B1 - 2.9`, height `NUT_H = 2.5`):
  `rotate([0,0,30]) cylinder(d=6.6, h=NUT_H, $fn=6)` (5.72 mm across flats / 6.6 across
  corners) plus **`translate([-6,-3.35,0]) cube([12,6.7,NUT_H])`** — a **6.7 mm wide
  slide-in channel** cut straight through the boss along X. The hex pocket is inscribed
  in that slot, so the effective trap is the channel: a **standard M3 hex nut
  (5.5 mm AF, 2.4 mm thick)** is dropped into the case interior and **slid sideways
  onto the screw axis**. It is captured axially by the 2.5 mm band (0.1 mm play) and
  radially by the 1.15 mm boss stubs left on both ±Y sides (`±3.35`), and the screw
  clamps it so it cannot turn.
* **Nothing reaches the outside:** these cuts are applied **inside `module nut_boss()`**,
  i.e. only to boss material — the shell walls they overlap are untouched. Probed: the
  outer skin is the **full 2.4 mm wall** everywhere along the corner arc across the
  whole trap band (`Z 3.95 / 4.60 / 5.50 / 6.35`, `y 23.4 … 30.1`: minimum skin
  2.40 mm, and `45 … 59` X-scan at `y = 26.52, Z = 5.0` shows the wall solid only from
  `x 56.45` outward) — no pinholes, nothing visible outside.
* **Top land 0.4 mm** above the trap (`6.40 → 6.80`) — the nut cannot climb out while
  tightening, and the trap is open toward the cavity so it can be slid in.

Probed on the rendered `front_bezel.stl` (`+x/+y` corner, mirrored on all four):
solid `0 … 3.90`, trap empty `3.90 … 6.40`, top land solid `6.40 … 6.80` (Z-scan at
0.05 steps, solid resumes at `6.45`); trap **6.70 wide in Y** (empty `y 23.20 … 29.90`,
solid from `22.05` and `29.90` = the 1.15 mm boss stubs); **open toward the cavity** —
X-scan at `y = 26.52, Z = 5.0` is empty from the cavity right up to `x 56.45` (the
untouched inner wall face, nominal `56.405`) and solid from there to the outer face
`58.805`; below the trap at `Z 3.50` the boss is solid `47.65 … 50.45`, Ø3.4 clearance
`50.45 … 53.85`, solid `53.85 … 58.80`.

**Screw engagement (M3 x 20):**

| Z (model) | Feature | Note |
|-----------|---------|------|
| `27.1` | back tub outer face | screw entry |
| `23.9 … 27.1` | Ø7.0 counterbore (`CBORE_DP = 3.2`) | **head seat at `Z 23.9`**, 6 mm heads sit flush |
| `8.90 … 24.70` | back boss (Ø9), Ø3.4 clearance | 15.8 mm long (`B2 = PBZ+0.2`) |
| `8.70` | PCB back face | PCB `1.6` thick → front face `7.1` |
| `6.80` | front boss top (`B1`) | |
| `6.40 … 3.90` | **hex nut band (2.5 mm)** | all of the nut's 2.4 mm thickness is engaged |
| **`3.90`** | **screw tip** (`23.9 - 20.0`) | exactly at the trap floor `Z 3.90` — the full 2.5 mm band, i.e. all 2.4 mm of nut thickness, is engaged |

Because the tip stops exactly at the bottom of the trap, the whole nut is used and
nothing can be pushed through the bezel face. **During assembly: tape over the 6.7 mm
side slot** (or hold the nut with tweezers) so it cannot drop out before the screw
catches it, and tighten by hand — the tooth-engagement is on the nut's own thread, so
there is no self-tapping torque to fight.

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
  the tongue groove, `Z 14.7 … 27.1`); plug envelope `x -56 … -49`,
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
* **Speaker pocket (rear shell, rel `SPK_POS`), cone-down — 12.0 mm clear depth
  (fit-v3).** The speaker sits on the floor with its **cone facing the floor**; the
  pocket walls span `Z 10.7 … 24.7` (`BIZ-SPK_ZH … BIZ`, `SPK_ZH = 14.0`). Walls are
  2.5 mm thick: a bottom wall plus two side walls per side, each side wall split by a
  **12 mm wire slot centred on the speaker**. The **two retainer lips sit at the open
  (front) end** of the pocket — `42 x 4.5`, `Z 12.7 … 16.7`, a **literal 4 mm band**
  `rrect(42,4.5,1.5, BIZ-12, BIZ-8)` (`SPK_LIP` is unused since fit-v3) — one on each
  long side (`y = ±9.75` rel, both overhanging **inward**), and **catch the speaker's
  back face**. They are part of the pocket walls, **not fused to the floor**: the band
  between the lips and the floor (`Z 16.7 … 24.7`) is completely clear — that is the
  **12.0 mm clear depth** (probed: pocket rim `10.70`, lip band `12.70 … 16.69`, clear
  depth `12.0`, floor `24.7`). Their inner edges are 15.0 mm apart against the
  28.1 mm speaker, so each lip overhangs the speaker rim by ~6.5 mm per side; the 12 mm
  wire slots (rel `y = ±6`) stay uncovered. Retention: a speaker whose back face lands
  inside the 4 mm lip band is positively held, i.e. a **speaker height of 8.0 … 12.0 mm**
  (measured from the floor up); anything taller does not fit the pocket, anything
  shorter needs a shim between speaker and floor.
  Because `SPK_ZH = 14.0` is larger than the back cavity depth
  (`BIZ - PART_Z = 11.7`), the walls and lips **protrude 2.3 mm past the seam plane**
  (`Z 10.7`) into the front bezel's cavity — still **2.0 mm clear of the PCB back face**
  (`Z 8.7`), so nothing collides when the case closes. Fit it by **tilting and snapping**
  it under the lips: drop the speaker in cone-down, then press it in so the lips snap
  over its back face. Tape the rim to the floor as well. The speaker lead exits through
  **either 12 mm side slot**.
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
  **10 x 10 mm window centred on `LED_POS = [15.9, 1.5]`** with a **0.8 mm membrane**:
  an outer recess (`Z 26.3 … 27.1` = `BOZ-0.8 … BOZ`) and an inner recess
  (`Z 24.7 … 25.5` = `BIZ … BIZ+0.8`), both 0.8 mm deep, leave solid material only at
  `Z 25.5 … 26.3`. **LED light-shield tube 14x14/10x10, raised in fit-v3 so it starts
  1.2 mm above the PCB back; 0.8 mm glow membrane.** The tube (`translate(LED_POS)`,
  outer `rrect(14,14,1, PBZ+1.2, BIZ+0.1)`, inner cut `rrect(10,10,1, PBZ+1.1, BIZ+0.2)`)
  runs `Z 9.9 … 24.8`, i.e. it starts **1.2 mm above the PCB back face** (`PBZ = 8.7`;
  it was 0.2 mm above the then-`8.0` face), fuses 0.1 mm into the floor
  (`BIZ = 24.7`) and its 10 x 10 mm bore lines up exactly with the glow-window recesses
  so the light path is continuous. It replaces the old 14 x 14 ring that only ran
  `BIZ … BOZ-0.8`: the LED therefore glows through 0.8 mm of gray PLA — no lens, no
  glue — with no light leaking back into the tub. Probed (fit-v3): tube lower end
  `Z 9.90` (empty at `9.85`, solid at `9.95`), membrane `0.800` (`25.50 … 26.29`), inner
  bore clear (10.00 x 10.00) from `Z 9.9` right up to the membrane, tube ring solid
  14 x 14 / 10 x 10 over its full height, tube fused to the floor (one solid from
  `Z 9.9` to the floor top `27.1`) and 0.100 mm clear of the battery recess
  (`X 22.9` vs `23.0`).
* **Front window offset +2.875 mm.** `front()` cuts `OPEN_X x OPEN_Y` = **84.4 x 56.6**
  with `translate([2.875, 0, 0])` — the view area is **off-centre by 2.875 mm in +X**
  inside the centred 1.9 mm lens pocket (`94.99 x 61.3`). Measured on the real module
  with skeleton gauge C: bezel left wall `8.175`, right wall `2.425`, top/bottom
  `2.200`. Probed: opening `X -39.325 … +45.075`, `Y -28.3 … +28.3`.
* **Front nut traps (fit-v3) replace the self-tapping pilots.** Each front boss is now
  a Ø9 cylinder carrying a slide-in M3 hex-nut pocket (`Z 3.9 … 6.4`) — the bezel face
  stays closed and `PILOT` is unused. See
  [Front nut traps + screw engagement](#front-nut-traps--screw-engagement-fit-v3).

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
| `front_bezel` | 15.51 |
| `back_tub` | 34.20 |
| `desk_stand` | 71.12 |
| `fit_test_coupon` | 1.99 |
| `hole_pattern_gauge` | 3.14 |

fit-v3 measured: **`front_bezel` 15.5125 cm3** (5412 triangles) and **`back_tub`
34.2045 cm3** (15804 triangles); `desk_stand`, `fit_test_coupon` and
`hole_pattern_gauge` were **not** re-rendered and are byte-identical to `case-final-v2`.
`MODULE_T` went 7.3 -> 8.0 with `GAP` still 16.0, so the back tub is 0.7 mm deeper
(`PBZ = 8.7`, `PFZ = 7.1`, `BIZ = 24.7`, `BOZ = 27.1`, `B1 = 6.8`, `B2 = 8.9`).

* **front 15.5396 -> 15.5125 cm3 (-0.027).** The new **USB shoulder seat** accounts for
  0.019 of it: `(72.63 - 56.57) mm2 x 1.2 mm`. The bosses nearly cancel out: the 4
  bosses grew (Ø9 x 4.2 tall instead of Ø7 x 3.5) and the Ø2.6 pilots are gone, but the
  slide-in nut pockets remove almost exactly that volume again (per boss: `116.3` vs
  `116.1 mm3` of solid).
* **back 31.3489 -> 34.2045 cm3 (+2.856).** Fully accounted for by the fit-v3 changes:
  0.7 mm deeper shell **+0.564**, 4x boss Ø7 -> Ø9 **+1.588**, Ø7.0 x 3.2 counterbore
  instead of Ø6.2 x 3 **-0.130**, `SPK_ZH` 12.5 -> 14.0 pocket walls **+0.273**,
  4 mm lips instead of 2 mm **+0.712**, LED tube raised 1.7 mm **-0.096**
  => **+2.911 predicted (34.26) vs +2.856 measured**, i.e. the growth is the mandated
  geometry, not a modelling slip. (An earlier estimate of this gate at 31.3 … 33.0 was
  too low: the Ø9 bosses and the 4 mm lips alone add 2.3 cm3. The table above is the
  measured truth.)

If every file comes out at the same size (and the identical volume) the `-D part=`
override did not take effect and the assembly preview was exported instead of the
individual parts.

## Assembly

Hardware: **4x M3x20 screws with heads <= 6 mm dia** and **4x M3 hex nuts**
(5.5 mm AF, 2.4 mm thick) TOTAL — one screw + one nut per corner. Each screw retains
the back cover and captures the PCB; there is no separate PCB screw set.

1. **Nuts first:** drop an M3 nut into each front boss trap from the case interior and
   slide it sideways onto the screw axis (`Z 3.9 … 6.4`, 6.7 mm wide channel). **Tape
   over the side slot** so a nut cannot fall out before the screw catches it.
2. Seat the module: lay the ES3C40P into the front bezel so the touch lens sits
   in the 1.9 mm pocket; align the 4 PCB holes over the front bosses.
3. Speaker: cone **down**. The **retainer lips at the open end catch the speaker's back
   face (tilt/snap under); they are not floor-fused** — drop the speaker into the pocket
   (bottom wall + two side walls, 12.0 mm clear depth) cone-down, then press it in until
   the lips (Z 12.7 … 16.7) snap over its back face. Press its tape to the floor too and
   take the lead out through **either** of the 12 mm side wire slots nearest the 1.25 mm
   jack. The 20-hole grille is in the floor directly in front of the cone. Battery:
   tape + zip tie — lay the cell in the 30 x 20 mm bay at `+38, -14` (1 mm recess in the
   floor) and thread the zip tie through the **two Ø3.5 round holes** at `x = +30` and
   `x = +46` (no vertical slots).
4. Status LED: nothing to fit — it glows through the integrated 10 x 10 mm, 0.8 mm
   thick window in the back tub, channelled by the internal 14 x 14 / 10 x 10
   light-shield tube that starts 1.2 mm above the PCB back and fuses into the floor.
   Power the board via USB and check the glow before closing the case.
5. Close: lay the back tub on (tongue-and-groove self-aligns; back bosses stop
   0.2 mm above the PCB back). Drive the 4x M3x20 from the BACK: Ø7.0 x 3.2 counterbore
   (head seat `Z 23.9`) -> back boss Ø3.4 clearance -> PCB hole Ø3.4 -> **M3 nut in the
   front boss trap**. Hand-tight — the thread is the nut's own, so there is no
   self-tapping torque; stop when the head seats, do not overtighten.

## Thermal note

The charge IC reaches **62 °C** and PLA softens at about **55 °C**:

* Keep the 6 top long-wall slots and the 2 right short-wall slots unblocked. The
  bottom long wall is now solid (its 5 slots were removed with the LED cutout), so
  airflow is exhaust-only at the top plus the right side — check the temperature
  rather than relying on a bottom intake.
* Check the case temperature during the first charge cycle.
* If the back runs hot, print the back tub in **PETG** instead of PLA.
