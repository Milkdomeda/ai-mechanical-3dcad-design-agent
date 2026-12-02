# Project-owned agent skills

The AI Mechanical 3DCAD Design Agent project maintains these workflow skills:

- `mechanical-design`
- `freecad-standard-parts`
- `freecad-model-validation`
- `mechanical-fea`

The installed wheel bundles `mechanical-fea`; export it to a new project skill
directory with `mechanical-design analysis skill --destination <directory>`.

Mechanical DFM is distributed in this repository as five sibling skill
directories:

- [`mechanical-dfm`](mechanical-dfm/SKILL.md)
- [`dfm-fff`](dfm-fff/SKILL.md)
- [`dfm-machining`](dfm-machining/SKILL.md)
- [`dfm-injection-molding`](dfm-injection-molding/SKILL.md)
- [`dfm-sheet-metal`](dfm-sheet-metal/SKILL.md)

Start with the coordinator for a new custom part or a change to its manufacturing
route. Keep the five directories together when copying the bundle. See
[Mechanical DFM v0.5.0 file hashes](mechanical-dfm.lock.json).

External optional workflows such as Superpowers brainstorming are documented
separately.
