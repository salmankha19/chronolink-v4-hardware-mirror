# ES3C40P Desk Clock Case

Parametric OpenSCAD enclosure for the **ES3C40P 4.0" landscape display** on the
ChronoLink / WifiClock v4 mainboard (PCB 112.21 x 61.04 mm, 1.6 mm thick).
Two-piece shell held together by 4 screws through the PCB, and a wedge desk stand.
The status LED glows through an **integrated 10 x 10 mm thin-wall window** in the back
tub, fed by an internal **14 x 14 / 10 x 10 light-shield tube** (no separate LED part).

## Files

| File | Purpose |
|------|---------|
| `es3c40p_case.scad` | Parametric model. `part` selects the piece: `front`, `back`, `stand`, `coupon`, `gauge` (or anything else = assembly preview with PCB block). |
| `render_stl.ps1` | Batch-exports all 5 STLs into `stl/` with OpenSCAD 2021.01 (binary STL). |
| `stl/front_bezel.stl` | Front shell: **84.4 x 56.6 display window offset +2.875 mm in X**, 1.9 mm lens pocket, 12 x 5 mm rounded USB-C port on the **left short edge** (`Z 7.1 … 12.1`, centred at `USB_ZC = 9.6` = `0.7 + M`, fully in the front half), 4 screw bosses (tops at `Z 6.1`). |
| `stl/back_tub.stl` | Rear shell: speaker pocket with **10.5 mm clear depth** (bottom wall, 2 x 2 side walls split by 12 mm wire slots, two retainer lips at the open end), 20-hole cone grille, battery bay (1 mm recess + 2 x Ø3.5 zip-tie holes), cooling vents (**6 top long wall, 2 right short wall — the bottom long wall is solid**), integrated **10 x 10 mm LED glow window with a 0.8 mm membrane** fed by an internal **14 x 14 / 10 x 10 light-shield tube** (`Z 8.2 … 24.1`, 0.2 mm above the PCB back), 4 screw bosses. |
| `stl/desk_stand.stl` | Wedge stand, 15 deg viewing angle. |
| `stl/fit_test_coupon.stl` | Small coupon that reproduces the lens pocket depth, boss pilot, screw clearance and counterbore. |
| `stl/hole_pattern_gauge.stl` | 4-pin hole-pattern gauge: PCB outline plate with Ø3.1 x 4 pins at the mounting-hole centres (`HOLE_DX` x `HOLE_DY`). |

## Hardware

* **4x M3x20 screws** — inserted from the back: they pass through the **back bosses**,
  through the **PCB mounting holes**, and thread into the **front bosses**
  (self-tapping into the Ø2.6 mm pilots; Ø3.4 mm clearance in the back bosses with
  Ø6.2 x 3 mm counterbores so the screw heads sit flush).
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
* The skeleton fit gauges that pinned down the stack-up (speaker depth 10.5,
  lens-pocket floor 0.7 / boss top 8.0, 84.4 x 56.6 opening at +2.875) have been
  **consumed into the production model** — the gauge plate itself was removed from
  the model (see "Measured stack-up" below).

## VERIFY before the full print

Measure against the real parts and update these parameters in `es3c40p_case.scad`:

| Parameter | Current value | Check |
|-----------|---------------|-------|
| `MODULE_T` | `7.3` (measured) | Lens front to PCB back face — from the skeleton gauge: lens-pocket floor `0.7` + boss top `8.0`. Front boss tops now land at `Z 6.1`. |
| `LED_POS` | `[15.9, 1.5]` (measured) | Status-LED centre on the PCB; it is also the centre of the integrated 10 x 10 mm glow window **and** of the 14 x 14 / 10 x 10 light-shield tube in the back tub. |
| USB-C port position | left short edge, centred on `Y = 0`, `Z 7.1 … 12.1` → `USB_ZC = 9.6` | `usb()` sits on the **left short wall** (`x = -OW/2`), `12 mm` along `Y` x `5 mm` along `Z`, `r 2.0` corners, centred at `USB_ZC`. `USB_ZC = 0.7 + M`, where **`M` = lens front → USB-C centre** — `9.6` is a placeholder; **measure `M` and update `USB_ZC`**. The port lies fully in the front half (top edge `0.9 mm` below the seam at `Z 13`), so the **left tongue is continuous** and the back wall is uncut there. |
| `BTN_Y` | `[-10, 10]` (`BTN_X = 52`, `BTN_D = 2.5`) | Tactile-button Y offsets and Ø (front bezel holes). |
| Mounting-hole pattern | `HOLE_DX = 104.21`, `HOLE_DY = 53.04` | Measure the 4 PCB hole centres; they must be 4 mm from each edge. |

`SPK_POS` / `SPK` (speaker pocket), `SPK_ZH` (pocket wall height) and `SPK_LIP`
(height of the two open-end retainer lips) are worth a quick caliper check too, as
are `PCB_W` / `PCB_H`.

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
| Speaker depth | **10.5** clear (floor to retainer lip) | `SPK_ZH = 12.5` - `SPK_LIP = 2.0` = 10.5 |
| Lens-pocket floor | **0.7** (1.9 deep) | `FRONT_T = 2.6` - `POCKET_D = 1.9` |
| Boss top | **8.0** | `LFZ + MODULE_T` = `0.7 + 7.3` |
| View-area opening | **84.4 x 56.6**, offset **+2.875** in X | `OPEN_X`, `OPEN_Y`, `translate([2.875,0,0])` in `front()` |
| Status-LED centre | **15.9, 1.5** | `LED_POS` |

### Deviation from the parameter list: front boss pilots

`MODULE_T = 7.3` drops the front boss tops from `10.25` to **`6.1`**, so the old
hard-coded 7 mm pilot (`cz(PILOT, 7, 0, 0, B1-7+0.01)`, starting at `Z -0.89`) would
have **drilled 4 x Ø2.6 through-holes straight through the visible bezel face**. The
pilot is now `corners()cz(PILOT, B1-FRONT_T+0.01, 0, 0, FRONT_T)` — 3.5 mm deep,
exactly the boss height, starting at the inner face `Z 2.6`, so the bezel face stays
solid. The M3x20 screws still engage ~2.7 mm of pilot (head seat at `Z 23.4`, tip at
`Z 3.4`), which is enough for self-tapping PLA.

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
  solid at `Z 13.2 / 13.7 / 14.4` for `y = 0, ±6`; back left wall uncut (solid from
  model `Z 13.0` all the way to the rim at `26.4`); plug envelope `x -56 … -49`,
  `y ±6`, `Z 6 … 12` empty in both
  halves. There is **no 22 mm rectangle** anywhere — the old 22 x 8 mm notch and its
  `USB_W` / `USB_Z` / `USB_X` parameters are gone.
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
* **Speaker pocket (rear shell, rel `SPK_POS`), cone-down — 10.5 mm clear depth.**
  The speaker sits on the floor with its **cone facing the floor**; the pocket walls
  span `Z 11.5 … 24.0` (`BIZ-SPK_ZH … BIZ`, `SPK_ZH = 12.5`). Walls are 2.5 mm thick:
  a bottom wall plus two side walls per side, each side wall split by a **12 mm wire
  slot centred on the speaker**. The **two retainer lips sit at the open (front) end**
  of the pocket — `42 x 4.5`, `Z 11.5 … 13.5`, i.e. `BIZ-SPK_ZH … BIZ-SPK_ZH+SPK_LIP`
  — one on each long side (`y = ±9.75` rel, both overhanging **inward**), and **catch
  the speaker's back face**. They are part of the pocket walls, **not fused to the
  floor**: the band between the lips and the floor (`Z 13.5 … 24.0`) is completely
  clear — that is the **10.5 mm clear depth** measured with skeleton gauge A. Their
  inner edges are 15.0 mm apart against the 28.1 mm speaker, so each lip overhangs the
  speaker rim by ~6.5 mm per side; the 12 mm wire slots (rel `y = ±6`) stay uncovered.
  Because `SPK_ZH = 12.5` is larger than the back cavity depth (`BIZ - PART_Z = 11.0`),
  the walls and lips **protrude 1.5 mm past the seam plane** (`Z 11.5`) into the front
  bezel's cavity — still **3.5 mm clear of the PCB back face** (`Z 8.0`), so nothing
  collides when the case closes. Fit it by **tilting and snapping** it under the lips:
  drop the speaker in cone-down, then press it in so the lips snap over its back face.
  Tape the rim to the floor as well. The speaker lead exits through **either 12 mm
  side slot**.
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
  an outer recess (`Z 25.6 … 26.4`) and an inner recess (`Z 24.0 … 24.8`), both 0.8 mm
  deep, leave solid material only at `Z 24.8 … 25.6`. **LED light-shield tube 14x14/10x10
  from back floor to 0.2mm above PCB back; 0.8mm glow membrane.** The tube (`translate(LED_POS)`,
  outer `rrect(14,14,1, 8.2, BIZ+0.1)`, inner cut `rrect(10,10,1, 8.1, BIZ+0.2)`) runs
  `Z 8.2 … 24.1`, i.e. it starts 0.2 mm above the PCB back face (8.0), fuses 0.1 mm into
  the floor (`BIZ = 24.0`) and its 10 x 10 mm bore lines up exactly with the glow-window
  recesses so the light path is continuous. It replaces the old 14 x 14 ring that only
  ran `BIZ … BOZ-0.8`: the LED therefore glows through 0.8 mm of gray PLA — no lens, no
  glue — with no light leaking back into the tub. Probed: membrane = 0.800 mm, inner bore
  clear (10.00 x 10.00) from `Z 8.2` right up to the membrane, tube ring solid 14 x 14 /
  10 x 10 over its full height, tube fused to the floor (one solid from `Z 8.2` to the
  floor top `26.4`) and 0.100 mm clear of the battery recess (`X 22.9` vs `23.0`).
* **Front window offset +2.875 mm.** `front()` cuts `OPEN_X x OPEN_Y` = **84.4 x 56.6**
  with `translate([2.875, 0, 0])` — the view area is **off-centre by 2.875 mm in +X**
  inside the centred 1.9 mm lens pocket (`94.99 x 61.3`). Measured on the real module
  with skeleton gauge C: bezel left wall `8.175`, right wall `2.425`, top/bottom
  `2.200`. Probed: opening `X -39.325 … +45.075`, `Y -28.3 … +28.3`.
* **Front boss pilots are clamped to the boss** (`B1-FRONT_T = 3.5 mm`) so the bezel
  face stays closed — see the deviation note in "Measured stack-up".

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
| `front_bezel` | 15.54 |
| `back_tub` | 31.35 |
| `desk_stand` | 71.12 |
| `fit_test_coupon` | 1.99 |
| `hole_pattern_gauge` | 3.14 |

(`front_bezel` dropped from 16.11 and `back_tub` rose from 28.83 because `MODULE_T`
is now the measured 7.3 — the four front bosses are 4.15 mm shorter — and `GAP` grew
to 16.0, making the back tub 1 mm deeper. The USB-C move to `USB_ZC = 9.6` took
`0.1358 cm3` out of the front left wall instead of `0.0679 cm3` (the old straddling
cut only reached `Z 10.5 … 13` of the wall) and returned `0.0214 cm3` of tongue:
`15.5861 -> 15.5396 cm3` front, `29.7939 -> 29.8328 cm3` back. The new LED light-shield
tube (14 x 14 / 10 x 10, `Z 8.2 … 24.1`) adds `96.0 mm2 x 15.8 mm = 1.516 cm3` of ring
below the floor: `29.8328 -> 31.3489 cm3` back.)

If every file comes out at the same size (and the identical volume) the `-D part=`
override did not take effect and the assembly preview was exported instead of the
individual parts.

## Assembly

Hardware: 4x M3x20 socket/pan head screws TOTAL — one per corner. Each screw
retains the back cover and captures the PCB; there is no separate PCB screw set.

1. Seat the module: lay the ES3C40P into the front bezel so the touch lens sits
   in the 1.9 mm pocket; align the 4 PCB holes over the front bosses.
2. Speaker: cone **down**. The **retainer lips at the open end catch the speaker's back
   face (tilt/snap under); they are not floor-fused** — drop the speaker into the pocket
   (bottom wall + two side walls) cone-down, then press it in until the lips snap over
   its back face. Press its tape to the floor too and take the lead out through
   **either** of the 12 mm side wire slots nearest the 1.25 mm jack. The 20-hole grille
   is in the floor directly in front of the cone. Battery: tape + zip tie — lay the cell
   in the 30 x 20 mm bay at `+38, -14` (1 mm recess in the floor) and thread the zip tie
   through the **two Ø3.5 round holes** at `x = +30` and `x = +46` (no vertical slots).
3. Status LED: nothing to fit — it glows through the integrated 10 x 10 mm, 0.8 mm
   thick window in the back tub, channelled by the internal 14 x 14 / 10 x 10
   light-shield tube that starts 0.2 mm above the PCB back and fuses into the floor.
   Power the board via USB and check the glow before closing the case.
4. Close: lay the back tub on (tongue-and-groove self-aligns; back bosses stop
   0.2 mm above the PCB back). Drive the 4x M3x20 from the BACK: counterbore ->
   back boss Ø3.4 clearance -> PCB hole Ø3.2 -> front boss Ø2.6 pilot.
   Hand-tight + 1/4 turn; do not overtighten (self-tapping PLA).

## Thermal note

The charge IC reaches **62 °C** and PLA softens at about **55 °C**:

* Keep the 6 top long-wall slots and the 2 right short-wall slots unblocked. The
  bottom long wall is now solid (its 5 slots were removed with the LED cutout), so
  airflow is exhaust-only at the top plus the right side — check the temperature
  rather than relying on a bottom intake.
* Check the case temperature during the first charge cycle.
* If the back runs hot, print the back tub in **PETG** instead of PLA.
