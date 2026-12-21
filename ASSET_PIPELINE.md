# Batol asset pipeline

Godot 4.8 remains the game engine. Blender, Krita and Tiled are content-creation tools; they are not embedded engines and must be installed separately on a computer to author assets.

## Folder conventions

- `assets/models/source_blender/` — editable Blender `.blend` files.
- `assets/models/export_glb/` — exported `.glb` models. Godot imports these automatically.
- `assets/textures/source_krita/` — editable Krita `.kra` files.
- `assets/textures/export_png/` — exported PNG textures and sprites. Godot imports these automatically.
- `assets/maps/source_tiled/` — editable Tiled `.tmx` / `.tsx` map sources.
- `assets/maps/export/` — map exports prepared for Godot.
- `scenes/levels/` — Godot scenes assembled from imported art and map data.

## Blender → Godot

1. Model characters and props in Blender.
2. Apply transforms, set sensible origins, and use game-ready geometry.
3. Export as glTF 2.0 binary (`.glb`) into `assets/models/export_glb/`.
4. Open the Godot project; Godot imports the model as a resource. Create a scene from it and add gameplay scripts/collisions in Godot.

Keep editable `.blend` sources in `source_blender`; do not use them as runtime assets.

## Krita → Godot

1. Keep layered artwork in `.kra` format in `source_krita`.
2. Export sprites/textures as PNG into `export_png`.
3. Godot imports PNG files automatically. Use transparent backgrounds for sprites where appropriate.

## Tiled → Godot

1. Create tile sets and maps in Tiled; keep `.tmx` and `.tsx` source files in `source_tiled`.
2. Export a supported map representation into `assets/maps/export/`.
3. Convert/import that data into Godot scenes under `scenes/levels/`.

Note: Tiled's native TMX format is not automatically a built-in Godot scene format. A compatible importer/conversion step is required before a TMX map can be used as a Godot level. No unverified third-party add-on is bundled in this project.

## Current status

This commit creates the project-side folder conventions and documents the asset handoff. It does not install Blender, Krita, or Tiled, and it does not yet add finished character models, artwork, or maps.
