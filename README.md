# Free Smoke VFX for Godot 4 (from PYROLUX)

![Free Smoke VFX for Godot 4 (from PYROLUX)](media/lite_smoke.gif)

*Part of the [Free Godot 4 VFX](https://github.com/kai777123/godot-4-free-vfx) collection, MIT licensed.*

<!-- vfxpack:rate -->
If this free pack saved you time, a quick rating on itch helps other Godot devs find it:
https://gennai.itch.io/free-smoke-vfx-godot-4/rate?utm_source=godot_assetlib&utm_medium=description&utm_campaign=smoke
<!-- /vfxpack:rate -->

The free smoke from PYROLUX: three procedural 3D smoke presets for Godot 4.4+ (chimney smoke,
smouldering ground and steam), all made by one node, `PyroluxSmoke3D`. Works on Forward+, Mobile
and Compatibility (Web). No textures and no particle files; the puffs are drawn by one shader.

## What the Full version adds

- Fire, explosions, sparks, embers and ash, lava, jets, meteors and scorch marks, plus a black
  oil-fire smoke column.
- `PyroluxBurn3D`: put it under any MeshInstance3D and call `ignite(point)`. The fire spreads over
  the surface, chars it and can burn the object away.
- 5 2D effects (side view), each with a pixel-art mode.
- 49 presets (38 3D + 11 2D) instead of 3, and 6 palettes instead of 1.
- A browser demo on the itch.io page, so you can try every effect before buying.

Full version: https://gennai.itch.io/pyrolux-fire-explosion-vfx?utm_source=godot_assetlib&utm_medium=description&utm_campaign=smoke

## Install

Copy `addons/pyrolux_fx` into your project and drag a preset from
`addons/pyrolux_fx/presets/3d` into a scene. Open `demo/lite_demo.tscn` to see all three
(W: wind, N: day / night, H: help).

## Use

```gdscript
Pyrolux.spawn(self, "smoke_chimney", Vector3(0, 3, 0))
Pyrolux.wind = Vector3(2, 0, 0)
Pyrolux.quality = Pyrolux.Quality.LOW
```

Presets:

- `smoke_chimney`: a thin grey column that widens as it rises.
- `smoke_smoulder`: a low, wide smoulder with a faint glow underneath, for burnt ground or a dying campfire.
- `smoke_steam`: short, quick white puffs for vents and kettles.

Editable on the node: `color`, `puffs`, `height`, `lifetime`, `puff_size`, `spread`, `turbulence`,
`opacity`, `fire_glow`, `lighting`, `wind_follow`. `Pyrolux.wind` bends every column at once,
`Pyrolux.quality` trades puffs for speed.

## Support

If something breaks or you have a question, leave a comment on its itch page and I will answer.

## More free Godot 4 VFX

The other free samples are listed in the [Free Godot 4 VFX](https://github.com/kai777123/godot-4-free-vfx) collection, and each one has its own repository, like this one.

## Guides

- [How to make an explosion effect in Godot 4](https://kai777123.github.io/gennai-vfx/explosion-effect-godot-4.html): flash, fireball, smoke, dust ring and debris, and the timing between them.
- [How to make a fire effect in Godot 4](https://kai777123.github.io/gennai-vfx/fire-effect-godot-4.html): a campfire in about 60 lines of GDScript, then torches, walls of fire and blue flames.
- [Why effects look different in Godot 4's Compatibility renderer and Web exports](https://kai777123.github.io/gennai-vfx/compatibility-renderer-vfx-godot-4.html): this sample runs on Forward+, Mobile and Compatibility, and this page shows what changes between them and why.
- All guides and the full list of packs: [kai777123.github.io/gennai-vfx](https://kai777123.github.io/gennai-vfx/)

## License

MIT, like everything in this repository: see [LICENSE](LICENSE). Use it in commercial or non-commercial projects, change it, ship it. `CREDITS.txt` lists where everything came from.
