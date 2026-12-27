# TFM2PixelIllustrations

Mod que é apenas um complemento do [Pixel Base Game Illustration](https://steamcommunity.com/sharedfiles/filedetails/?id=3833392540), um pacote de ilustrações em pixel art para a tela de ban/pick do Teamfight Manager 2. Ele traz as artes de 8 campeões que faltavam no pacote: `clockmaker`, `goblin`, `gorgon`, `mimic`, `octopus_general`, `scarecrow`, `skeleton` e `witch`.

![Ilustração do clockmaker](mod/pixel_illustrations_complete/BanPickIllust/clockmaker.png)

## Uso de IA

Este projeto foi feito com IA. Eu apenas coordenei: defini o objetivo, avaliei os resultados e decidi o que entrava.

- **Ilustrações:** geradas no Nano Banana (Gemini), operado em boa parte pelo Claude Code na minha conta. Nenhuma foi desenhada à mão.
- **Prompt, scripts e documentação:** escritos pelo Claude Code.

As imagens usaram como referência os sprites do jogo e ilustrações do pacote original, estas só para o estilo.

## Como instalar

Requisitos: Windows, Teamfight Manager 2 e um mod que mostre as artes da pasta `BanPickIllust`, como o [Ban/Pick View Plus](https://steamcommunity.com/sharedfiles/filedetails/?id=3846486638).

1. Baixe este repositório.
2. Assine o [pacote original](https://steamcommunity.com/sharedfiles/filedetails/?id=3833392540) na Workshop. É ele que traz os outros campeões; as artes dele não estão aqui.
3. Rode `importar.bat`. Ele copia o mod para a pasta padrão do jogo na Steam. Se o seu jogo fica em outro lugar, rode `importar.bat -Game "D:\caminho\do\jogo"`.
4. No jogo, ative os dois juntos: o pacote original e este complemento.

O `enchanter` também aparece sem arte no pacote original, porque o arquivo dele se chama `enchantress.png`. Para corrigir, copie esse arquivo para `mods\pixel_illustrations_complete\BanPickIllust\enchanter.png`, na pasta do jogo.

## Arquivos

- `PROMPT.md`: o prompt usado para gerar as imagens. As referências citadas nele não estão no repositório, por serem de terceiros.
- `package.bat` e `WORKSHOP.md`: a pasta de envio e o texto da página do Workshop.
- `importar.ps1`: corta e redimensiona as imagens de `entrada/` para 1140x696 e instala o mod.

## Créditos

- Pacote original: Oppi/Meoewi, com personagens do Leef.
- Teamfight Manager 2 e seus personagens pertencem aos respectivos donos.

Projeto de fã, sem vínculo com os autores do jogo ou do pacote original.
