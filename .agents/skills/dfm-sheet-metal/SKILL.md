---
name: dfm-sheet-metal
description: Design or review custom parts fabricated from sheet stock by cutting, punching, bending, or forming. Use before CAD layout to derive folded geometry and the flat blank from the material, forming route, tooling, bend sequence, secondary operations, and inspection.
---

# Sheet Metal Design for Manufacturing

## Plan the route before CAD

1. Establish the functional datums, fit, loads, permitted seams, finish and protected faces, quantity, and known shop capability. Record alloy or grade, temper or condition, nominal thickness and variation, and rolling direction where it affects bendability or finish. Use supplier or tool data for the chosen material and thickness. Keep any unconfirmed settings provisional.
2. Select how to make the blank and form it. Compare laser, waterjet, punching, and production blanking where the choice changes the feature geometry. Compare press-brake or panel bending with rolling, stamping, or drawing where the required shape warrants it. Develop ordinary cut-and-bend parts using [cutting and forming](references/cutting-and-forming.md). For drawn or stamped features, derive the construction from the forming supplier's die concept, material formability, thinning, extraction, trim and dimensional requirements.
3. Set the bent profile and cutouts from the selected tooling. Establish the inside radius, bend zone and length convention, supported flange, relief shape, critical hole clearances, and finished dimensions before choosing the layout. Decide which features belong in the flat blank and which require machining, forming, or hardware installation before or after particular bends.
4. For obstructed or multi-bend parts, sketch the critical intermediate sections and plan the bend order before the first part model. For each close bend, show the location datum or backgauge, supported material, tool profile, and how the blank enters, bends through overtravel, and leaves the tooling. Include existing flanges, hems, both tool halves, and installed hardware. Record a measured or conservatively bounded clearance at the limiting station. Resolve a blocked or indeterminate operation with a different sequence, geometry, tool, or explicitly planned secondary route.

## Build folded geometry and its blank together

- Use a common thickness and bend definition for the folded part and flat pattern. In a constant-thickness simple bend, use concentric inside and outside surfaces with outside radius equal to inside radius plus thickness. Use a seam or rip where material must separate to flatten. Use the selected shop's bend table or a documented provisional allowance. See [flat pattern and handoff](references/flat-pattern-and-handoff.md).
- After a Boolean or bend edit affecting a root, return, relief, or opening, section the actual result at both ends and at the limiting station. Check for material through reliefs, overlapping flanges, acute slivers, lost ligaments, unexpected thickness, distorted critical cutouts, and newly blocked operations. Recheck the sequence when the clearance or location datum changes.
- Derive rigidity from the load path, flange and return geometry, available formed reinforcement, and assembly supports. Verify clearance, edge condition and coating where the design uses ribs, hems, or joints. With unknown loads or allowable deflection, document the design assumption and physical evidence needed.

## Verify the fabrication handoff

Check the exact folded export and its developed outline together. Reconcile part identity, thickness, bend direction, angle and radius, reliefs, critical dimensions and tolerances. Tie findings and open supplier checks to that revision. Include the formed model, flat cut geometry, and bend and hardware information when needed for the specified route. Keep fabrication release pending while a critical cutting, bending, finish, or inspection condition is unresolved.
