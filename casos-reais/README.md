# Casos reais: soluções aplicadas em campo

[← Voltar ao início](../README.md)

Os 32 guias desta base são cenários didáticos. Esta seção é diferente: reúne **atendimentos reais**, feitos em clientes de verdade, com o problema encontrado, a solução aplicada e o teste que provou que funcionou.

> [!IMPORTANT]
> Todo caso publicado aqui foi feito com **autorização por escrito** do cliente, inclusive para a publicação, e passou por anonimização. Nome do negócio, endereço, nomes de rede Wi-Fi, IPs, MACs, senhas e imagens identificáveis nunca entram neste repositório, como manda a [regra 5 da base](../README.md#as-5-regras-que-valem-para-tudo).

## Casos publicados

| Caso | Cliente | O que foi feito | Resultado | Ver |
|---|---|---|---|---|
| Auditoria de TI | Barbearia, 4 pessoas, nenhuma de TI | Inventário, Wi-Fi, backup, senhas, antivírus, roteador e câmeras | 7 de 7 problemas resolvidos e testados em 2 visitas | [Case completo](auditoria-barbearia/docs/09-case-rh.md) · [Página do case](https://mateussantos590.github.io/base-troubleshooting/casos-reais/auditoria-barbearia/) · [Projeto](auditoria-barbearia/README.md) |

## Como cada caso é contado

Cada problema segue o mesmo formato, para quem lê achar a informação sempre no mesmo lugar:

| Parte | O que responde |
|---|---|
| **Causa** | Por que o problema existia |
| **Problema** | O que eu encontrei, com números |
| **Impacto** | O que isso podia custar ao negócio |
| **Solução** | O que eu fiz |
| **Prova** | O teste que mostrou que resolveu |

A prova é a parte mais importante. Um problema só conta como resolvido depois de um teste feito na frente do cliente.

## Da teoria à prática

Os problemas da barbearia aparecem nos guias da base. Esta tabela liga cada um ao guia que explica o assunto.

| Problema encontrado na barbearia | Guia relacionado |
|---|---|
| Wi-Fi fraco no fundo da loja | [KB-04 · Wi-Fi não conecta](../guias/kb-04-wifi-nao-conecta.md) · [KB-05 · Conectado sem internet](../guias/kb-05-wifi-sem-internet.md) |
| Nenhuma cópia dos dados | [KB-22 · OneDrive não sincroniza](../guias/kb-22-onedrive-sincronizacao.md) · [KB-24 · Arquivo perdido](../guias/kb-24-arquivo-office-bloqueado.md) |
| Mesma senha em 6 contas, sem código no celular | [KB-17 · Senha](../guias/kb-17-senha-esquecida-ou-expirada.md) · [KB-29 · MFA](../guias/kb-29-mfa-autenticador.md) |
| Antivírus desatualizado e programas suspeitos | [KB-09 · Computador lento](../guias/kb-09-computador-lento.md) · [KB-30 · E-mail suspeito](../guias/kb-30-email-suspeito.md) |
| Atualizações paradas | [KB-25 · Windows Update](../guias/kb-25-windows-update.md) |

## Regras para publicar um caso novo

1. Autorização por escrito antes de começar ([modelo de termo](auditoria-barbearia/docs/01-escopo-e-autorizacao.md)).
2. Medir o antes **antes** de mexer em qualquer coisa, e o depois do mesmo jeito.
3. Só publicar o que foi medido ou observado. Dado que não foi coletado sai do texto.
4. Passar pelo [checklist de anonimização](auditoria-barbearia/docs/07-anonimizacao.md) e pela trava `scripts/validar-publicacao.sh`.
5. Mostrar ao cliente antes de publicar.
