# Pixel Illustrations — contexto para o Claude Code

Pacote de artes do ban/pick do Teamfight Manager 2: o Pixel Base Game Illustration (Workshop 3833392540, de Oppi/Meoewi, com OCs do Leef)
mais os campeões que faltavam nele.

- O jogo (0.8.0) tem 80 campeões jogáveis (`asset/base/style/champion_view`). O pacote original não tinha 9. O `enchanter` só estava com
  o nome errado (`enchantress.png`): copiado. Os outros 8 são gerados pelo autor no Nano Banana: ver `PROMPT.md`.
- Formato: `BanPickIllust/<id do campeão>.png`, 1140x696. Só aparece com um mod que lê essa pasta (Ban/Pick View Plus ou EsportsDraft).
- O jogo não tem ilustração nativa: o cartão mostra o sprite do campeão. `referencias/01` a `08` são esses sprites ampliados 8x.
- `importar.bat`: corta, redimensiona, lista os que faltam e instala no jogo.
- Arte de terceiros: não publicar (Workshop ou GitHub) sem permissão dos autores.
