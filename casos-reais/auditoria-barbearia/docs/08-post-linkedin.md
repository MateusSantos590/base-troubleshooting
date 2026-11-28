# 08 · Post para o LinkedIn

Regras: gancho nas 2 primeiras linhas (é o que aparece antes do "ver mais"), números da visita, link no primeiro comentário, 3 a 5 hashtags. Imagem: `design/prancha-7de7.png`.

---

## Versão A · Narrativa (recomendada)

O dono da barbearia me chamou porque o Wi-Fi do fundo da loja não pegava.

Na primeira visita, descobri que qualquer pessoa na internet conseguia ver as câmeras dele.

Fiz uma auditoria de TI no negócio, com autorização por escrito, usando o CIS Controls v8 como referência. Encontrei 7 problemas:

🔴 Câmeras com senha de fábrica e abertas para a internet
🔴 Roteador com a senha da etiqueta e 5 portas abertas
🟠 Nenhuma cópia da agenda, dos clientes e do financeiro
🟠 A mesma senha em 6 contas, nenhuma com código no celular
🟠 Ex-funcionários ainda com acesso
🟠 Antivírus sem atualizar havia mais de 90 dias e 4 programas suspeitos
🟠 Clientes na mesma rede do computador do financeiro

Em 2 visitas e 10 horas:
→ 7 de 7 problemas resolvidos e testados
→ Câmeras testadas pelo 4G, de fora da loja: bloqueadas
→ Arquivo apagado e recuperado em 3 minutos, na frente do dono
→ Wi-Fi no fundo da loja de 6 para 52 Mbps

O que mais aprendi: o problema que o cliente traz quase nunca é o mais grave. Ele pediu ajuda com o Wi-Fi.

O case completo está no primeiro comentário. O cliente foi anonimizado e autorizou a publicação.

#SegurançaDaInformação #SuporteTécnico #InfraestruturaDeTI #CISControls #PequenasEmpresas

Primeiro comentário:
> Case completo: [link do site] · Documentação e scripts: [link do GitHub]
> O visual da página foi feito com IA (Claude Code). O diagnóstico, as correções e os testes foram feitos por mim, em campo.

---

## Versão B · Direta

Auditoria de TI em uma barbearia com 4 pessoas. Antes e depois:

Câmeras: abertas para a internet → bloqueadas (testado pelo 4G)
Roteador: senha da etiqueta → senha nova, portas fechadas
Wi-Fi: 1 rede para tudo, 6 Mbps no fundo → 3 redes separadas, 52 Mbps
Backup: nenhum → nuvem diária + cópia semanal, recuperação em 3 min
Senhas: 1 para 6 contas → uma por conta + código no celular

7 de 7 problemas resolvidos e testados. 2 visitas, 10 horas.

Case completo no comentário.

#SegurançaDaInformação #SuporteTécnico #CISControls

---

## Versão C · Lição (para gerar conversa)

Pequeno negócio não é alvo pequeno.

Numa barbearia de bairro encontrei câmeras abertas para a internet, a mesma senha em 6 contas e nenhuma cópia dos dados.

Nada disso exige um ataque sofisticado. Basta alguém procurar.

Resolvi os 7 problemas em 2 visitas. O case completo está no comentário.

Você já olhou a TI do seu negócio, ou do negócio da sua família?

#SegurançaDaInformação #PequenasEmpresas #TI

---

## Checklist antes de postar
- [ ] `scripts/validar-publicacao.sh` terminou com LIBERADO
- [ ] O dono viu o post e a página e aprovou
- [ ] Site no ar (GitHub Pages) e link testado em aba anônima
- [ ] Projeto adicionado na seção Projetos do perfil
- [ ] Postar entre terça e quinta, de manhã
- [ ] Responder os comentários nas primeiras 2 horas
