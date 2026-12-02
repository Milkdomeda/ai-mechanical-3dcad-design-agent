# Injection mold concept and verification

| Decision | Check the resulting part geometry |
| --- | --- |
| Opening direction and parting | Assign each surface to a mold element. Check signed draft relative to that element, including both sides of deep ribs, hole walls, and texture. Verify where the parting line, shutoff margins and flash risk meet appearance or sealing surfaces. |
| Release and ejection | Walk through open, retract, release and eject in the correct order. Check side-action motion, stroke, adjacent tool steel and clearance. Assess whether evidence supports flex stripping of an undercut and the expected ejection strain for the actual resin and geometry. Lay out ejector lands that can carry the load without damaging critical surfaces. |
| Walls, bosses and ribs | Measure nominal and worst-case wall sections. Check thickness through both sides of blended transitions, corners, crossing ribs and boss roots. Use coring, thinner reinforcement or a gradual transition where appropriate to the resin and the load path. Check the opposite appearance surface, mating datum and tool-steel thickness. |
| Gates, vents, flow and cooling | Develop a provisional gate and ejection layout, then note flow splits, likely weld lines and traps, and uneven thermal mass. Keep witness marks clear of protected surfaces. Confirm flow, packing, pressure and distortion with the molder when they influence acceptance. Treat a proposed layout as provisional until that review. |
| Fit and finished condition | Resolve the functional dimension on drafted faces and keep resin grade, finish, shrink direction and tolerance assumptions traceable. Use the final model and a suitable inspection method for the nominal part. Confirm dimensional capability with the toolmaker and samples where applicable. |

Where a straight-pull option relies on a shutoff, confirm its signed draft, minimum contact width and adjacent tool-steel thickness with the selected toolmaker. Check the remaining plastic ligament independently. For a sealing face, carry the applicable flatness or profile limit and the specified support or clamping condition into mold-trial inspection. Check flash and witness marks against the sealing requirement. [Protolabs shutoff guidance](https://www.protolabs.com/resources/design-tips/incorporating-shut-offs-in-injection-molding-design/)

## Pre-CAD release at tabs, flanges, and ledges

1. Sketch sections parallel to the proposed withdrawal direction and project the profiles normal to that direction. Draw the local parting and assign steel for the feature top, underside, root, and neighboring wall. Record each element's motion relative to the part, including after the part transfers or during ejection.
2. Put the feature top and the base and far end of the wall on the same datum. Carry draft through the full wall height and around corner radii. For a planar wall the edge moves laterally by the height difference multiplied by the tangent of the signed draft angle. Use the full exposed tab or flange footprint, including return edges and blends. Check the root through both flanks, any critical curved-corner sector, and the closest approach or overlap. Use a bounding envelope when it proves clearance over the whole feature.
3. At an overlap in the projection, trace the section parallel to the pull. A gap of mold steel with plastic on both axial sides cannot be withdrawn through that line by either opposing rigid straight pull. This is an undercut even if the wall and tab release individually. Where projections overlap at an integral merge or intended shutoff, check the actual exposed boundary and show how the assigned steel clears. For a moving core, check its swept envelope until clear against the part and other steel in the opening sequence.
4. Record the worst location, dimensions, signed clearance or blocking interval, and chosen resolution before the first model. Include the effect of plausible dimensional variation and reserve a clearance appropriate to the process. If clearance depends on a close shutoff or a special tool, keep supplier confirmation open and show a credible concept first. A change of split, a draft away from the obstructing region, a reshaped root, and a justified separate action are possible responses. Preserve the functional interface and load path.
5. Repeat the limiting sections immediately after joining the features, including actual fillets and corner profiles, and on the final export. Use a geometric withdrawal screen as supporting evidence. An overall pass or a clear fastener-access path does not establish mold release at the root.

## Optional CAD screen

With text-to-CAD, screen an isolated nominal STEP with the planned pull direction and material. Add the known cavity count if it is relevant. Inspect draft and undercut locations against the actual parting and tooling plan. Use section checks for small features that the screen may miss. Use supplier guidance for draft, wall, and material limits. [Protolabs moldability toolkit](https://www.protolabs.com/resources/design-for-moldability-toolkit/) · [BASF engineering thermoplastics molding guide](https://download.basf.com/p1/8a8082587fd4b608017fd6631d5a24b1/en/Injection-Molding_Problems_in_Engineering_Thermoplastics_-_Causes_and_Solutions_Brochure_English.pdf?view=)

```sh
cad step dfm "$part_step" --process molding --pull "$mold_pull" --material "$resin_material" --json
```

Judge textured draft, shutoffs, insert molding, special cores, ejection force, shrink and process capability with documented manufacturing evidence. Treat a geometric draft or wall report as evidence for its modeled conditions. Use a qualified analysis or the mold trial to establish filling, warpage, process yield and dimensional capability.
