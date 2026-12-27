# Pixel Illustrations — contexto para o Claude Code

Mod complementar do Pixel Base Game Illustration (Workshop 3833392540, de Oppi/Meoewi, com OCs do Leef), pacote de artes do ban/pick do
Teamfight Manager 2. Traz só as 8 artes que faltavam nele; os dois ficam ativos juntos no jogo.
Cópia local das artes do pacote: `pacote_original/` (fora do git). Não colocar de volta em `mod/`.

- O jogo (0.8.0) tem 80 campeões jogáveis (`asset/base/style/champion_view`). O pacote original não tinha 9. O `enchanter` só está com
  o nome errado (`enchantress.png`): a correção cabe aos autores do pacote. Os outros 8 são gerados pelo autor no Nano Banana: ver `PROMPT.md`.
- Formato: `BanPickIllust/<id do campeão>.png`, 1140x696. Só aparece com um mod que lê essa pasta (Ban/Pick View Plus ou EsportsDraft).
- O jogo não tem ilustração nativa: o cartão mostra o sprite do campeão. `referencias/01` a `08` são esses sprites ampliados 8x.
  `09` a `13` são artes do pacote, usadas só como referência de estilo.
- `importar.bat`: corta, redimensiona, lista os que faltam e instala no jogo.
- **Publicação**: `package.bat` monta `dist/pixel_illustrations_complete` só com as 8 artes do autor. No `TFM2ModUploader.exe` (pasta do jogo),
  enviar essa pasta. Quem envia é o autor. Texto da página: `WORKSHOP.md`.
  O uploader grava `mod.workshop_id` em `dist/`: rodar `package.bat` de novo e commitar; sem ele, a próxima publicação cria outro item.
- Mudou a pose de uma arte: atualizar o rosto dela em `FACES`, no `art.rs` do `../EsportsDraft`.
- Arte de terceiros: não publicar (Workshop ou GitHub) sem permissão dos autores.
