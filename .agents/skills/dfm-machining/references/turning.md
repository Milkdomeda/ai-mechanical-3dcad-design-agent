# Turning and combined setups

- Set the rotational axis from the functional diameters, bearings and seals. Select stock and show the jaw or collet engagement, stickout, tool access, and the order in which ends, bores and shoulders are finished. Where coaxiality or runout is important, define which diameters can be completed in one location and how a transfer or second grip is located and inspected.
- Shape shoulders, grooves, bores, tapers, and thread runouts from real tool entry, nose radius, cutting width and usable reach. Check the boring-bar and holder envelope to the whole depth. Leave reliable access for setup and parting. For slender shafts, thin sleeves or deep bores, determine what support and tool stiffness the shop can provide, and how clamping or unloading can affect final geometry and size.
- Assign flats, slots, and radial or off-axis holes to available live tooling, indexed setups, or a separate milling operation. Carry the locating diameter, axial stop, clocking reference, and relevant finished allowance into the next setup. Check clashes against jaws and the intermediate blank. If space around a deep internal groove or cross hole is limited, confirm the cutter insertion and removal, remaining wall, and deburring access.
- On the same-revision export and drawing, verify the bearing and sealing surfaces, thread and groove details, form and runout, and the measurement access to internal diameters and shoulders. Confirm special tooling and setup capability before handoff.

With text-to-CAD, run a turning screen on the turned geometry. For combined parts, screen milled features with the milling setup as well. The turning result covers the geometry the checker reports. Workholding, real tool travel, off-axis capability and tolerances need separate evidence. [Protolabs turning guidelines](https://www.protolabs.com/services/cnc-machining/cnc-turning/design-guidelines/)

```sh
cad step dfm "$part_step" --process cnc --turning --material "$stock_material" --json
```
