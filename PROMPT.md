# Prompt para o Nano Banana

1. Abra uma conversa nova no Gemini, no modo de criar imagens, com o melhor modelo disponível.
2. Anexe os 10 arquivos de `referencias/`, na ordem dos números.
3. Cole o **prompt principal**. Se vier só uma imagem, mande a **mensagem de continuação** na mesma conversa.
4. Baixe em tamanho original e salve em `entrada/` com o nome exato: `clockmaker.png`, `goblin.png`...
5. Rode `importar.bat`.

## Prompt principal

```text
Create 8 SEPARATE splash-art illustrations for a fantasy esports game, one image per champion. Never combine champions in one image: no grid, no collage, no contact sheet. Output them one after another in the order below. If you can only output one image per reply, make number 1 now and make the next one each time I say "next".

REFERENCES
- Images 1 to 8 are the in-game sprites of the champions, in the same order as the list below. Each is a strip showing the SAME single character in several poses. Use them for character design only: colors, outfit, hair, weapon, body shape. Keep every design element recognizable. Do not copy the tiny chibi proportions, the gray background or the strip layout.
- Images 9 and 10 are finished illustrations from the same set. Use them for STYLE only. Do not copy their characters.

STYLE (identical in all 8 images)
- Detailed modern pixel art, exactly like images 9 and 10: visible square pixels on one consistent grid (the whole scene looks drawn at about 285x174 pixels and enlarged 4x), crisp stair-stepped edges, thick near-black outlines around the character, cel shading with a few tones per color, strong rim light.
- Anime-influenced heroic fantasy, with realistic heroic proportions for humanoids. Not chibi. Not smooth painting, not vector, not 3D.
- A limited palette per image, dominated by the champion's colors, with a simpler and darker background so the character stands out.

COMPOSITION (identical in all 8 images)
- Horizontal 16:9, full-bleed scene.
- One champion, large, from the waist or thighs up, in a dynamic action pose with a slight low angle and foreshortening.
- The face (or the mouth and eyes, for creatures) must be in the central third of the width and the upper half of the height, because the game also crops the image to a narrow vertical card. Weapons and effects may extend to the sides. Keep nothing essential in the outer 8% on the left and right.
- No text, letters, numbers, logo, watermark, signature, border, frame or UI.

CHAMPIONS
1. clockmaker: a young time mage with black hair tied up with gold and blue ornaments, blue eyes, and a long royal-blue coat with white trim over a pale shirt. Carries on the back a giant golden twin-bell alarm clock with a cream dial and big cream wind-up keys on both sides. The clock is a machine, NOT a teddy bear: the two round shapes on top are bells. Pose: one hand thrust forward, rewinding time through a glowing gold and blue clock-dial magic circle. Background: a clock tower interior with huge gears. Palette: royal blue, gold, cream.
2. goblin: a small, cunning green-skinned goblin gunner with long pointed ears, a brown leather aviator cap with golden goggles pushed up on the forehead, brown leather clothes, and a backpack stuffed with metal scrap. Holds a long brass-and-wood musket. Pose: leaping forward with a mischievous grin while firing, with a bright orange muzzle flash. Background: a dusty battlefield camp at sunset. Palette: lime green, brown, brass, orange.
3. gorgon: a gorgon archer with a woman's upper body and a long green serpent tail with a cream belly instead of legs. Her green hair is made of living snakes with red eyes. Olive-gold eyes, a bronze scale-armor top that fully covers the torso, and a large bow shaped like a green and gold serpent. Pose: drawing the bow toward the viewer, snakes hissing around her head, eyes starting to glow white. Background: ruined Greek temple with petrified stone warriors. Palette: emerald green, bronze, cream, stone gray.
4. mimic: a monster that is ONLY a living treasure chest: dark brown wood, thick golden bands, a golden padlock, small golden clawed feet. No human body, no person. The lid is a huge mouth full of sharp white fangs with a long, thick red tongue hanging out. Pose: lunging at the viewer with the jaws wide open, gold coins flying. The open mouth is the central focus. Background: a dark dungeon treasure vault lit by torches. Palette: gold, dark brown, crimson.
5. octopus_general: a humanoid purple octopus warlord with a stern face, glowing yellow eyes and a beard of tentacles. Wears ornate red and gold East Asian general's armor and a pointed gray and gold helmet with a red plume. Thick purple tentacles with pink suckers instead of arms and legs. Two tentacles hold a long guandao polearm with a wide steel blade, a gold collar and a red tassel. Pose: raising the guandao for a sweeping slash, other tentacles coiling toward the viewer. Background: a stormy sea with war junks. Palette: violet, crimson, gold.
6. scarecrow: a sinister living scarecrow with a burlap sack face, a stitched black mouth, one red button eye and one gray button eye. Messy straw hair, a pointed yellow straw hat with a red band, a red plaid shirt with straw at the collar and cuffs, a patched burlap body on a wooden post. Holds a rusty pitchfork. Pose: arms thrown wide open to scare the viewer, crows bursting out around it. Background: a wheat field at dusk with small fires burning. Palette: straw yellow, red, burlap tan, black.
7. skeleton: an undead skeleton archer with a bare ivory skull face and bones, and bright cyan glowing eyes. Wears a battered, rust-orange and brown iron helmet with a small knob on top, a tattered navy-blue cape, and scraps of rusty leather armor. Its bow is made of curved bone and the quiver on its back is full of bone arrows. Pose: pulling the bone bow to full draw, with cyan energy running along the bow and arrow. Background: a misty ancient graveyard battlefield at night. Palette: ivory, navy blue, rust orange, cyan.
8. witch: a cheerful adult witch with bright orange hair and a large, crooked dark-navy witch hat with orange patches and an orange flower. Wears a navy cape with orange lining, a navy and orange outfit, and orange and black striped stockings. Rides a wooden broom with a curled handle and golden straw. Pose: flying toward the viewer on the broom, one hand throwing a bubbling glowing potion flask. Background: a moonlit swamp village with a few toads and puffs of white smoke. Palette: orange, dark navy, golden yellow.

Start with number 1.
```

## Mensagem de continuação

```text
next
```

Se o estilo começar a fugir, use esta no lugar:

```text
Next champion on the list, as one separate 16:9 image. Same pixel grid, outlines and shading as images 9 and 10, same composition rules, design taken from that champion's own sprite strip. No text, no border.
```

## Correções comuns

- Ficou liso, sem pixels: `Same image, but redraw it as real pixel art with large visible square pixels and hard edges, exactly like image 9.`
- Rosto fora do centro: `Same image, but move the character so the face is in the center of the frame.`
