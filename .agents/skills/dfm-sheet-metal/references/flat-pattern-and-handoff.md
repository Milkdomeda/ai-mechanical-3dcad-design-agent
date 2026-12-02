# Flat pattern and fabrication handoff

## Develop the blank

Use the supplier's bend table or a measured allowance for the same material, thickness, radius, tooling and forming angle. Identify the source and validity of any provisional constant K-factor. Maintain one bend rule per qualified process condition and apply an override to the affected bends where the process actually changes. Record the neutral-axis convention and bend angle reference so the flat pattern and shop drawing describe the same fold.

For a cylindrical bend using a K-factor model, the developed bend allowance is **BA = θ × (Ri + K × t)**, with rotation from flat θ in radians, inside radius Ri, thickness t and K as neutral-axis offset from the inside face divided by t. For a simple corner dimensioned to the outside virtual sharp, the outside setback is **OSSB = (Ri + t) × tan(θ / 2)** and the bend deduction is **BD = 2 × OSSB − BA**. Adding both outside leg lengths and subtracting BD is equivalent to adding the two straight tangent lengths and BA. Use the shop's convention for dimensions to tangents, outside sharp or bend line. For hems, offsets, compound forms or near-closed bends, derive the flat from the qualified tooling or empirical table. [Autodesk sheet-metal rule reference](https://help.autodesk.com/cloudhelp/ENU/Fusion-Sheet-Metal/files/SM-RULES-REF.htm)

Unfold or derive the flat from the same definition as the formed model. Confirm that the developed material stays connected as intended, that seams and reliefs survive both transformations, and that separate developed regions do not self-overlap. Compare selected overall lengths, hole centers, and relief-to-bend distances in the blank and formed states. If a vendor expects to develop the blank from the formed file, identify its role and compare the resulting flat at release.

## Check the deliverables

- Reopen each released folded model and drawing and verify the applicable thickness, inside radius, angle, bend direction, functional dimensions, corner clearance and assembly access. Tie any operation sequence and agreed deviations to that revision. Check angular tolerance accumulation where an assembly spans multiple bends. Identify the folded datums, first-article measurements and the tolerance of any post-form features.
- Reopen the flat DXF or other requested cut file. Verify units and 1:1 scale, closed outer and inner loops, no duplications, crossings or stray segments, and appropriate layer treatment for bend lines, engraving and cut geometry. Use separate tooling information if the shop expects a cut-only DXF. State the viewing face, bend up/down and angle convention, part and revision, material and thickness, and rolling or finish direction when required.
- Reconcile features assigned after forming across the exports. Put the final feature in the formed model, drawing, and specified operation. Include only an approved pre-form pilot in the flat cut layer when the sequence calls for one. Flag the operation if the supplier derives its blank from the formed STEP. Distinguish a pilot from a fastener's final mounting hole and carry its exact size, tolerance, edge condition and installation sequence.
- Identify tooling, finish, bend or weld witness marks where fit or appearance depends on them. Record what the shop must confirm, including any first-article or coupon needed to establish flat development and actual forming performance.

## Optional CAD screen

A text-to-CAD STEP check can support measurement of thickness, bends, feature distances and approximate developed size. Pass the known profile values. For a provisional exercise, record which values were assumed and review each finding against the forming plan.

```sh
cad step dfm "$part_step" --process sheet --material "$material_family" \
  --thickness "$thickness_mm" --bend-radius "$inside_radius_mm" \
  --k-factor "$k_factor" --json
```

Use a representative radius only when it applies to the whole model. For a mixed-radius design, verify limits and allowances by bend. Use the CAD screen alongside explicit checks of bend order, tool entry and extraction, operator or fixture access, real-tolerance fit, and hardware sequence. A provisional flat or geometry screen leaves physical capability, springback and supplier release unverified.
