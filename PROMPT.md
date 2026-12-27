# Prompt para o Nano Banana

Uma conversa nova para **cada** campeão. Na mesma conversa, o modelo passa a copiar as próprias imagens em vez do pacote.

1. Abra uma conversa nova no Gemini, no modo de criar imagens, com o melhor modelo disponível.
2. Anexe 6 arquivos de `referencias/`, nesta ordem: os 5 de estilo (`09` a `13`) e, por último, o sprite do campeão (`01` a `08`).
3. Cole o **prompt base** e, no fim dele, na mesma mensagem, o bloco do campeão.
4. Baixe em tamanho original e salve em `entrada/` com o nome exato (`clockmaker.png`, `goblin.png`...), no lugar da imagem antiga.
5. Rode `importar.bat`.

Comece pelo `clockmaker` e só faça os outros quando ele estiver parecido com o pacote.

## Prompt base

```text
Images 1 to 5 are illustrations from one finished set, all by the same artist. Paint a NEW illustration that belongs to that set. Placed next to them, nobody should be able to tell it was made by someone else. Matching images 1 to 5 matters more than anything else in this request.

Image 6 is a tiny in-game sprite of the new character, in several poses. Take only the design from it: colors, outfit, hair, weapon. Ignore its chibi proportions, its drawing style, the gray background and the strip layout. Do not reuse the characters of images 1 to 5.

What defines the look of images 1 to 5. Follow all of it:
- FRAMING: very close. The character fills the frame almost edge to edge, and the hair, elbows, cape, legs or weapon are cut off by the borders. Never a full body with empty space around it.
- CAMERA: low angle, body turned diagonally, one hand or the weapon big and close to the viewer.
- SHAPES: few and big. Clothes are large, flat areas of color with 2 or 3 tones and sharp, angular shadows. Simplify the design: no small ornaments, stitches, scratches, rivets, wood grain, scale-by-scale texture or glossy gradients.
- SHADOW: large areas of the character fall into near-black shadow. A thin, bright rim light cuts the silhouette out of the background.
- COLOR: one ambient light tints the shadows, white cloth and metal. Human skin keeps a natural, warm skin tone in the lit areas; only its shadows take the ambient color. Only 2 or 3 dominant hues in the whole image. No clean, saturated local colors.
- PIXELS: chunky, hard-edged square pixels, the whole image drawn at about 285x174 and enlarged 4x. Broken, stair-stepped black outlines. No smooth lines, no blur, no soft glow.
- FACE: serious, sharp anime face, calm or menacing. No cartoon or mascot expression.
- BACKGROUND: simple, low contrast, in the same hues as the character, with large shapes and little detail, but with depth: 2 or 3 layers and a visible light source.

Horizontal 16:9, one character, full-bleed. The face is in the central third of the width and the upper half of the height. No text, letters, numbers, watermark, border or UI.

THE NEW CHARACTER:
```

## Campeões

### clockmaker (sprite `01`)

```text
A young time mage with black hair tied up, blue eyes and a long royal-blue coat with white trim. A giant golden twin-bell alarm clock on the back, partly cut off by the frame and half in shadow; its dial has plain marks, no numerals. Cold, focused stare, one open hand reaching toward the viewer with a thin golden clock-hand of light above the palm. Background: silhouettes of huge gears. Ambient light: deep blue, with gold rim light.
```

### goblin (sprite `02`)

```text
A lean, dangerous green-skinned goblin sharpshooter with long pointed ears, a brown leather cap with goggles on the forehead and brown leather clothes. Crouched low, aiming a long brass-and-wood musket diagonally toward the viewer, the barrel big in the foreground. Narrow eyes, a thin, cruel smirk. A bag of scrap is only a dark shape behind the shoulder. Background: silhouettes of tents and smoke. Ambient light: burnt orange dusk, with olive and brown shadows.
```

### gorgon (sprite `03`)

```text
A gorgon archer with a woman's upper body in simple bronze armor that fully covers the torso, a green serpent tail coiling through the foreground and out of the frame, and hair made of a few thick green snakes. Aiming a large serpent-shaped bow diagonally past the viewer; the string and arrow never cross the face. Cold stare, pale glowing eyes. Background: silhouettes of broken columns and petrified soldiers. Ambient light: dark teal, with pale gold rim light.
```

### mimic (sprite `04`)

```text
A monster that is ONLY a living treasure chest: dark wood, thick gold bands, no human body. Seen from very close and below, lunging at the viewer, the open jaws filling most of the frame, with big, simple white fangs and a thick crimson tongue sweeping through the foreground. Two cold eyes glow in the darkness inside the mouth. A few big gold coins in the foreground, cut off by the frame. Background: silhouettes of dungeon arches. Ambient light: dark crimson and brown, with gold rim light.
```

### octopus_general (sprite `05`)

```text
A massive purple octopus warlord with a stern face, glowing yellow eyes and a beard of tentacles, in simplified red and gold East Asian general's armor and a pointed helmet with a red plume. Tentacles instead of arms. Seen from below, holding a guandao whose wide blade is huge in the foreground, with one thick tentacle curling toward the viewer and out of the frame. Background: silhouettes of war junks on a stormy sea. Ambient light: dark violet, with crimson accents and pale rim light.
```

### scarecrow (sprite `06`)

```text
A sinister living scarecrow with a burlap sack face, a stitched black mouth and two button eyes, one red and one gray, under the deep shadow of a wide, pointed straw hat with a red band. Ragged red plaid shirt, drawn as a few big checks. Leaning over the viewer from above, one straw hand reaching forward, the pitchfork cut off by the frame. Background: silhouettes of crows over a burning wheat field. Ambient light: dark red and amber dusk, with orange rim light.
```

### skeleton (sprite `07`)

```text
An undead archer with a bare skull face and cyan glowing eyes, a battered rust-brown iron helmet and a tattered navy cape that sweeps across the frame. Drawing a big bow of curved bone diagonally, the bow hand large in the foreground; the string and arrow never cross the face. Background: silhouettes of graves in the mist. Ambient light: dark navy, with cyan rim light and ivory bones tinted blue.
```

### witch (sprite `08`)

```text
An adult witch with long orange hair and a huge, crooked dark-navy hat with an orange band, cut off by the frame. Simple navy cape with orange lining and a high-necked navy outfit. Leaning forward on her broom, holding a glowing orange potion flask close to the viewer. Confident half-smile, eyes partly shaded by the brim. Background: a big moon and silhouettes of swamp trees. Ambient light: dark indigo, with orange rim light from the potion.
```

## Correções comuns

Se errar duas vezes seguidas, comece outra conversa em vez de insistir.

- Personagem pequeno ou parado: `Same character, but move the camera much closer and lower, as in images 1 to 5. Let the frame cut off the hair, elbows and weapon.`
- Detalhe demais ou cara de desenho animado: `Too detailed and too clean. Redraw it with big flat shapes, 2 or 3 tones per color, large near-black shadows and one ambient color tinting everything, like images 1 to 5.`
- Pele azul ou roxa: `Same image, change only the skin: natural, warm skin tone in the lit areas, ambient color only in the shadows.`
- Ficou liso, sem pixels: `Same image, but redraw it with chunky, hard-edged square pixels, like images 1 to 5.`
