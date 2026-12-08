# Apresentação do Demo Day: DataQualiSUS

Slides em HTML único, sem build, para o Demo Day de COMP0503 (UFS, 2026.2).

| Arquivo | Para quê |
|---|---|
| `apresentacao.html` | Slides (abrir no projetor) |
| `falas.html` | Janela do apresentador: quem fala, fala completa, tempo restante no slide, ritmo e cronômetro de 15 min |
| `ROTEIRO.md` | Divisão de tempo entre os cinco integrantes, roteiro da demonstração e o que conferir antes |

## Como usar

1. Abra `apresentacao.html` no navegador do projetor. Funciona direto do disco (`file://`); se as janelas não se ligarem, sirva a pasta:
   ```bash
   python3 -m http.server 4817
   ```
2. Aperte `P` para abrir as falas (`falas.html`) e leve essa janela para o notebook do apresentador. Não há botão de fala nos slides.
3. Aperte `F` para a tela cheia. O cronômetro começa quando vocês saem da capa.

## Atalhos

| Tecla | Ação |
|---|---|
| `→` `Espaço` `PageDown` | próximo slide |
| `←` `PageUp` | slide anterior |
| `Home` / `End` | primeiro / último |
| `P` | janela do apresentador com as falas (única forma de abri-las) |
| `F` | tela cheia |
| `D` | caneta (`1`–`5` cores, `H` marca-texto, `E` borracha, `Z` desfazer, `C` limpar o slide) |
| `T` (na janela do apresentador) | iniciar ou pausar o cronômetro |

`Ctrl+P` imprime um slide por página, útil como PDF de contingência.

## Antes de apresentar

Versão, commit, data, domínio e status do CI ficam no objeto `DADOS`, no início do `<script>` de `apresentacao.html`. Confira a lista do fim do `ROTEIRO.md`.

## Acessibilidade

- Contraste AA em todas as cores de texto (menor razão: 5,2:1).
- Navegação completa por teclado, foco visível e link "Ir para os slides".
- Slides inativos ficam `inert` e `aria-hidden`; cada troca de slide é anunciada para leitores de tela.
- Diagrama com `title` e `desc`.
- Animações desligadas com `prefers-reduced-motion`; contraste reforçado com `prefers-contrast: more`.
- Corpo em Lexend, fonte desenhada para leitura.
