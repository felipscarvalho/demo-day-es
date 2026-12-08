# Roteiro do Demo Day: DataQualiSUS (equipe P2611)

COMP0503 Engenharia de Software · Turma 02 · 2026.2 · **15 minutos** (Guia de Apresentação, seção 2).

Felipe é o fio condutor: abre, faz as transições entre blocos e chama as perguntas. Raíssa faz a conclusão.
Cada integrante apresenta o que construiu, para que a contribuição de cada um seja identificável (barema: "participação efetiva de todos").

As falas completas ficam dentro dos slides: abra `apresentacao.html` e aperte `P` para abrir a janela do apresentador, com fala e cronômetro.

## Distribuição do tempo

| Bloco (guia) | Slide | Quem | Tempo | Acumulado |
|---|---|---|---|---|
| Problema, solução e escopo (2 min) | 1 · Capa | Felipe | 0:30 | 0:30 |
| | 2 · Problema e público | Felipe | 0:30 | 1:00 |
| | 3 · Escopo e requisitos entregues | Nayara | 1:00 | 2:00 |
| Tecnologias, arquitetura e design (3 min) | 4 · Tecnologias e justificativas | Felipe | 0:40 | 2:40 |
| | 5 · Arquitetura | Péricles | 1:10 | 3:50 |
| | 6 · Princípios e padrões | Raíssa | 1:10 | 5:00 |
| Demonstração funcional (5 min) | 7 · Demonstração ao vivo | todos (ver abaixo) | 5:00 | 10:00 |
| Evidências de Engenharia (3 min) | 8 · Verificação e testes | Luan | 1:20 | 11:20 |
| | 9 · Repositório e rastreabilidade | Nayara | 0:50 | 12:10 |
| | 10 · Pipeline, ambientes e release | Luan | 0:50 | 13:00 |
| Resultados e conclusão (2 min) | 11 · Riscos, limitações e dívida | Péricles | 0:50 | 13:50 |
| | 12 · Resultados e conclusão | Raíssa | 1:10 | 15:00 |
| Perguntas | 13 · Defesa técnica | todos | — | — |

Slides por pessoa: Felipe 3 · Luan 2 · Nayara 2 · Péricles 2 · Raíssa 2 (a demonstração e as perguntas são de todos).

Tempo de fala por pessoa: Raíssa 3:40 · Luan 3:30 · Péricles 2:50 · Felipe 2:40 · Nayara 2:20.

## Demonstração (slide 7, 5 min)

Ambiente: **produção** em `https://es.felipscarvalho.com.br` (contas de demonstração, dados sintéticos).
Arquivo: `tests/fixtures/csv/atendimentos.csv` (24 registros, separador ponto e vírgula).
As regras são as mesmas do ensaio e2e (`front/e2e/fluxo_completo.spec.ts`), então os números da tela batem com o gabarito `atendimentos.gabarito.json`.

| # | Quem | Tempo | O que fazer | Requisito | Resultado esperado |
|---|---|---|---|---|---|
| D0 | Felipe | 0:20 | Abrir o site, mostrar `/api/saude` e dizer a versão/commit demonstrados | — | `status: ok`, `banco: disponivel` |
| D1 | Luan | 0:40 | Entrar como **gestor**: menu reduzido; abrir uma rota de analista → acesso negado. Sair e entrar como **analista** | RF007, RNF003 | Menu por perfil; acesso negado ao perfil vedado |
| D2 | Péricles | 0:50 | **Exceção:** importar um CSV com cabeçalho duplicado → mensagem de erro. Depois importar `atendimentos.csv` | RF001, RNF005 | Rejeição sem nada persistido; versão 1 com SHA-256 |
| D3 | Raíssa | 0:50 | Criar 3 regras (Completude "Sexo informado": coluna `sexo`, marcador `ignorado`, ação preencher `NAO_INFORMADO` · Unicidade "Atendimento sem repetição": `id_atendimento`, remover repetições · Validade "Idade entre 0 e 120") e montar o conjunto associado ao dataset | RF002 | Conjunto salvo com revisão |
| D4 | Felipe | 0:40 | Simular: mostrar violações por regra, prévia antes/depois e o acompanhamento do limite de 60 s | RF003 | Nada alterado no original; linhas iguais ao gabarito |
| D5 | Raíssa | 0:30 | Abrir a confirmação: botão desabilitado até marcar "Revisei…"; aplicar | RF004 | Versão 2 criada; simulação marcada como "já aplicada" |
| D6 | Nayara | 0:30 | Entrar como **equipe técnica**: extrato de auditoria v1 → v2, exportar PDF | RF006 | Um extrato, alterações por linha, PDF |
| D7 | Luan | 0:40 | Entrar como **gestor**: diagnóstico da versão 1 e exportação XLSX/PDF | RF005, RNF005 | Unicidade 91,67% · Completude 87,50% · Validade 87,50% |

**Pré-montar antes da apresentação**, para caber nos 5 minutos:
- deixar abertas três abas logadas (analista, gestor, equipe técnica), ou uma janela anônima por perfil;
- ter o CSV inválido (cópia de `atendimentos.csv` com a coluna `sexo` repetida no cabeçalho) e o válido na área de trabalho;
- se o tempo apertar em D3, criar ao vivo só a regra de validade e usar as outras duas já criadas.

**Contingência** (guia, seção 4): gravar antes um vídeo curto de D0–D7 no mesmo ambiente. Se a rede cair, Felipe anuncia: "isto é a gravação de contingência feita em [data]". Não apresentar o vídeo como demonstração ao vivo.

## Falas em uma linha (o texto completo abre com `P`)

1. **Felipe:** apresenta o DataQualiSUS, a equipe e o que cada um fez; versão e repositório.
2. **Felipe:** o problema (avaliação manual e não padronizada) e quem usa: analista, gestor e equipe técnica.
3. **Nayara:** RF001–RF007 entregues, como cada um foi aceito e o que ficou fora do escopo.
4. **Felipe:** a pilha e o porquê de cada escolha; a alternativa rejeitada.
5. **Péricles:** contêineres, monólito modular, CSV imutável por SHA-256 e transação única; trade-off do arquivo órfão.
6. **Raíssa:** registro de operadores (aberto para extensão), observador que quebrou a dependência circular e camadas; prova com o CTN006.
7. **Todos:** demonstração D0–D7.
8. **Luan:** pirâmide de testes com números reais, um caso de limite e um de falha, cobertura e refatoração; o que os testes não provam.
9. **Nayara:** branches, commits, rastreio de requisito até o teste; a lacuna de PRs e issues.
10. **Luan:** workflows, status real (incluindo o que está vermelho), Docker, segredos, logs e backup.
11. **Péricles:** limitações e dívidas priorizadas.
12. **Raíssa:** responde à pergunta final do guia: "pode ser entregue? Com ressalvas", e por quê.

## Quem responde o quê na defesa

| Tema | Primeiro | Apoio |
|---|---|---|
| Arquitetura, ADRs, integridade, backup | Péricles | Felipe |
| Simulação, pool de workers, implantação, CI do front | Felipe | Luan |
| Segurança (sessão, CSRF, 401/403, limite de tentativas), diagnóstico, CI do back | Luan | Felipe |
| Regras, catálogo, tratamento transacional, padrões | Raíssa | Péricles |
| Vocabulários, auditoria, rastreabilidade, dependências | Nayara | Raíssa |

Perguntas prováveis (template, slide 12): por que esta arquitetura; como garantem rastreabilidade e qualidade; o que os testes **não** provam (dados reais, usabilidade); como evoluir sem elevar o risco (registro de operadores, CI bloqueante, migrações só de avanço com backup); que evidência sustenta liberar a versão.

## Conferir antes do dia (dados que mudam)

Os valores marcados abaixo ficam no bloco `DADOS` no topo de `apresentacao.html`:

- [ ] `versao` e `commit`: a tag publicada e o commit realmente demonstrado;
- [ ] `data` da apresentação;
- [ ] `repositorio`: em 07/12/2026, `github.com/nayara-santos/DataQualiSUS` respondia 404 para acesso público. Torne-o público ou troque o link;
- [ ] status do CI no slide 10: em 30/11/2026, o job `ponta-a-ponta` do workflow `front` falhava na instalação dos navegadores. Se já foi corrigido, atualize `ci` em `DADOS`;
- [ ] contagem de testes e cobertura (slide 8), se houve commits depois de 02/12/2026;
- [ ] checklist do guia (seção 9) e ensaio cronometrado com a janela `P`.
