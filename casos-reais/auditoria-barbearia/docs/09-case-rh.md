# Auditoria de TI em uma barbearia

Pequeno negócio, 4 pessoas, nenhuma de TI. Cliente anônimo.
2 visitas · 10 horas · custo para o cliente: R$ 1.450 · 7 de 7 problemas resolvidos e testados

## 1. Equipamentos desconhecidos na rede
Causa: ninguém controlava o que se conectava. A senha do Wi-Fi era a mesma para todos, e quem saía da equipe continuava com ela.
Problema: o dono citou 3 equipamentos. A varredura encontrou 9: 2 eram de ex-funcionários e 1 ninguém soube dizer de quem era.
Impacto: havia aparelhos de fora da empresa dentro da rede havia meses, e ninguém sabia.
Solução: fiz o inventário, defini um responsável para cada aparelho e removi os desconhecidos.
Prova: repeti a varredura 7 dias depois e não apareceu nenhum aparelho desconhecido.

## 2. Wi-Fi fraco e sem separação
Causa: a operadora instalou o roteador em um lugar ruim, com uma rede só para tudo e um canal que nunca foi ajustado.
Problema: no fundo da loja, o sinal era de -74 dBm e a velocidade de 6 Mbps. O canal era disputado com 14 redes vizinhas e a senha ficava num papel na recepção. Clientes enxergavam o notebook e as câmeras.
Impacto: a internet caía no fundo da loja, que era a queixa do dono, e quem sentava na cadeira ficava na mesma rede do computador do financeiro.
Solução: mudei o roteador de lugar, ajustei o canal e separei três redes: equipe, câmeras e clientes.
Prova: medi de novo nos mesmos 4 pontos, com o mesmo aparelho e no mesmo horário. No fundo da loja, a velocidade foi de 6 para 52 Mbps. Um celular na rede de clientes não alcança mais o notebook.

## 3. Nenhuma cópia dos dados
Causa: "nunca deu problema", então ninguém pensou nisso.
Problema: agenda, clientes e financeiro existiam só no notebook, e nunca tinha sido feita nenhuma cópia.
Impacto: um defeito, um roubo ou um vírus apagaria tudo e pararia o atendimento.
Solução: configurei uma cópia automática diária na nuvem e uma cópia semanal em pendrive, guardado desconectado.
Prova: apaguei um arquivo na frente do dono e recuperei em 3 minutos.

## 4. Mesma senha em tudo e acessos de ex-funcionários
Causa: a senha era fácil de lembrar e foi sendo repetida, e não havia nenhum processo para quando alguém saía.
Problema: 6 contas críticas usavam a mesma senha, nenhuma tinha verificação em duas etapas, e havia 7 usuários ativos para 4 pessoas na equipe.
Impacto: uma senha vazada abriria as 6 contas, entre elas e-mail, Instagram, agenda e banco. Ex-funcionários ainda entravam.
Solução: criei um cofre de senhas, uma senha diferente para cada conta e verificação em duas etapas. Revoguei todos os acessos antigos e deixei um checklist para a próxima saída.
Prova: as 6 contas pedem o código do celular, e nenhum ex-funcionário tem mais acesso.

## 5. Antivírus desatualizado e programas suspeitos
Causa: a atualização automática do antivírus estava desligada.
Problema: o antivírus estava sem atualizar havia mais de 90 dias, e havia 4 programas suspeitos instalados no notebook.
Impacto: o computador do financeiro não reconhecia ameaças recentes e rodava programas de origem desconhecida.
Solução: religuei a atualização automática, atualizei o antivírus e removi os programas suspeitos.
Prova: o antivírus mostra a última atualização em 28/11/2026, e a varredura completa não encontrou nenhuma ameaça.

## 6. Roteador com senha de fábrica
Causa: a operadora instalou e ninguém mexeu depois.
Problema: a senha da etiqueta funcionava, WPS e UPnP estavam ligados, o firmware era de 2018 e havia 5 portas abertas para a internet.
Impacto: quem lesse a etiqueta poderia desviar a equipe para sites falsos de banco.
Solução: troquei a senha, desliguei WPS e UPnP, atualizei o firmware e fechei as portas.
Prova: a senha da etiqueta é recusada e nenhuma porta responde de fora.

## 7. Câmeras abertas para a internet
Causa: o instalador deixou a senha padrão, e o UPnP abriu a porta sozinho.
Problema: a senha padrão funcionava, o firmware era de 2019 e as câmeras eram acessíveis pela internet.
Impacto: qualquer pessoa poderia ver os clientes ao vivo e apagar gravações.
Solução: troquei a senha, atualizei o firmware, fechei a porta e deixei o acesso só pelo aplicativo oficial.
Prova: tentei acessar pelo 4G, de fora da loja, e foi bloqueado.

## Como trabalhei
- Comecei só depois da autorização por escrito, que inclui a publicação anônima.
- Usei como referência o CIS Controls v8 (IG1) e o NIST CSF 2.0.
- Registrei cada achado com data, ação, teste e classificação de risco.
- Nenhum risco ficou para depois: os 7 foram resolvidos.
- Não vi nem anotei nenhuma senha: quem digitava era o titular da conta.

## Resultado
7 de 7 problemas resolvidos e testados em 2 visitas, sem nenhum risco adiado.
