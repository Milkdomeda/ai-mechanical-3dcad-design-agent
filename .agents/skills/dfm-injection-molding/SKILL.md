---
name: dfm-injection-molding
description: Design or review custom thermoplastic injection-molded parts. Use before CAD layout to choose mold opening direction, parting, release, wall construction, gates, ejection, and verification based on the resin grade, finish, and available tooling.
---

# Plastic Injection Molding Design for Manufacturing

## Plan the mold concept before CAD

1. Establish the part requirements, critical tolerances and fits, loads, quantity, material and resin grade, visible surfaces and texture, environmental demands, and tooling constraints. Record material, finish, process and tooling assumptions when the production source is unknown. Draw the nominal finished part. Apply mold sizing and shrink allowances only in a confirmed tooling model, using the toolmaker's grade and process data.
2. Compare credible opening directions and parting arrangements where they can change the layout. Assign critical surfaces to mold halves or moving cores. Plan which half retains the part, the order of opening, any secondary release, ejection, likely gates and vents, and permitted witness marks. Check the intended side-action or core travel before committing to transverse windows, deep ribs, clips, bosses and holes. Decide whether a change in feature geometry can simplify the mold while preserving function.
3. Set a nominal wall construction from resin-specific processing and part requirements. Plan draft by pull direction, depth, surface texture and assigned mold half. Define how the critical size is measured on a drafted feature. Plan ribs, cored bosses, transitions, and bearing lands as one section so the geometry can fill, cool, and release with continuous load paths.

## Prove release at overhanging features before CAD

Before building the part model, use a dimensioned section or a conservative projection to verify withdrawal at each tab, flange, ledge, or other feature under an adjacent drafted surface. Include the complete root, return, and blend. Assign the steel that forms each exposed surface and check its signed motion relative to the part through opening and ejection. A stepped parting line and valid draft angles still require a clear withdrawal path at their junction.

Record the limiting section, draft-driven change in footprint, and smallest release margin or blocking interval. Resolve any blocked or indeterminate path before committing to the layout. Change the parting, draft, or local geometry, or use a defined moving core with a checked direction and stroke. Use the [pre-CAD release method](references/tooling-and-verification.md#pre-cad-release-at-tabs-flanges-and-ledges) to document the decision and repeat the check after building the junction.

## Build the part around filling and release

- Start with the shell, then add draft, reinforcement, hardware features and local clearances around the planned tool. Place or orient features so they leave moldable walls, maintain core strength, and allow the mold to open and eject. Specify the tooling action and sequence for retained undercuts. Treat resin flex, inserts, special core movements and shutoffs as tooling decisions with stated conditions and evidence.
- After each Boolean affecting walls, reinforcement, hubs or openings, section the actual geometry through the middle, ends, and limiting regions. Check abrupt thickness changes, thick rib or boss roots, reentrant wedges where curved and flat regions meet, thin ligaments at cutouts, and thin tool steel between adjacent features. Construct a smooth or controlled transition that preserves wall distribution, draft, and functional datums. Recheck nearby surfaces for sink, distortion, and shifted fit risks after the change.
- Plan gate, ejection and parting effects on visible and functional faces. Identify likely flow splits, weld-line regions, thin flow restrictions, and asymmetric cooling risks. Identify features that require the molder to confirm gate, vent, ejector, cooling or shrink strategy.

## Confirm the handoff

Use [tooling and verification](references/tooling-and-verification.md) to check the nominal STEP against the planned tooling concept. Verify signed draft, release and side-action sequence, local thickness, critical mounting and fit surfaces, toolable inside geometry, and which features receive a surface mark. Record the grade, assumed tooling and open supplier checks. Keep unresolved critical tooling or material feasibility open before fabrication release. Verify projected flow, warpage, shrink and dimensional capability with the molder, validated simulation, or sampling as the application requires.
