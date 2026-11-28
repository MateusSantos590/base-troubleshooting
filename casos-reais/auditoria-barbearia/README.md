# Auditoria de TI em pequeno negócio: case de uma barbearia

> Diagnóstico e correção da TI de uma barbearia com 4 pessoas, com o cliente anonimizado.
> Baseado no **CIS Controls v8, Grupo de Implementação 1 (IG1)** e no **NIST Cybersecurity Framework 2.0**.

| | |
|---|---|
| **Tipo** | Case real de campo (não é laboratório) |
| **Cliente** | Barbearia de bairro, 4 pessoas, nenhuma de TI (anonimizado) |
| **Escopo** | Inventário, Wi-Fi, backup, senhas, antivírus/atualizações, roteador, câmeras/IoT |
| **Duração** | 2 visitas, 10 horas |
| **Resultado** | **7 de 7** problemas resolvidos e testados, nenhum risco adiado |
| **Custo para o cliente** | R$ 1.450 |

> **Antes de publicar:** coloque seu nome como autor (README e `site/index.html`), crie `.termos-proibidos` e rode `bash scripts/validar-publicacao.sh`. Ele bloqueia a publicação enquanto houver dado de exemplo ou informação identificável.

---

## Por que este projeto existe

Um home lab mostra que eu sei configurar uma rede. Este case mostra outra coisa: que um cliente me deixou mexer na operação dele, que eu encontrei problemas que ele não sabia que tinha, expliquei em linguagem de dono de negócio, corrigi e validei.

Pequenos negócios são o alvo mais fácil de golpes: equipamento com senha de fábrica, senha repetida, nenhum backup. E quase nunca têm alguém de TI.

## Estrutura

```
auditoria-ti-barbearia/
├── README.md                          ← você está aqui
├── site/index.html                    ← página do case (antes/depois), dados no objeto CASE
├── design/
│   ├── filosofia-visual.md            ← identidade "Degradê Clínico"
│   └── prancha-7de7.png               ← imagem para o post (1080×1350, LinkedIn retrato)
├── docs/
│   ├── 01-escopo-e-autorizacao.md     ← regras de engajamento + termo de autorização
│   ├── 02-metodologia.md              ← CIS v8 IG1, NIST CSF 2.0, régua de maturidade, matriz de risco
│   ├── 03-roteiro-de-campo.md         ← passo a passo de cada visita, com comandos
│   ├── 07-anonimizacao.md             ← o que remover antes de publicar
│   ├── 08-post-linkedin.md            ← 3 versões do post + roteiro do carrossel
│   └── 09-case-rh.md                  ← O CASE: causa, problema, impacto, solução e prova dos 7 achados
├── modelos/
│   ├── modelo-relatorio-tecnico.md    ← modelo de relatório (dados de exemplo)
│   ├── modelo-plano-de-acao.md        ← modelo de plano de ação (dados de exemplo)
│   ├── modelo-relatorio-executivo.md  ← modelo de 1 página para o dono (dados de exemplo)
│   ├── inventario.csv                 ← planilha de inventário
│   ├── medicao-wifi.csv               ← planilha de medição de Wi-Fi
│   ├── checklist-saida-funcionario.md ← entregável para o cliente
│   └── procedimento-backup.md         ← entregável para o cliente
├── scripts/
│   ├── inventario-windows.ps1         ← coleta somente leitura do notebook
│   ├── wifi-windows.ps1               ← sinal, canal e redes vizinhas
│   ├── varredura-rede.sh              ← descoberta de dispositivos (nmap, só com autorização)
│   └── validar-publicacao.sh          ← trava: dados de exemplo e dados sensíveis
└── index.html                         ← página publicada (gerada por scripts/gerar-pages.sh)
```

## Como usar

1. **Antes da visita:** leia `docs/01` e imprima o termo de autorização. Sem assinatura, não comece.
2. **Na visita:** siga `docs/03-roteiro-de-campo.md`. Salve tudo em `evidencias/` (fica só na sua máquina).
3. **Depois:** preencha `modelos/*.csv` e registre os achados em `docs/09-case-rh.md`.
4. **Site:** em `site/index.html`, edite só o objeto `CASE` no início do `<script>` e mude `dadosReais: true`.
5. **Validação:** rode `bash scripts/validar-publicacao.sh`. Ele precisa terminar sem erros.
6. **Publicação:** GitHub Pages (veja abaixo) + post do LinkedIn (`docs/08`).

### Publicar no GitHub Pages

O arquivo `site/index.html` foi escrito no formato de Artifact do Claude (sem `<html>`/`<head>`). Depois de editar o objeto `CASE`, gere a página completa:

```bash
bash scripts/gerar-pages.sh
```

Isso atualiza o `index.html` desta pasta, que o GitHub Pages publica em `/casos-reais/auditoria-barbearia/`.

## Ferramentas usadas

| Finalidade | Ferramenta | Custo |
|---|---|---|
| Descoberta de rede | Nmap | Grátis |
| Análise de Wi-Fi | `netsh wlan` (Windows), WiFiAnalyzer (Android, open source) | Grátis |
| Velocidade | Speedtest CLI / fast.com | Grátis |
| Vazamento de senha | Have I Been Pwned (só e-mails, com consentimento) | Grátis |
| Cofre de senhas | Bitwarden (plano gratuito) | Grátis |
| Verificação em duas etapas | Google Authenticator / Microsoft Authenticator | Grátis |
| Backup | Histórico de Arquivos do Windows + OneDrive + HD externo | R$ 349 |

## Uso de IA (transparência)

O front-end do site e a primeira versão desta documentação foram gerados com o **Claude Code**, da Anthropic, usando as skills `artifact-design` (layout, tema claro/escuro, responsividade), `canvas-design` (identidade visual "Degradê Clínico" e a prancha do post), `dataviz` (gráficos em escala) e `artifact-diagramming` (diagramas).

A auditoria em si (visitas, coleta, análise de risco, correções e validação) foi feita por mim. Todo texto e número publicado foi revisado por mim.

## Referências

- CIS Controls v8, Implementation Group 1: https://www.cisecurity.org/controls/implementation-groups/ig1
- NIST Cybersecurity Framework 2.0: https://www.nist.gov/cyberframework
- NIST CSF 2.0 Small Business Quick Start Guide: https://www.nist.gov/itl/smallbusinesscyber
- Cartilha de Segurança para Internet (CERT.br): https://cartilha.cert.br
- LGPD, Lei 13.709/2018: https://www.planalto.gov.br/ccivil_03/_ato2015-2018/2018/lei/l13709.htm
- Guia de segurança para agentes de pequeno porte (ANPD): https://www.gov.br/anpd

---
Autor: **Mateus Santos Telles** · [LinkedIn](https://www.linkedin.com/in/mateusantostelles/) · Licença do conteúdo: CC BY 4.0
