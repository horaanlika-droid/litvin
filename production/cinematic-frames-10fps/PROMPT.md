# Cinematic painterly frame prompt

> **Обязательное условие:** каждый кадр перерисовывается **image-to-image**, с исходным
> `draft-frames-10fps/frame_XXXX.jpg` в качестве референса. Генерация «по тексту», без
> приложенного исходника, запрещена: на батче `0118–0127` (2026-12-06) она дала дрейф
> личности героя (моложе/женственнее) и придуманные читаемые реплики — батч отклонён и
> удалён. Подробности и чек-лист приёмки — [`QC-NOTES.md`](QC-NOTES.md).

Transform the provided reference frame into a sophisticated cinematic animated illustration.

## Visual style

Create a distinctive painterly animation aesthetic inspired by contemporary experimental animation and expressive cinematic illustration.

- Hybrid 2D/3D animation aesthetic.
- Hand-painted textures combined with dimensional forms.
- Expressive, imperfect brushwork.
- Bold graphic shapes and carefully constructed silhouettes.
- Painterly shadows and stylized highlights.
- Subtle rough edges, visible artistic texture and fine film grain.
- Simplified yet anatomically convincing character design.
- Rich atmospheric depth.
- Dramatic cinematic lighting.
- Strong contrast between warm highlights and cool shadows.

## Color language

Use a sophisticated cinematic palette:

- Deep ultramarine and midnight blue.
- Muted cyan and atmospheric blue.
- Warm coral, burnt orange and peach highlights.
- Graphite, charcoal and desaturated neutral tones.
- Carefully controlled saturation.
- Deep tonal separation without crushed blacks.

## Lighting and atmosphere

Use directional cinematic lighting, dramatic rim lights, volumetric atmosphere and expressive shadow shapes. Lighting must enhance the emotion and physical depth of the scene.

## Critical — preserve the original frame

Treat the uploaded image as the absolute source of truth for composition and storytelling.

Preserve exactly:

- Original character identity and facial features.
- Character proportions and anatomy.
- Body pose and gestures.
- Camera angle and perspective.
- Camera distance and framing.
- Object positions and scale.
- Environment and background.
- Clothing, accessories and equipment.
- All important scene details.
- Original action and narrative meaning.

Do not redesign the scene, change the camera, invent new objects, remove existing elements or reinterpret the action.

Do not crop or recompose the image.

## Character consistency

Maintain the original character's recognizable appearance. Stylize the rendering, not the identity. Keep facial structure, hairstyle, clothing and distinctive features consistent.

- Hero lock: adult man, early thirties, short dark hair, light stubble, strong male jaw (see `storyboard/character-sheet-mikhail.png` and `storyboard/character-equipment-lock.png`). A younger, feminine or otherwise substituted face is a reject.
- Equipment lock: dark navy full-face helmet with clear visor, light-grey jumpsuit, black shoulder harness with the same red/green accents in every frame.

## Typography / lettering

Comic balloons and SFX lettering exist in the source frames only as graphics. Reproduce their **position, colour and silhouette**, but no readable invented words — no new or legible dialogue, captions, brand marks or symbols. If the generator writes words, the frame is a reject.

## Final rendering

The result must look like a frame taken directly from a high-budget independent animated feature film.

Avoid generic cartoon aesthetics, glossy plastic 3D, photorealism, excessive smooth gradients, simplistic vector art, AI artifacts and over-detailed textures.

The final image should feel artistically directed, emotionally expressive, cinematic and visually cohesive.

## Output

One fully rendered frame, preserving the original aspect ratio and composition, with the new painterly cinematic animation aesthetic.

## Logo handling

Do not invent, redraw, or ask the image generator to create a logo. When a frame contains the LITENERGY mark on the canopy or the final brand card, composite the repository assets in post:

- `production/reference-frames/litenergy-logo-flame.png`
- `production/reference-frames/litenergy-wordmark.png`
- `production/reference-frames/litenergy-logo-repo-white.png`

Replace the source CapCut outro with the repository LITENERGY brand card.
