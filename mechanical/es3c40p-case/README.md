# ES3C40P Desk Clock Case

Parametric OpenSCAD enclosure for the **ES3C40P 4.0" landscape display** on the
ChronoLink / WifiClock v4 mainboard (PCB 112.21 x 61.04 mm, 1.6 mm thick).
Two-piece shell held together by 4 screws through the PCB, a snap-in LED window
module, and a wedge desk stand.

## Files

| File | Purpose |
|------|---------|
| `es3c40p_case.scad` | Parametric model. `part` selects the piece: `front`, `back`, `led`, `stand`, `coupon` (or anything else = assembly preview with PCB block). |
| `render_stl.ps1` | Batch-exports all 5 STLs into `stl/` with OpenSCAD 2021.01 (binary STL). |
| `stl/front_bezel.stl` | Front shell: display window, lens pocket, 22 mm USB rim notch (straddles the seam), 4 screw bosses. |
| `stl/back_tub.stl` | Rear shell: 4-wall speaker pocket (top retainer lip, 2 x 12 mm side wire slots), 20-hole cone grille, battery bay + 2 strap slots, vent slots, LED cutout, 4 screw bosses. |
| `stl/led_window_module.stl` | 12 mm status-LED window plate with light tunnel; snaps into the back shell. |
| `stl/desk_stand.stl` | Wedge stand, 15 deg viewing angle. |
| `stl/fit_test_coupon.stl` | Small coupon that reproduces the lens pocket depth, boss pilot, screw clearance and counterbore. |
| `stl/hole_pattern_gauge.stl` | 4-pin hole-pattern gauge: PCB outline plate with Ø3.1 x 4 pins at the mounting-hole centres (`HOLE_DX` x `HOLE_DY`). |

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

## VERIFY before the full print

Measure against the real parts and update these parameters in `es3c40p_case.scad`:

| Parameter | Current value | Check |
|-----------|---------------|-------|
| `MODULE_T` | `11.45` | Lens front to PCB back face, worst case. If the coupon shows a gap, set `6.0` and re-check the stack-up. |
| `LED_POS` | `[13.9, -4.5]` | Status-LED position on the PCB vs. the back-shell cutout. |
| `USB_X` | `35` (`USB_W = 22`, `USB_Z = [8.5, 17.5]`) | USB-C connector X position and height off the PCB. The 22 mm notch is cut through **both** rims, so the connector sits in the seam. |
| `SD_Y` | `0` (`SD_W = 16`, `SD_Z = [9, 15]`) | microSD slot Y position and height (unused: `SD_EN = false`). |
| `BTN_Y` | `[-10, 10]` (`BTN_X = 52`, `BTN_D = 2.5`) | Tactile-button Y offsets and Ø (front bezel holes). |
| Mounting-hole pattern | `HOLE_DX = 104.21`, `HOLE_DY = 53.04` | Measure the 4 PCB hole centres; they must be 4 mm from each edge. |

`SPK_POS` / `SPK` (speaker pocket), `SPK_ZH` / `SPK_LIP` (pocket wall and retainer
lip heights) and `BATT_POS` / `BATT` (battery bay) are worth a quick caliper check
too, as are `PCB_W` / `PCB_H`.

`SD_EN=false` and `BTN_EN=false`: the microSD cutout and the front button pinholes are
disabled — the MicroSD is unused on this build, and the BOOT/RESET buttons face the
rear. Service the board via USB auto-reset or by opening the case. The `SD_*` and
`BTN_*` parameters stay in the model, so setting either flag to `true` brings the
cutout back (in **both** shells for the SD).

## Case features (final v3)

* **USB straddles the seam.** The 22 mm x 9 mm notch (`USB_W` x `USB_Z`) is cut
  through the front rim **and** its tongue (`usb()` sits in the *outer* `difference()`
  of `front()`), and through the matching back rim, so the connector is not pinched
  by either half when the case closes.
* **No microSD cutout.** `SD_EN=false` — the SD slot is unused, so both shells are
  solid there and the short (`±x`) walls are uninterrupted.
* **Speaker pocket (rear shell, rel `SPK_POS`), cone-down.** The speaker drops into
  the pocket with its **cone facing the floor** (`Z 15.6 … 24.6`, i.e. `BIZ-SPK_ZH …
  BIZ`). Walls are 2.5 mm thick: a bottom wall, two side walls per side split by a
  **12 mm wire slot centred on the speaker**, and a **top retainer lip**
  (`42 x 4.5`, `Z 15.6 … 17.6`) that overhangs the speaker top edge by 2 mm — the
  speaker slides in from the rim side and **under the lip**, which stops it lifting.
  The speaker lead exits through **either 12 mm side slot**.
* **Grille in front of the cone.** 20 x Ø3 mm holes (`gx = -16…16` step 8,
  `gy = -10, -3, 3, 10`) through the 2.4 mm floor, directly in front of the cone —
  not over the tape-sealed rim.
* **Battery bay (`BATT_EN=true`).** `30 x 20 x 1 mm` recess in the floor at
  `BATT_POS = [+38, -14]` (cut into the floor from the inner face at `BIZ`), plus two
  `3 x 24 mm` **strap slots** through the floor at `x = +30` and `x = +46` for a hook
  and loop / cable-tie strap.

## Rendering the STLs

Run from this folder (Windows PowerShell 5.1):

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\render_stl.ps1
```

The script wipes `stl\*.stl`, renders the 6 parts with `--export-format binstl`
(OpenSCAD 2021.01 defaults to ASCII STL) and aborts if any render fails.
`render_stl.ps1` requires Windows PowerShell 5.1 (the -D quoting workaround is
5.1-specific; PS 7.3+ needs a different passing mode).

Expected mesh volumes (sanity check after rendering, +/-2%):

| Part | Volume (cm3) |
|------|--------------|
| `front_bezel` | 15.92 |
| `back_tub` | 28.14 |
| `led_window_module` | 0.98 |
| `desk_stand` | 71.12 |
| `fit_test_coupon` | 1.99 |
| `hole_pattern_gauge` | 3.14 |

If every file comes out at the same size (and the identical volume) the `-D part=`
override did not take effect and the assembly preview was exported instead of the
individual parts.

## Assembly

Hardware: 4x M3x20 socket/pan head screws TOTAL — one per corner. Each screw
retains the back cover and captures the PCB; there is no separate PCB screw set.

1. Seat the module: lay the ES3C40P into the front bezel so the touch lens sits
   in the 1.9 mm pocket; align the 4 PCB holes over the front bosses.
2. Speaker: cone **down** onto the floor, top edge first **under the 2 mm retainer
   lip**, then drop it into the 4-wall pocket (bottom wall + two side walls). Press its
   tape to the floor (primary retention) and take the lead out through **either** of the
   12 mm side wire slots nearest the 1.25 mm jack. The 20-hole grille is in the floor
   directly in front of the cone. Battery (if fitted): lay it in the 30 x 20 mm bay at
   `+38, -14` and strap it through the two `3 x 24 mm` floor slots.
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
