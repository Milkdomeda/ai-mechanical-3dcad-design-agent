# Milling and holemaking

## Derive the shape from a viable setup

| Concern | Decide during design | Evidence at the critical region |
| --- | --- | --- |
| Stock and workholding | Select blank and approach faces. Reserve clamp pads, jaw engagement, locator access, sacrificial stock or a holding tab if needed. Schedule datum creation and part flips. | Sketch setup datums, fixture, intermediate stock and clamp locations. Identify the final operation that removes sacrificial material. |
| Pockets and internal edges | Size plan-view corners for a reachable rotary cutter. Check the floor-to-wall edge independently against the actual cutter end or finishing path. Choose pocket depth, narrow passages and radii from the cutter, neck and holder that can reach the entire cut. | Section along the tool axis. Check the deepest or narrowest path, sweep the full tool envelope, and confirm end radius and usable reach. An internal chamfer needs its own cutter approach and protected neighboring faces. |
| Holemaking and threads | Plan a stable entry, exit or blind-bottom clearance, aligned pilot and finish operations, and chip escape. Keep mating engagement and the callout for full effective thread length distinct from total drilled depth and tool runout. Choose reaming or boring where fit requires a finish operation. | Check entry and exit, point depth, shoulders, cutter travel and clearance. Inspect holes meeting another opening or free edge for interrupted cutting, target wall and trapped burrs. Verify gauging access and drawing callouts. |
| Thin walls and intersecting features | Leave temporary support or finish slender walls late. Consider cutting direction, workpiece and tool stiffness, release from clamping, and the effects of finish. Use a changed setup, wider opening or relief when it protects the functional load path. | Measure the minimum ligament and check its extent at the junction and tolerance extremes. Confirm a credible workholding and inspection sequence. |
| Hidden features and finishing | Assign internal grooves, back chamfers, undercuts and inaccessible corners to an actual cutter or a qualified secondary process. Group compatible edge breaks and eliminate needless setups. | Show entry and withdrawal path, holder clearance, accessibility for chip removal and deburring, and stock remaining before each operation. |

For a thread near a free edge or neighboring bore, combine the largest required thread envelope, hole location limits, and adjacent wall or bore limits in the same worst-case section. Include the axial envelopes of the blind drill point, tap lead and thread runout. Check the remaining ligament at the narrowest location through the operation and in the finished part.

## Optional CAD screen

With text-to-CAD, screen an isolated STEP in the context of the planned machine. Supply the axes, end-mill diameters and stock dimensions where confirmed. The example variables represent shop inputs in millimetres and the material accepted by the checker.

```sh
cad step dfm "$part_step" --process cnc --material "$stock_material" \
  --axes "$machine_axes" --tools "$mill_diameters" --stock "$stock_size" --json
```

Check coverage and assumptions in the result. Use the actual cutting and holder assembly for collision verification. Use the planned fixture, material-specific capability, and inspection method for shop acceptance. [Protolabs CNC design guidance](https://www.protolabs.com/resources/design-for-machining-toolkit/) · [Protolabs milling guidelines](https://www.protolabs.com/services/cnc-machining/cnc-milling/design-guidelines/) · [Sandvik tool, fixture and vibration guidance](https://www.sandvik.coromant.com/en-us/knowledge/milling/pages/vibration.aspx)
