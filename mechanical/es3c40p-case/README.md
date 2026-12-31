# ES3C40P Desk Clock Case

Parametric OpenSCAD enclosure for the **ES3C40P 4.0" landscape display** on the
ChronoLink / WifiClock v4 mainboard (PCB 112.21 x 61.04 mm, 1.6 mm thick).
Two-piece shell held together by 4 screws through the PCB, a snap-in LED window
module, and a wedge desk stand.

## Files

| File | Purpose |
|------|---------|
| `es3c40p_case.scad` | Parametric model. `part` selects the piece: `front`, `back`, `led`, `stand`, `coupon`, `gauge`, `skeleton` (or anything else = assembly preview with PCB block). |
| `render_stl.ps1` | Batch-exports all 7 STLs into `stl/` with OpenSCAD 2021.01 (binary STL). |
| `stl/front_bezel.stl` | Front shell: display window, lens pocket, 12 x 5 mm rounded USB-C port on the **left short edge** (centred on `Y = 0`, straddles the seam), 4 screw bosses. |
| `stl/back_tub.stl` | Rear shell: speaker pocket (bottom wall, 2 x 2 side walls split by 12 mm wire slots, two retainer lips at the open end), 20-hole cone grille, battery bay (1 mm recess + 2 x Ø3.5 zip-tie holes), cooling vent slots (5 bottom long wall, 6 top long wall, 2 right short wall), LED cutout, 4 screw bosses. |
| `stl/led_window_module.stl` | 12 mm status-LED window plate with light tunnel; snaps into the back shell. |
| `stl/desk_stand.stl` | Wedge stand, 15 deg viewing angle. |
| `stl/fit_test_coupon.stl` | Small coupon that reproduces the lens pocket depth, boss pilot, screw clearance and counterbore. |
| `stl/hole_pattern_gauge.stl` | 4-pin hole-pattern gauge: PCB outline plate with Ø3.1 x 4 pins at the mounting-hole centres (`HOLE_DX` x `HOLE_DY`). |
| `stl/skeleton_fit_gauges.stl` | Skeleton fit gauges, one flat plate, 3 separate shells: **A** speaker depth box, **B** lens-pocket / boss stack gauge, **C** window ring on its own at `+Y 90` (see below). |

## Hardware

* **4x M3x20 screws** — inserted from the back: they pass through the **back bosses**,
  through the **PCB mounting holes**, and thread into the **front bosses**
  (self-tapping into the Ø2.6 mm pilots; Ø3.4 mm clearance in the back bosses with
  Ø6.2 x 3 mm counterbores so the screw heads sit flush).
* Boss pattern: `HOLE_DX = 104.21`, `HOLE_DY = 53.04` (i.e. 4 mm in from each PCB edge).
* Nothing else is needed: the PCB is clamped between the two shells, the LED module
  slides into the back shell, and the stand is a friction fit.

## Print settings

* **0.2 mm layers, 3 perimeters, 15% grid infill, no supports** (all parts are
  designed to print without them).
* **Front + LED module: white PLA.**
* **Back + stand: gray PLA.**
* **Print `fit_test_coupon` AND `hole_pattern_gauge` first.** The PCB must drop
  onto all 4 gauge pins and its outline must match the gauge plate. If a pin
  misses, do not guess — measure the actual hole centre-to-centre spans and
  report. Test-fit the coupon against the real display module and an M3 screw
  before committing to the ~4 h full print.
* **`skeleton_fit_gauges` (one flat plate, ~10 min) checks the stack-up** before the
  full print: speaker depth 10.5, lens-pocket floor 0.7 / boss top 8.0, and the
  84.4 x 56.6 view-area opening at +2.875 (see below).

## VERIFY before the full print

Measure against the real parts and update these parameters in `es3c40p_case.scad`:

| Parameter | Current value | Check |
|-----------|---------------|-------|
| `MODULE_T` | `11.45` | Lens front to PCB back face, worst case. If the coupon shows a gap, set `6.0` and re-check the stack-up. |
| `LED_POS` | `[13.9, -4.5]` | Status-LED position on the PCB vs. the back-shell cutout. |
| USB-C port position | left short edge, centred on `Y = 0`, `Z 10.5 … 15.5` | `usb()` sits on the **left short wall** (`x = -OW/2`), `12 mm` along `Y` x `5 mm` along `Z`, `r 2.0` corners, cut through **both** rims so the connector sits in the seam. Confirm the socket lines up with this edge. |
| `BTN_Y` | `[-10, 10]` (`BTN_X = 52`, `BTN_D = 2.5`) | Tactile-button Y offsets and Ø (front bezel holes). |
| Mounting-hole pattern | `HOLE_DX = 104.21`, `HOLE_DY = 53.04` | Measure the 4 PCB hole centres; they must be 4 mm from each edge. |

`SPK_POS` / `SPK` (speaker pocket), `SPK_ZH` (pocket wall height) and `SPK_LIP`
(height of the two open-end retainer lips) are worth a quick caliper check too, as
are `PCB_W` / `PCB_H`.

`BTN_EN=false`: the front button pinholes are disabled, because the BOOT/RESET buttons
face the rear — service the board via USB auto-reset or by opening the case. The
`BTN_*` parameters stay in the model, so setting the flag to `true` brings the
pinholes back. `BATT_EN=true` enables the battery bay (see below).

## Skeleton fit gauges (depth/stack/window)

`skeleton_fit_gauges.stl` (`part="skeleton"`) is **one flat plate** — no supports, no
assembly — that pins down the three stack-up numbers the full case depends on. All
three gauges sit on `Z = 0` (max height 12.9 mm) and are **three separate shells**
(A, B, C), plate footprint `190.5 x 137 mm` (fits a 250 x 210 bed):

| Gauge | Position | What it measures | Target |
|-------|----------|------------------|--------|
| **A — speaker depth box** | `X -83 … -37` | Open box: outer `46 x 33 x 12.9`, internal pocket `40.6 x 28.1`, floor `2.4` | **Internal depth 10.5** (`12.9 - 2.4`). The real speaker must drop into the 40.6 x 28.1 pocket and sit **flush or just below** the top rim. |
| **B — lens-pocket / boss stack gauge** | `X -18 … 18` | `36 x 22 x 2.6` plate with the `16 x 12` lens pocket cut to a **0.7 floor** (1.9 deep), plus a Ø7 boss whose **top is at 8.0** with a Ø2.6 pilot | Lens pocket floor **0.7**, boss top **8.0** (`0.7 + 7.3`). Check the ES3C40P lens drops 1.9 mm into the pocket and the boss reaches the module's back face. |
| **C — window ring (separate)** | `X 12.5 … 107.5`, `Y 59.5 … 120.5` | `95 x 61 x 2` ring (lens-OD outline) with the view-area opening `84.4 x 56.6` **offset +2.875 in X** | Opening **84.4 x 56.6**, offset **+2.875** from the ring centre (left wall 8.175, right wall 2.425, top/bottom 2.2). Lay the module on it and confirm the active area is centred in the frame. |

Notes: the **ring C is a separate part** — it sits at `+Y 90` (wrapper
`translate([60,90,0])`), so its lower edge is at `Y = 59.5`, clear of gauge B
(`Y ≤ 11`) and outside the module envelope when the module is seated on B; A, B and
C print as three independent shells. Gauge B's Ø2.6 pilot cuts through the Ø7 boss
from `Z 3.25` up, so the boss reads as a ring in section.

## Case features (final v3)

* **USB-C = 12 x 5 mm rounded port on the LEFT short edge**, centred on `Y = 0`
  (symmetric: `33.22 mm` = `OH/2` from each outer end, ~`27 mm` of straight edge to
  each end) and **straddling the seam** at `Z 13`. `usb()` is
  `translate([-OW/2,0,13]) rotate([0,90,0]) rrect(5, 12, 2.0, -4, 4)` — 12 mm along
  `Y`, 5 mm along `Z` (`Z 10.5 … 15.5`), `2 mm` corner radii, extruded ±4 mm about the
  left wall plane `x = -OW/2`. It is cut through the front rim **and** its tongue
  (`usb()` sits in the *outer* `difference()` of `front()`), and through the matching
  back rim, so the connector is not pinched by either half when the case closes.
  There is **no 22 mm rectangle** anywhere — the old 22 x 8 mm notch and its
  `USB_W` / `USB_Z` / `USB_X` parameters are gone.
* **Bottom + right openings are cooling vents, not ports.** The **bottom long wall**
  has **no USB opening** at all — only its 5 vent slots (`8 x 8`, `vx = -45, -33,
  -21, 5, 15`, `Z 15 … 17.2`) in the back tub. The **top long wall** carries 6 more
  (`vx = -40, -25, -10, 5, 20, 35`, `Z 19 … 21.2`) and the **right short wall** 2
  (`8 x 6` at `vy = -18, -10`, `Z 17 … 19.2`). The left short wall carries only the
  USB-C port.
* **No microSD cutout.** The microSD slot is unused on this build, so it is gone from
  the model entirely — the `sd()` module, its calls (`front()` and `back()`) and the
  `SD_Y` / `SD_W` / `SD_Z` / `SD_EN` parameters were deleted. Both shells are solid
  on the short (`±x`) walls and the rim there is uninterrupted.
* **Speaker pocket (rear shell, rel `SPK_POS`), cone-down.** The speaker sits on the
  floor with its **cone facing the floor** (`Z 15.6 … 24.6`, i.e. `BIZ-SPK_ZH …
  BIZ`). Pocket walls are 2.5 mm thick: a bottom wall plus two side walls per side,
  each side wall split by a **12 mm wire slot centred on the speaker**. The **two
  retainer lips sit at the open (back) end** of the pocket — `42 x 4.5`, `Z 15.6 …
  17.6`, i.e. `BIZ-SPK_ZH … BIZ-SPK_ZH+SPK_LIP` — one on each long side (`y = ±9.75`
  rel, both overhanging **inward**), and **catch the speaker's back face**. They are
  part of the pocket walls, **not fused to the floor**: the floor-end band
  (`Z 22.6 … 24.6`, `BIZ-SPK_LIP … BIZ`) is completely clear. Their inner edges are
  15.0 mm apart against the 28.1 mm speaker, so each lip overhangs the speaker rim by
  ~6.5 mm per side (more back grip); the 12 mm wire slots (rel `y = ±6`) stay uncovered.
  Fit it by **tilting and snapping** it under the lips: drop the
  speaker in cone-down, then press it in so the lips snap over its back face. Tape
  the rim to the floor as well. The speaker lead exits through **either 12 mm side
  slot**.
* **Grille in front of the cone.** 20 x Ø3 mm holes (`gx = -16…16` step 8,
  `gy = -10, -3, 3, 10`) through the 2.4 mm floor, directly in front of the cone —
  not over the tape-sealed rim.
* **Battery bay — enabled (`BATT_EN=true`).** A `30 x 20 x 1 mm` recess in the floor
  at `+38, -14` (cut 1 mm into the floor from the inner face at `BIZ`) plus **two
  Ø3.5 mm round zip-tie holes** through the floor at `x = +30` and `x = +46`
  (`y = -14`). There are **no vertical strap slots**: the cell is held by its own
  tape plus a zip tie threaded through the two round holes.

## Rendering the STLs

Run from this folder (Windows PowerShell 5.1):

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\render_stl.ps1
```

The script wipes `stl\*.stl`, renders the 7 parts with `--export-format binstl`
(OpenSCAD 2021.01 defaults to ASCII STL) and aborts if any render fails.
`render_stl.ps1` requires Windows PowerShell 5.1 (the -D quoting workaround is
5.1-specific; PS 7.3+ needs a different passing mode).

Expected mesh volumes (sanity check after rendering, +/-2%):

| Part | Volume (cm3) |
|------|--------------|
| `front_bezel` | 16.11 |
| `back_tub` | 28.83 |
| `led_window_module` | 0.98 |
| `desk_stand` | 71.12 |
| `fit_test_coupon` | 1.99 |
| `hole_pattern_gauge` | 3.14 |
| `skeleton_fit_gauges` | 11.55 |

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
3. LED window module: power the board via USB, slide the module into its 12.2 mm
   hole, position over the brightest spot, dab glue on the flange.
4. Close: lay the back tub on (tongue-and-groove self-aligns; back bosses stop
   0.2 mm above the PCB back). Drive the 4x M3x20 from the BACK: counterbore ->
   back boss Ø3.4 clearance -> PCB hole Ø3.2 -> front boss Ø2.6 pilot.
   Hand-tight + 1/4 turn; do not overtighten (self-tapping PLA).

## Thermal note

The charge IC reaches **62 °C** and PLA softens at about **55 °C**:

* Keep the bottom intake slots and the top exhaust slots unblocked.
* Check the case temperature during the first charge cycle.
* If the back runs hot, print the back tub in **PETG** instead of PLA.
