# Texture Flow ? GIF Stickers Guide
Version 0.5.0 ? Windows x64 ? Separate GIF feature branch

## Try it first
Open **GIF stickers** at the top of Texture Flow. Click **Try an example**. The moving dots show how a GIF can sit on a painted patch while transparent parts reveal the original picture. No Unity project is needed to try the preview.

Think of your avatar texture as paper. The painted spot is a fence on the paper. Your moving sticker can show only inside that fence. Its own size and position decide where it sits.

The order is **1 Picture ? 2 Spot ? 3 GIF ? 4 Apply**. Your scrolling and skybox tabs keep separate workspaces. This addition does not edit their source files.

![The GIF stickers workspace using generated example artwork](docs/GIF-stickers-demo.png)

## 1. Picture ? choose the paper
Choose the Unity project containing your avatar. If it is missing, use **Find my project folder** and choose the folder containing Assets and ProjectSettings. Open that same project through VCC normally.

Click **Choose my avatar picture** for an image file, or **Find the picture in my project** for the existing thumbnail browser. Choose your shirt, shoe or other base texture here. The GIF comes later.

Already painted areas in the scrolling tab? **Copy my scrolling picture and painted areas** makes an independent copy here. Give each enabled painted area its own GIF in step 3. This copies picture/masks, not the scrolling effect into the GIF shader.

Your original texture file stays untouched. Starting over in this tab asks whether you want to replace its current work. Save GIF work first if you need to keep it.

## 2. Spot ? paint where the sticker is allowed
1. Choose the spot in the list.
2. Click **Paint or tidy this spot** to open the existing selection editor.
3. Use the fill/color tool and click your patch. Low tolerance is pickier; higher tolerance includes more similar colors.
4. Switch to **Paint add** for missing pixels and **Paint erase** for unwanted pixels. Changing tools keeps the painted selection.
5. Use a smaller brush for corners and a soft edge for a gentle blend. Undo selection / Ctrl+Z fixes a mask mistake; Redo restores it. Mask history is limited and belongs to each area.
6. Advanced tools still work: grow expands, shrink contracts, feather softens, smooth tidies noisy edges, fill holes closes enclosed gaps, and lasso/polygon help hand-picked shapes.
7. Click **Done ? see my GIF**.

**Allow the GIF anywhere on this picture** paints the whole mask. It does not enlarge the GIF by itself. Use this when you want a small freely positioned sticker with no extra clipping fence.

**Add another independent GIF spot** creates a new area. Paint it, then choose a different GIF in step 3. Repeat for up to eight spots. The painting editor includes rename, enable/disable, reorder and remove controls. Its duplicate-area control copies the painted area/first image; choose a GIF for the new area before applying. Later enabled areas blend over earlier ones where they overlap.

The selection highlight is a painting aid. It does not recolor the GIF. It is hidden in the finished preview.

## 3. GIF ? choose the moving sticker
Choose the intended spot in step 2, then click **Choose a GIF file**. The app loads every frame, reconstructs partial frames and honors GIF disposal behavior. It then fits the GIF inside the painted spot's bounding rectangle while keeping the GIF's aspect ratio.

A strangely shaped mask can still hide parts of the GIF even after fitting. Shrink or move the GIF, or paint a larger spot. **Fit GIF inside my painted spot** is useful after repainting the mask; it preserves speed and brightness but resets placement/rotation.

GIF transparency reveals the original picture. Nothing is permanently erased from your base file. An opaque GIF background remains opaque; this tool does not automatically remove backgrounds.

### All controls

| Control | What it does |
| --- | --- |
| Detail for the next GIF | Caps the GIF's longest side at 256, 512 or 1024 pixels without enlarging smaller GIFs. Default 512. Pick detail **before choosing/rechoosing** the file; changing the dropdown does not reload the current GIF. |
| GIF status text | Shows loaded name, frame count, loop duration, loaded dimensions and original dimensions. A one-frame GIF is still. |
| Fit GIF inside my painted spot | Centers the GIF in the mask's bounding rectangle and keeps its aspect ratio. An irregular mask may still clip it. |
| Playback speed | 0.1?4 times normal. 1 keeps normal frame timing, 0.5 is half speed, 2 is double speed. Each spot has its own speed. |
| Width / height | Size as a fraction of the whole texture, from 0.01 to 1. Independent controls can stretch the GIF; Fit restores its aspect ratio. |
| Left / right | Horizontal center: 0 is the texture's left edge, 1 its right edge. |
| Up / down | Vertical center: 0 is the bottom, 1 the top. A sticker centered near an edge can be partly outside the texture. |
| Turn the sticker | Rotation from -180 to 180 degrees. |
| Brightness | 0?8. Zero hides the picture into black; 1 is normal. Higher values do not guarantee a glow halo: the world's bloom/post-processing controls that. |
| Reset speed / brightness and fit again | Sets speed and brightness to 1, rotation to zero, and fits the GIF to the painted spot. |
| Play the GIF preview | Pauses/resumes only the desktop preview. It does not pause Unity. |
| Restart preview | Returns the desktop preview's shared animation clock to zero. It does not restart the Unity shader or synchronize other users. |

GIFs loop continuously here and in Unity, regardless of the file's finite loop-count flag. Individual frame delays are retained with a 20 ms minimum for positive short delays; a zero delay becomes 100 ms. This avoids pathological zero-delay playback. There is no audio, video-file import or frame crossfade.

The preview is a flat texture, not a 3D avatar. Mirrored/repeated/distorted avatar UVs can mirror, repeat or stretch a sticker in Unity. The shader uses the selected renderer's UV0; it is not a floating decal object.

## 4. Apply ? put it on the avatar
1. Keep this same project open in Unity and open the scene containing your avatar instance. Leave Play mode off.
2. Click **Connect and find my avatar parts**. The included companion installs/updates under Assets/TextureFlow/Companion. No code writing or edits to the VCC/Unity installations are needed.
3. Allow Unity to finish importing. Click its window if it is waiting. Read Console errors if connection does not finish.
4. Read the target list carefully and choose the exact avatar part and material slot.
5. Click **Create and apply my GIF stickers**. Wait for an Applied message. Exporting PNGs alone does not mean the material was created or assigned.
6. Inspect the avatar from several angles in Unity. Save the scene with Ctrl+S.

The app converts GIF frames into persistent Unity texture-array/timing assets and creates **Gif.mat**. Unity does not play the original .gif file directly. All enabled completed GIF spots share this one generated material.

This applies a new **unlit, opaque PC shader** to one whole material slot. It does not preserve the original material's lighting, normal maps, transparency or special Poiyomi/lilToon features. Pixels outside the GIF keep the base image, but can look different under scene lighting. Transparent GIF pixels reveal the base image; they do not turn the avatar mesh transparent.

The GIF workflow does not merge with an existing scrolling or skybox material. Applying another workflow to the same slot replaces that slot's material. Different slots can use different workflows. The app does not upload an avatar, save the scene automatically or modify other slots.

**Undo my last GIF material change** restores the previous material assignment for this project's last remembered GIF apply. A backup/receipt is kept. If something newer has been assigned to the slot, restoration refuses to overwrite it. Unity Undo is also recorded. This is separate from mask Undo and does not undo every slider/file operation.

**Create GIF material files only** exports and requests Gif.mat creation without assigning it. With Unity closed, creation waits until the project imports. Inspect gif-result.json for import failures.

## Save, reopen and share
**Save GIF work** writes a .gifflow file and a uniquely named .gif-assets-? folder next to it. The folder contains the base texture, editable masks, first-frame painting state, all animation frames and their timing/settings. Keep the file and folder together.

**Open GIF work** restores the independent spots, frame sequences, timing, placement and speed. It does not restore a live avatar target: reconnect and choose the intended slot. Saving again creates a fresh asset snapshot before replacing the manifest, leaving earlier snapshots available until you decide to clean them up.

Sharing saved work can share private/paid avatar artwork. The application does not determine redistribution rights.

## Easy recipes
**A GIF badge:** pick your shirt texture ? paint the badge ? choose GIF ? Fit ? leave speed at 1 ? connect ? choose shirt slot ? apply ? save scene.

**A small sticker anywhere:** choose the texture ? allow GIF anywhere ? choose GIF ? open More controls ? reduce width/height and move its center ? apply.

**Two separate GIFs:** paint spot one and choose its GIF ? Add another independent GIF spot ? paint spot two ? choose another GIF ? adjust its speed ? apply both together.

**Repair an imperfect edge:** return to step 2 ? select the spot ? Paint or tidy ? add/erase pixels ? Done ? Fit again if useful. The GIF and the other spots remain intact.

## If something looks wrong

| Symptom | What to do |
| --- | --- |
| GIF does not move | Check it has multiple frames, preview Play is on, and speed is above 0.1. A one-frame GIF stays still. |
| Only part of the GIF appears | The mask is clipping it. Fit, make it smaller, move it, or paint a larger spot. |
| Background covers my shirt | The GIF background may be opaque. Use a GIF with transparency if you want the base picture visible around the subject. |
| Square/curved/mirrored result | Check the GIF's actual contents and the avatar's UV layout. This is a texture effect, not an independent screen or geometry. |
| It appears in several places | The mesh may reuse/mirror the same UV area. A texture mask cannot distinguish those faces without changing the mesh/UVs. |
| Old spot has no GIF after copying | Copied masks/first images need a GIF in step 3. Choose one for each enabled painted spot or disable unused spots. |
| Import fails | Try another GIF, choose 256 detail, or shorten/resize the file. Limits appear below. The previous GIF stays if decoding fails. |
| Changed detail but image is unchanged | Choose the GIF again; detail affects the next import. |
| Connect waits | Same project? Avatar scene open? Play off? Click Unity, wait for import/compile, check Console, reconnect. |
| Pink material | Keep GifRegions.shader and generated texture/timing assets. Read gif-result.json and Console. |
| Apply says target changed | Reconnect and select the exact avatar slot again. Stale identities/materials are intentionally rejected. |
| Timeout | Inspect the assignment in Unity before retrying. A request already in progress may finish near a timeout. |
| Restore refuses | A newer material assignment may exist. Check the receipt/backup and Unity Undo; the app preserves newer changes. |
| More memory than expected | Animation stores many full-color frames, original/preview buffers, PNG textures and GPU arrays/mipmaps. Use fewer/smaller/shorter GIFs. |

## Limits and quality
- Windows x64 desktop; Unity Built-in pipeline; custom PC shader requiring texture arrays. No Quest/Android, URP/HDRP or native Poiyomi/lilToon GIF export.
- Up to eight independent areas; at most 256 GIF frames per area; input file at most 64 MB.
- Source logical dimensions at most 8192 and estimated full decoded source frames at most 256 MiB. Oversized files are rejected before full coalescing. Smaller detail does not bypass this source safety check: resize/shorten such a GIF first.
- Loaded longest side is capped by your 256/512/1024 choice, preserving aspect ratio and never upscaling. Loaded frame bytes are capped at 128 MiB per GIF and 256 MiB across GIF areas. These budgets are **not** a total app/GPU memory guarantee.
- The original app's 8-bit raster pipeline is reused. GIF's decoded palette colors/transparency are retained at the loaded size; reducing detail changes resolution. Generated PNGs/arrays are uncompressed. Texture arrays generate per-frame mipmaps for distance filtering.
- Unity frame PNGs and array/timing assets must remain in the project with their .meta files while referenced. Removing them can break a material. Uninstalling the desktop app does not clean your projects.
- Preview requests about 30 frames per second on a worker; no sustained-rate or large-avatar performance guarantee. Very fast source GIFs can skip visible frames on a slow display while keeping their timing.
- Desktop preview is nearest-sampled display color; Unity uses texture filtering, color-space handling and optional HDR/bloom, so edges/brightness can differ.
- Unity shader playback uses Unity's time, not the desktop clock. Timing is not synchronized between clients and starts at the current shader phase rather than necessarily frame zero when assigned.
- Headset stereo and VRChat build/upload appearance still need testing on the intended avatar/world. The shader contains stereo instancing macros, but this is not headset validation.

## Developer handoff
All 73 pre-existing tracked files are frozen by compatibility/pre-gif-sha256.json. Only new files implement this branch. Existing source, shader, package metadata, build scripts and manuals remain byte-identical. Branch: feature/gif-textures. Release: 0.5.0.

GifBootstrap appends the third outer tab after the previous bootstrap finishes. Its painting window uses the existing selection editor with bootstrap suppression and GIF-specific labels. GifTab owns a separate editor/workspace and attaches GIF state to EffectLayer objects without altering their model. Frame rasters are treated as immutable. Native close requests are held while GIF work is busy; mode switching and duplicate actions are guarded.

GifModels decodes/coalesces GIFs, normalizes delays, validates budgets and renders the CPU preview. GifFiles saves its own .gifflow format and exports gif-request.json only. GifImporter reconstructs Texture2DArray and RGBAFloat timing assets, then Gif.mat. GifRegions.shader binary-searches the persisted cumulative end times per area, samples the selected frame, and blends GIF alpha multiplied by its fixed mask over the base image. Later areas blend over earlier ones.

Assignment commands use Library/TextureFlow/Gif/requests and results, with a separate desktop-restore.json. Discovery/session identity uses the original bridge. GifBridge retains expiry, session, editor state, renderer/global identity, material-slot, expected-material, export-path, filename and shader checks. Restore delegates to the original guarded implementation. VCC and Unity installation files remain untouched.

Build: `./Build-Gif.ps1 -InnoCompiler 'A:/VRChat Texture Flow/tools/InnoSetup/ISCC.exe'`. It supplies the global version override 0.5.0 so the old project/Directory.Build.targets files do not need editing. Outputs use build/v0.5.0-gif-stage and build/releases.

Run `dotnet run --project tests-gif -c Release -- 'A:/VRChat Texture Flow/build/gif-test'`, then `./tests-gif/Run-Unity.ps1` and `./tests-gif/Run-Live.ps1`. These fixtures use disposable projects only. Never point them at a personal project. Original regression suites remain unchanged. For the original void desktop test's exact two-tab assertion, set TEXTUREFLOW_DISABLE_GIF=1 for that test process; this additive compatibility flag hides only the new tab, and the new tests verify the normal three-tab startup.

If stuck: decode ? mask ? preview ? PNG export ? gif-result.json ? command result ? renderer assignment. Preserve the original material, receipts, backups and .meta files. Read the original T.A.R.D. Manual for the unchanged selection and recovery tools, and compatibility/GIF-VERIFICATION.md for recorded test results.
