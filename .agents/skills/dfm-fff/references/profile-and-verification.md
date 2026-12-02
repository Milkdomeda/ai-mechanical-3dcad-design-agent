# FFF profile and verification

| Concern | Derive before CAD | Verify at critical geometry |
| --- | --- | --- |
| Walls and local ligaments | Required function and load path, expected bead widths from profile, outline strategy, tolerance allowance | Minimum section around the complete root or opening, expected walls in the sliced view, and continuity through the transition |
| Cross-layer loading | Orientation choices, load directions, seam effects, any material or test data | Orientation used, joint root shape, and physical qualification where strength or preload matters |
| Roofs, overhangs, and support | Acceptable overhang or bridge geometry using known profile capability, tool access for cleanup, acceptable support contact | Critical layers immediately under and through the roof, bridge anchors, accessible support release and clear hardware path |
| Holes, slots, and fit surfaces | Axis orientation, intentional clearance, dimensional calibration, finish or reaming allowance where needed | CAD geometry and hardware or tool sweep, sliced shape, and first-article or coupon dimensions as required |
| First layers and overall build | Bed contact, build envelope, support strategy, and bottom-edge allowances for mating surfaces | Fits the actual build volume, mating envelope remains acceptable, and print starts and ends predictably |

Record each orientation before redesigning the shape. For each credible option, list likely bed contact, layer loading, bore and seating quality, support burden and removal, hardware access, and the changes required to make that orientation viable. Slice the same starting geometry in each orientation when possible. Identify which observations came from that baseline, which come from the final geometry, and which rely on an assumed profile.

For a fused junction, section through each end and through changes in shape or load along the span. Examine the actual edge formed by the join and the adjacent thickness. Where a smooth join matters, compare tangents or local profiles across both transitions. Check for wedges or slivers created by nearby cuts and record affected sections with a location, measurement or image, and disposition. A supported taper can be appropriate when its ends remain free of harmful notches and its load path and printing consequences are acceptable.

For hardware insertion, specify the assembly stage, moving solid, fixed neighbors, outside pose, seated pose, and any rotations or shifts. Verify with swept clearance or sufficiently resolved motion samples and review the intervals near minimum clearance, final seating and anti-rotation, and realistic tool access. Record numerical CAD clearance separately from physical assembly clearance.

For post-print sizing, plan the printed pilot and finished dimension separately. Verify stock allowance, tool entry and exit, workholding, remaining walls and bearing lands, and the finished fit. Set the sequence relative to hardware installation.

For a CAD screen with text-to-CAD, orient an isolated STEP as it will be built. Run `cad step dfm PART.step --process printing --technology fdm --material MATERIAL --nozzle NOZZLE_MM --layer-height HEIGHT_MM --json` with the known profile inputs and retain its output and exit status. Include the chosen build volume or capability options when documented. Check the tool's coverage and assumptions. Use an explicit CAD section or measurement for an important feature the checker does not measure. Inspect the slice of the actual export to establish extrusion paths. Report unverified geometry or profile assumptions independently from a check's status.

*Sources.* Prusa explains how orientation, perimeter width, wall thickness, support, and fit affect FFF, and describes the variable-width perimeter generator. PETG behavior depends on the profile and print setup. [Prusa FFF design guide](https://help.prusa3d.com/article/modeling-with-3d-printing-in-mind_164135) · [Prusa Arachne perimeter generator](https://help.prusa3d.com/article/arachne-perimeter-generator_352769) · [Prusa PETG guide](https://help.prusa3d.com/article/petg_2059)
