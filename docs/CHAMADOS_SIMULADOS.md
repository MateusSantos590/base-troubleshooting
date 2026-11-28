# Chamados simulados com diagnóstico e solução

[← Voltar ao início](../README.md) · [Método](METODO.md) · [Modelo de chamado](MODELO_CHAMADO.md) · [Casos práticos](CASOS_PRATICOS.md)

> **Em uma frase:** 15 chamados escritos como chegariam a um Service Desk, cada um com o raciocínio de diagnóstico, a solução, a validação e o registro pronto para copiar.

> [!IMPORTANT]
> **Estes chamados são simulados.** Pessoas, setores, equipamentos e resultados são fictícios e foram escritos para treino. Nenhum deles foi executado em laboratório, e nenhum veio de um atendimento real. Os procedimentos vêm dos guias da base, que continuam com status **Não executado** no [plano de validação](VALIDACAO.md). Os "resultados simulados" mostram o que o técnico veria se o cenário fosse real; não provam que o procedimento funciona numa máquina de verdade.

## Como usar esta página

Diferente dos [casos práticos](CASOS_PRATICOS.md), que escondem o gabarito para você tentar antes, aqui o chamado já vem resolvido do começo ao fim. Use para ver **como fica um registro completo**.

1. Leia só o **relato** e pare. Escreva sua primeira pergunta e sua hipótese.
2. Compare com a tabela de testes: cada linha muda o que você acredita sobre o problema.
3. Confira o registro final. Ele separa o que foi **feito**, o que foi **visto** e o que é **hipótese**, como pede o [modelo de chamado](MODELO_CHAMADO.md).

## Visão geral

| Chamado | Relato do usuário | Guia | Desfecho |
|---|---|---|---|
| [SIM-01](#sim-01) | "Minha impressão travou e nada sai" | [KB-02](../guias/kb-02-documento-preso-na-fila.md) | Resolvido no N1 |
| [SIM-02](#sim-02) | "O Wi-Fi não aceita minha senha" | [KB-04](../guias/kb-04-wifi-nao-conecta.md) | Resolvido no N1 |
| [SIM-03](#sim-03) | "Cabo ligado e sem internet, só na minha mesa" | [KB-08](../guias/kb-08-ip-169-254.md) | Encaminhado ao N2 |
| [SIM-04](#sim-04) | "O computador está lentíssimo" | [KB-09](../guias/kb-09-computador-lento.md) | Encaminhado (causa fora do computador) |
| [SIM-05](#sim-05) | "Disco cheio, não consigo salvar" | [KB-10](../guias/kb-10-pouco-espaco-em-disco.md) | Resolvido no N1 |
| [SIM-06](#sim-06) | "O Outlook não abre" | [KB-12](../guias/kb-12-outlook-nao-abre.md) | Resolvido, em acompanhamento |
| [SIM-07](#sim-07) | "Meus e-mails ficam na Caixa de Saída" | [KB-13](../guias/kb-13-outlook-nao-envia-recebe.md) | Resolvido no N1 |
| [SIM-08](#sim-08) | "A VPN dá erro de conformidade" | [KB-14](../guias/kb-14-vpn-nao-conecta.md) | Encaminhado ao N2 |
| [SIM-09](#sim-09) | "Minha senha expirou e estou em casa" | [KB-17](../guias/kb-17-senha-esquecida-ou-expirada.md) | Resolvido no N1 |
| [SIM-10](#sim-10) | "Troquei de celular e perdi o autenticador" | [KB-29](../guias/kb-29-mfa-autenticador.md) | Resolvido no N1 |
| [SIM-11](#sim-11) | "Chegam pedidos de aprovação que não fiz" | [KB-29](../guias/kb-29-mfa-autenticador.md), [KB-30](../guias/kb-30-email-suspeito.md) | Incidente de segurança |
| [SIM-12](#sim-12) | "O segundo monitor está sem sinal" | [KB-19](../guias/kb-19-segundo-monitor.md) | Resolvido no N1 |
| [SIM-13](#sim-13) | "O OneDrive mostra um X vermelho" | [KB-22](../guias/kb-22-onedrive-sincronizacao.md) | Resolvido no N1 |
| [SIM-14](#sim-14) | "A unidade S: pede senha toda hora" | [KB-23](../guias/kb-23-pasta-de-rede.md) | Resolvido no N1 |
| [SIM-15](#sim-15) | "A atualização do Windows falha sempre" | [KB-25](../guias/kb-25-windows-update.md) | Encaminhado ao N2 |

Cinco dos quinze terminam em encaminhamento e um fica em acompanhamento. Isso é proposital: reconhecer o limite e encaminhar bem faz parte do trabalho.

---

<a id="sim-01"></a>
## SIM-01 · Impressão travada

**Relato:** "Mandei o relatório do trimestre para a impressora do corredor e não saiu nada. Mandei de novo e também não saiu. Já tem uns vinte minutos." (Karina, Financeiro)

**Triagem:** um usuário, uma impressora compartilhada, impacto médio (precisa do relatório numa reunião às 15h).

| Teste | Resultado simulado | Leitura |
|---|---|---|
| Imprimir uma página de texto simples | Sai normalmente | A impressora e o caminho até ela funcionam |
| Abrir a fila da impressora | Três trabalhos da Karina; o primeiro está "Imprimindo" há 20 minutos, com 312 páginas | O problema está no primeiro documento, não na impressora |
| Conferir se há trabalhos de outras pessoas | Nenhum | O cancelamento não afeta ninguém |

**Diagnóstico:** o primeiro arquivo, grande e com muitas imagens, ocupa a fila e segura os dois reenvios. É uma hipótese forte, sustentada pelo teste da página simples. A causa dentro do arquivo não foi investigada.

**Solução:** cancelar só os três trabalhos da Karina, junto com ela, e reenviar o relatório em dois blocos de páginas. O serviço de impressão não foi reiniciado.

**Validação:** o primeiro bloco saiu em poucos minutos, o segundo também, e a Karina confirmou o conteúdo.

**Registro:**

~~~text
Título: Impressora do corredor - documento grande trava a fila
Escopo: um usuário, fila compartilhada sem outros trabalhos
Testes: página simples imprime; fila com 3 trabalhos do usuário, o primeiro com 312 páginas
Ação: cancelados só os trabalhos do usuário; reenvio em dois blocos
Validação: ambos os blocos impressos, usuário confirmou
Observação: spooler não reiniciado. Se repetir com o mesmo arquivo, registrar o programa de origem e encaminhar
Status: resolvido
~~~

**Aprendizado:** a página simples separa "problema da impressora" de "problema do documento" em um minuto. Reiniciar o spooler teria resolvido talvez o sintoma, mas teria afetado todo mundo e escondido a causa.

---

<a id="sim-02"></a>
## SIM-02 · Wi-Fi recusa a credencial

**Relato:** "Cheguei de manhã e o notebook não entra no Wi-Fi da empresa. Fica pedindo usuário e senha e dá erro. Troquei minha senha ontem à tarde." (Rafael, Comercial)

**Triagem:** um usuário, um notebook. O celular dele conecta na mesma rede, então a rede e a conta funcionam.

| Teste | Resultado simulado | Leitura |
|---|---|---|
| Modo avião e rádio Wi-Fi | Desligado e ligado, respectivamente | O rádio está bem |
| A rede aparece na lista? | Sim, nome correto | Não é problema de alcance |
| Mensagem exata | "Não foi possível conectar a esta rede" após pedir a credencial | Falha na autenticação, não na navegação |
| Rafael digita a credencial com calma, vendo a tela | Na primeira tentativa o Caps Lock estava ativo; na segunda o Windows pediu a credencial de novo | O erro tem duas camadas: digitação e credencial antiga guardada |

**Diagnóstico:** o Windows estava tentando entrar com a credencial salva antes da troca de senha. A tentativa digitada com o Caps Lock ligado reforçou a falha. O técnico não viu nem pediu a senha em nenhum momento.

**Solução:** Rafael desligou o Caps Lock e digitou a credencial atual quando o Windows pediu. O perfil da rede não foi removido, porque o guia pede orientação da TI para isso.

**Validação:** conectou e abriu a intranet e um site externo.

**Registro:**

~~~text
Título: Wi-Fi corporativo - recusa credencial após troca de senha
Escopo: um notebook; celular do mesmo usuário conecta
Mensagem: "Não foi possível conectar a esta rede"
Teste: credencial redigitada pelo usuário; Caps Lock ativo na 1a tentativa
Ação: usuário digitou a credencial atual quando solicitado; perfil mantido
Validação: intranet e site externo abertos
Observação: nenhuma senha foi vista ou registrada
Status: resolvido
~~~

**Aprendizado:** troca de senha recente é a primeira pergunta de qualquer falha de login. O próximo passo, se não funcionasse, seria o [KB-16](../guias/kb-16-conta-bloqueada.md) para descartar bloqueio.

---

<a id="sim-03"></a>
## SIM-03 · Cabo ligado, endereço 169.254

**Relato:** "Mudei de mesa na segunda. O cabo está plugado, a luzinha acende, mas aparece 'sem internet'. Os colegas ao lado estão normais." (Bianca, Atendimento)

**Triagem:** um usuário, uma mesa nova. Colegas funcionam, então o escopo é este ponto de rede ou este computador.

| Teste | Resultado simulado | Leitura |
|---|---|---|
| `ipconfig` | Adaptador Ethernet com `169.254.x.x` e sem gateway | O computador não recebeu endereço do DHCP |
| `ipconfig /all` | `DHCP Habilitado: Sim` | O computador está configurado corretamente para pedir endereço |
| Enlace físico | Luz do cabo acesa; cabo passa pela canaleta até a parede | O link existe, mas isso não prova que a porta entrega rede |
| `ipconfig /renew`, combinado com Bianca e com o técnico presencial | Erro de tempo esgotado; continua em `169.254.x.x` | O DHCP não responde para esse computador |
| O notebook da Bianca em outra mesa | Recebe endereço normal | O notebook está bem. O problema é o ponto de rede da mesa nova |

**Diagnóstico:** hipótese: a porta da parede da mesa nova não está ativa ou está configurada na rede errada. O teste do notebook em outro ponto sustenta a hipótese, mas só a equipe de rede confirma.

**Solução no N1:** nenhuma definitiva. A Bianca trabalhou temporariamente em uma mesa livre. Não foi definido IP fixo, para não correr o risco de conflito.

**Encaminhamento ao N2 (equipe de rede):**

~~~text
Resumo: ponto de rede da mesa 14 (andar 2) não entrega DHCP
Impacto: um usuário, alternativa temporária em outra mesa
Início: mudança de mesa na segunda-feira
Testes: 169.254.x.x no adaptador Ethernet; DHCP habilitado; /renew sem resposta;
        o mesmo notebook recebe endereço no ponto da mesa 9
Hipótese em aberto: porta desativada ou na rede errada no switch
Ações no equipamento: nenhuma configuração alterada
Pedido: verificar a porta da mesa 14 e ativar conforme o padrão
Próxima atualização: informar a usuária até o fim do dia
~~~

**Aprendizado:** levar o mesmo equipamento a outro ponto separa "equipamento" de "ponto de rede" com um único teste.

---

<a id="sim-04"></a>
## SIM-04 · Lentidão que não é do computador

**Relato:** "O computador está lentíssimo desde cedo. Tudo demora a abrir." (Eduardo, Compras)

**Triagem:** o primeiro cuidado é descobrir o que exatamente está lento. Ao perguntar, Eduardo corrige: "Na verdade é o sistema de pedidos. O Excel e o Word abrem normal."

| Teste | Resultado simulado | Leitura |
|---|---|---|
| Delimitar a lentidão | Só o sistema de pedidos, que roda no navegador | O Windows em si não está lento |
| Gerenciador de Tarefas durante a lentidão | CPU em 12%, memória em 48%, disco em 3% | O computador está ocioso. Não há recurso saturado |
| Outro computador acessando o mesmo sistema | Também lento, com tempo de resposta parecido | O gargalo está no caminho até o sistema ou no próprio servidor |
| Outro site externo no computador do Eduardo | Abre rápido | A internet em geral está boa |

**Diagnóstico:** o problema não está no computador. A hipótese é lentidão no servidor do sistema ou na rede interna até ele.

**Solução no N1:** nenhuma mudança no computador, o que evita mexer onde não havia problema. Eduardo foi avisado de que a causa está fora da máquina dele e de que ele pode continuar com outras tarefas.

**Encaminhamento:** ao N2 e ao responsável pelo sistema de pedidos, com os testes comparativos. Os guias [KB-09](../guias/kb-09-computador-lento.md) e [KB-20](../guias/kb-20-sistema-web.md) cobrem o raciocínio.

**Registro:**

~~~text
Título: Sistema de pedidos lento para vários usuários
Escopo: dois computadores testados, ambos lentos só nesse sistema
Testes: CPU/memória/disco baixos; outros sites rápidos; mesmo sintoma em outra máquina
Ação: nenhuma alteração local
Hipótese em aberto: servidor ou rede interna
Status: encaminhado; usuário informado de que a causa não é o computador dele
~~~

**Aprendizado:** "o computador está lento" muitas vezes significa "um sistema está lento". Dez segundos olhando o Gerenciador de Tarefas evitam limpeza, reinício e reinstalação inúteis.

---

<a id="sim-05"></a>
## SIM-05 · Disco cheio por causa da nuvem

**Relato:** "Aparece 'espaço insuficiente' quando salvo arquivos. Preciso entregar uma planilha hoje." (Larissa, Planejamento)

**Triagem:** um usuário, impacto alto pelo prazo. Pergunta de abertura: qual unidade e se ela usa OneDrive.

| Teste | Resultado simulado | Leitura |
|---|---|---|
| Configurações → Sistema → Armazenamento | Unidade C: com 1,2 GB livres de 237 GB | O aviso é verdadeiro |
| Categorias que mais ocupam | Pasta do OneDrive com 96 GB; Downloads com 22 GB | Dois candidatos |
| Revisar com a Larissa | Ela autoriza apagar vídeos de treinamento já assistidos em Downloads. A pasta do OneDrive é o trabalho dela | O que apagar fica sob decisão dela |
| Estado dos arquivos do OneDrive | Quase todos baixados no computador | O disco guarda uma cópia local de tudo o que está na nuvem |

**Diagnóstico:** confirmado: disco quase cheio. A pasta sincronizada é a maior ocupação, porque os arquivos estão todos baixados.

**Solução:** apagar apenas os vídeos autorizados em Downloads (cerca de 14 GB), liberar o que a limpeza nativa do Windows classifica como arquivos temporários e usar a opção do OneDrive de liberar espaço local nas pastas antigas. Nenhum arquivo foi apagado da nuvem. O guia pede essa distinção porque apagar em pasta sincronizada pode apagar na nuvem também.

**Validação:** a Larissa salvou a planilha e conferiu que os arquivos antigos continuam visíveis no OneDrive, agora sob demanda.

**Registro:**

~~~text
Título: Disco C: quase cheio, usuário não consegue salvar
Testes: 1,2 GB livres; OneDrive 96 GB local; Downloads 22 GB
Ação: vídeos de treinamento removidos com autorização; temporários do Windows;
      liberação de espaço local no OneDrive (arquivos continuam na nuvem)
Validação: espaço livre acima de 25 GB; arquivo salvo
Status: resolvido. Acompanhar se o espaço voltar a encher rápido (se sim, N2)
~~~

**Aprendizado:** "liberar espaço" e "apagar" são ações diferentes na nuvem. Perguntar antes de apagar é o que impede a perda de dados.

---

<a id="sim-06"></a>
## SIM-06 · Outlook que não abre

**Relato:** "Clico no Outlook e ele fica na tela de abertura e fecha. Preciso ver a agenda para uma reunião daqui a uma hora." (Henrique, Diretoria)

**Triagem:** um usuário, urgência alta, sem alternativa de agenda fora dele. O webmail abre normalmente, então a conta está bem.

| Teste | Resultado simulado | Leitura |
|---|---|---|
| Confirmar a versão | Outlook clássico | O modo seguro se aplica |
| Procurar janela oculta com `Alt + Tab` | Nenhuma | Não há diálogo esperando resposta |
| Fechar tudo com segurança | Gerenciador de Tarefas mostra um processo preso; Henrique não tinha rascunhos | Segurança para encerrar |
| `outlook.exe /safe` | Abre | Indício de suplemento ou configuração |
| Desativar suplementos, um por vez, com autorização | Ao desativar o suplemento de assinatura digital de terceiros, a abertura normal volta | Forte indício daquele suplemento |

**Diagnóstico:** o suplemento de assinatura é o principal suspeito. O guia lembra que o modo seguro é evidência e não prova: o isolamento um por vez é o que sustenta a conclusão. Ainda não se sabe por que ele passou a falhar.

**Solução:** o suplemento ficou desativado e Henrique abriu o Outlook normalmente a tempo da reunião. Nenhum arquivo de dados nem perfil foi tocado.

**Registro e acompanhamento:**

~~~text
Título: Outlook clássico fecha ao abrir
Testes: abre em modo seguro; abre normal com o suplemento de assinatura desativado
Ação: suplemento desativado com autorização; arquivos de dados e perfil intactos
Validação: abertura normal, agenda acessada
Pendência: pedir ao N2 a atualização ou reinstalação do suplemento, para o usuário voltar a assinar
Status: resolvido (contorno) e em acompanhamento. Próximo contato em 3 dias úteis
~~~

**Aprendizado:** o chamado está resolvido para o usuário, mas a causa não. Registrar isso com clareza evita marcar como "concluído" algo que ainda vai voltar.

---

<a id="sim-07"></a>
## SIM-07 · E-mails parados na Caixa de Saída

**Relato:** "Escrevi uns e-mails importantes e todos estão na Caixa de Saída. Não sai nada." (Patrícia, Jurídico)

**Triagem:** um usuário, Outlook clássico, internet funcionando.

| Teste | Resultado simulado | Leitura |
|---|---|---|
| Rede e mensagem de erro | Navegação normal; o Outlook não mostra erro | Não é falha de rede |
| Guia Enviar/Receber → Trabalhar Offline | Ativado | Candidato mais simples e barato de testar |
| Desativar o modo offline | Os e-mails saem | Causa encontrada |
| Perguntar a causa | Patrícia clicou no botão sem perceber ao arrastar o mouse | Sem indício de falha técnica |

**Diagnóstico:** confirmado: modo offline ativado. Teste e efeito aconteceram na mesma ação.

**Solução:** desativar o modo offline. O técnico orientou a Patrícia a **não reenviar** as mensagens, porque elas já estavam na fila e sairiam sozinhas.

**Validação:** a Caixa de Saída esvaziou, e a Patrícia recebeu uma mensagem de teste enviada para o próprio endereço.

**Registro:**

~~~text
Título: Outlook - mensagens presas na Caixa de Saída
Teste: "Trabalhar Offline" ativado
Ação: modo offline desativado
Validação: Caixa de Saída vazia; mensagem de teste recebida
Observação: usuária orientada a não reenviar para evitar duplicatas. Sem conteúdo de e-mails no registro
Status: resolvido
~~~

**Aprendizado:** comece pelo teste mais barato. Se o webmail também falhasse, o caminho seria outro (encaminhar ao N2 com o código do erro).

---

<a id="sim-08"></a>
## SIM-08 · VPN e erro de conformidade

**Relato:** "Estou em home office. A VPN conecta, pede o código do celular e depois dá um erro dizendo que meu dispositivo não está em conformidade." (Gustavo, TI interna)

**Triagem:** um usuário, trabalho remoto, impacto alto (sem acesso aos sistemas internos).

| Teste | Resultado simulado | Leitura |
|---|---|---|
| Internet sem a VPN | Sites públicos abrem | A conectividade está boa |
| Perfil de VPN e relógio | Perfil autorizado; data e hora corretas | Os erros comuns de configuração estão descartados |
| Etapa da falha, com o Gustavo autenticando sozinho | Login e MFA passam; o erro aparece ao montar o túnel | A senha e o MFA funcionam. A recusa vem de uma regra de segurança |
| Mensagem exata | "Dispositivo não está em conformidade" | Tabela do KB-14: erro de conformidade |

**Diagnóstico:** hipótese: o notebook deixou de cumprir uma exigência de segurança (por exemplo, uma atualização pendente). O N1 não vê a política de conformidade, então não confirma qual regra falhou.

**Conduta:** o guia manda **parar** e não contornar. Não foi desativada nenhuma proteção nem ignorado o alerta.

**Encaminhamento ao N2 (segurança e endpoint):**

~~~text
Resumo: VPN recusa o túnel por não conformidade do dispositivo
Impacto: um usuário em home office sem acesso a sistemas internos
Testes: internet ok sem VPN; perfil correto; relógio correto; login e MFA ok;
        falha na montagem do túnel com a mensagem de conformidade
Hipótese em aberto: regra de conformidade não atendida (ex.: atualização pendente)
Ações no equipamento: nenhuma
Alternativa temporária: sistemas acessíveis pelo navegador sem VPN, conforme a política
Pedido: verificar o estado de conformidade do dispositivo e orientar a correção
Próxima atualização: até o fim do expediente
~~~

**Aprendizado:** quando o erro é uma regra de segurança, "fazer conectar" de qualquer jeito é pior que não conectar. Registrar a etapa exata da falha ajuda o N2 a ir direto ao ponto.

---

<a id="sim-09"></a>
## SIM-09 · Senha expirada em casa

**Relato:** "Hoje o notebook disse que minha senha expirou e agora não consigo entrar. Estou em casa." (Marcela, RH)

**Triagem:** um usuário, impacto alto. Perguntas de abertura: a mensagem diz "expirou" ou "incorreta", e como ela entra (senha, PIN ou biometria).

| Teste | Resultado simulado | Leitura |
|---|---|---|
| Mensagem exata | "Sua senha expirou" | É expiração por política, não esquecimento |
| Método de entrada | Senha; o PIN do notebook também deixou de funcionar | Consistente com a troca pendente da senha da conta |
| Portal oficial de autoatendimento | Disponível; os dados de recuperação dela estão atualizados | O usuário pode se autoatender |

**Diagnóstico:** confirmado: senha vencida pela política da empresa.

**Solução:** o técnico guiou a Marcela, por telefone, pelo portal oficial. Ela criou a nova senha sozinha. Ele não viu, pediu nem anotou nenhuma senha ou código.

**Passo extra:** o guia manda combinar a atualização da senha nos outros lugares onde ela estava salva. A Marcela lembrou do e-mail no celular e do aplicativo de mensagens da empresa. Atualizou os dois logo depois, antes que a senha antiga tentasse entrar em segundo plano e bloqueasse a conta (o que levaria ao [KB-16](../guias/kb-16-conta-bloqueada.md)).

**Validação:** login no notebook e no webmail, celular sincronizando.

**Registro:**

~~~text
Título: Senha expirada - usuária em home office
Mensagem: "Sua senha expirou"
Ação: orientação pelo portal de autoatendimento; usuária criou a nova senha
Pós-ação: orientada a atualizar a senha no celular e no aplicativo de mensagens
Validação: login no notebook e webmail; celular sincronizando
Observação: nenhuma senha vista, pedida ou registrada
Status: resolvido
~~~

**Aprendizado:** a troca de senha só termina quando os dispositivos antigos também a recebem.

---

<a id="sim-10"></a>
## SIM-10 · Celular novo e o autenticador

**Relato:** "Comprei um celular novo e instalei o aplicativo autenticador, mas o código não funciona e não consigo entrar." (Tiago, Logística)

**Triagem:** um usuário. A pergunta decisiva: o celular antigo ainda está com ele?

| Teste | Resultado simulado | Leitura |
|---|---|---|
| Celular antigo disponível? | Sim, ainda liga e tem o autenticador funcionando | Há um caminho de migração simples |
| O código do celular novo | O app novo não tem a conta da empresa cadastrada | O código que aparece pertence a outra conta, por isso é recusado |
| Relógio do celular novo | Data e hora automáticas ligadas | Descarta erro de horário |

**Diagnóstico:** o novo aplicativo nunca foi vinculado à conta. O problema é cadastro, não defeito.

**Solução:** com o celular antigo ainda funcionando, o Tiago entrou em **Informações de segurança** (`mysignins.microsoft.com/security-info`), adicionou o celular novo, testou o login com ele e só depois removeu o antigo. O técnico acompanhou sem ver o código e sem pedir aprovação de notificação.

**Validação:** login completo com o celular novo, com o método antigo removido.

**Registro:**

~~~text
Título: MFA - celular novo sem a conta cadastrada
Testes: celular antigo ainda funcional; horário do celular novo automático
Ação: novo método cadastrado pelo usuário (autoatendimento); antigo removido depois do teste
Validação: login completo com o celular novo
Observação: identidade confirmada pelo procedimento da empresa; nenhum código passou pelo suporte
Status: resolvido
~~~

**Aprendizado:** a ordem importa: adicionar o novo, testar e só então remover o antigo. Fazer o inverso deixaria o Tiago sem acesso e levaria ao caso do passo 5 do [KB-29](../guias/kb-29-mfa-autenticador.md).

---

<a id="sim-11"></a>
## SIM-11 · Aprovações de MFA que ninguém pediu

**Relato:** "Desde as 7h chegam notificações no celular pedindo para aprovar um login, mas não estou tentando entrar em nada. Já apareceram umas oito." (Débora, Financeiro)

**Triagem:** o relato é um sinal de alerta por si só. O guia determina que, nessa situação, a pessoa **nega** e a segurança é acionada.

| Teste | Resultado simulado | Leitura |
|---|---|---|
| Débora aprovou alguma? | "Aprovei uma, sem querer, ainda no escuro, achando que era o meu login do notebook" | Pode haver uma sessão aberta por terceiros |
| Há algum e-mail suspeito nos últimos dias? | Ela lembra de um aviso de "verificação de conta" e de ter digitado a senha numa página que pareceu igual à da empresa | Indício de senha capturada por phishing |
| Pedir a ela para "aprovar uma de teste" | Não feito: o guia proíbe | O N1 nunca pede aprovação para teste |

**Diagnóstico:** hipótese forte: o golpista tem a senha da Débora e está repetindo o login até ela aprovar (fadiga de MFA). A aprovação já ocorrida torna isso um incidente real, não um alarme falso.

**Conduta imediata:**

1. Orientar a Débora a negar todos os pedidos novos.
2. Acionar a segurança na hora, informando o horário aproximado da aprovação.
3. Trocar a senha pelo caminho oficial ([KB-17](../guias/kb-17-senha-esquecida-ou-expirada.md)), por ela mesma, de um dispositivo confiável.
4. Registrar a hipótese do phishing e pedir que ela reporte a mensagem pelo canal oficial ([KB-30](../guias/kb-30-email-suspeito.md)).

O N1 não tenta investigar a conta, encerrar sessões nem avaliar danos. Isso é da segurança.

**Registro:**

~~~text
Título: [SEGURANÇA] Aprovações de MFA não solicitadas, uma aprovada
Quando: a partir de 07h; aprovação ~07h20 (horário aproximado)
Contexto: usuária relata ter digitado a senha em página de "verificação de conta" recebida por e-mail
Ações: pedidos negados; segurança acionada; senha trocada pelo caminho oficial
Hipótese: senha capturada por phishing, fadiga de MFA (não confirmada)
Evidências: no canal interno da segurança
Status: encaminhado à segurança. Nenhuma senha ou código registrado aqui
~~~

**Aprendizado:** em segurança, a velocidade do aviso vale mais do que a certeza. A conclusão da investigação não é do N1.

---

<a id="sim-12"></a>
## SIM-12 · Segundo monitor sem sinal

**Relato:** "O monitor extra da minha mesa ficou preto hoje. Sempre funcionou." (Vinícius, Engenharia)

**Triagem:** um usuário, impacto baixo (o monitor principal funciona). Conexão por dock USB-C.

| Teste | Resultado simulado | Leitura |
|---|---|---|
| Ligado? Menu do monitor aparece? | Aparece "Sem sinal" na entrada HDMI 1 | O monitor está bem e não recebe vídeo |
| Entrada selecionada | O cabo está na HDMI 2, mas o monitor estava na HDMI 1 | A entrada não corresponde ao cabo |
| `Win + P` | Estava em "Somente tela do PC" | Segunda causa possível, mas só a entrada já explica o "sem sinal" |

**Diagnóstico:** confirmado: entrada errada no monitor. Alguém trocou a entrada pelos botões (a limpeza da mesa na véspera foi a hipótese do Vinícius, sem confirmação).

**Solução:** selecionar a HDMI 2 pelos botões do monitor. Em seguida, o modo de projeção foi ajustado para "Estender" com `Win + P`, que era o uso habitual dele.

**Validação:** imagem estável nos dois monitores por alguns minutos de uso.

**Registro:**

~~~text
Título: Segundo monitor sem sinal
Testes: "Sem sinal" na entrada HDMI 1; cabo na HDMI 2; projeção em "somente tela do PC"
Ação: entrada corrigida; projeção em "Estender"
Validação: imagem estável nos dois monitores
Status: resolvido
~~~

**Aprendizado:** duas causas podiam coexistir. Corrigir uma, testar e só então ir para a outra mostra qual delas realmente contava.

---

<a id="sim-13"></a>
## SIM-13 · OneDrive com X vermelho

**Relato:** "Tem um X vermelho na pasta Propostas do OneDrive e o arquivo novo não aparece no meu outro computador." (Camila, Comercial)

**Triagem:** um arquivo, não toda a pasta.

| Teste | Resultado simulado | Leitura |
|---|---|---|
| Ícone da bandeja | "Há problemas de sincronização" | O problema é pontual |
| `onedrive.com` no navegador | O arquivo novo não aparece; os antigos sim | O problema está no computador que envia |
| Exibir problemas de sincronização | Arquivo `Proposta: Cliente "Alfa" v2.docx` com motivo "o nome contém caracteres não permitidos" | Causa identificada |
| Sincronização pausada? | Não | Descartado |
| Espaço no disco e na nuvem | Suficiente nos dois | Descartado |

**Diagnóstico:** confirmado: o nome do arquivo tem dois-pontos e aspas duplas, caracteres proibidos no OneDrive.

**Solução:** renomear para `Proposta Cliente Alfa v2.docx`. Sem redefinir o OneDrive, que é o último recurso do guia.

**Validação:** o X sumiu, o arquivo apareceu na web e no outro computador da Camila.

**Registro:**

~~~text
Título: OneDrive - arquivo não sincroniza (X vermelho)
Teste: motivo "nome contém caracteres não permitidos"; arquivo ausente na web
Ação: arquivo renomeado sem caracteres proibidos; OneDrive não redefinido
Validação: arquivo visível na web e no segundo computador
Status: resolvido
~~~

**Aprendizado:** ler o motivo antes de agir. A redefinição teria sido trabalho inútil e arriscado para um problema de nome.

---

<a id="sim-14"></a>
## SIM-14 · Unidade de rede que pede senha sempre

**Relato:** "A unidade S: do compartilhamento da equipe pede usuário e senha toda vez que abro. Troquei minha senha na semana passada." (Fernando, Planejamento)

**Triagem:** um usuário; colegas abrem a pasta normalmente.

| Teste | Resultado simulado | Leitura |
|---|---|---|
| Duplo clique na unidade | Janela pedindo credencial | A pasta responde. Não é caminho não encontrado |
| `net use` | `S:` aponta para o caminho correto, status OK | O mapeamento está certo |
| Caminho direto em `Win + R` | Mesmo pedido de credencial | Não é problema da letra |
| `nslookup` do nome do servidor | Devolve um endereço IP | O DNS está bem |
| Gerenciador de Credenciais | Entrada antiga para o servidor | A credencial salva é de antes da troca de senha |

**Diagnóstico:** o Windows guarda a senha antiga para o servidor e a oferece sempre. Os testes mostram que servidor, rota e nome funcionam, então a credencial salva é a explicação que sobra. O pedido de senha parou depois de removê-la, o que confirma.

**Solução:** Fernando removeu a credencial antiga e entrou de novo com os dados atuais, digitados por ele. O técnico não pediu a senha e não salvou credencial de outra pessoa.

**Validação:** a unidade abriu sem pedir senha, inclusive depois de reiniciar o computador.

**Registro:**

~~~text
Título: Unidade S: pede credencial repetidamente após troca de senha
Testes: net use ok; caminho direto pede credencial; DNS ok; credencial antiga salva
Ação: credencial antiga removida; usuário reentrou com a atual
Validação: unidade abre; teste repetido após reinício
Status: resolvido
~~~

**Aprendizado:** a mensagem diz se o problema é de caminho ou de permissão. Aqui o caminho funcionava e só a credencial estava velha, o que poupou o servidor de qualquer investigação.

---

<a id="sim-15"></a>
## SIM-15 · Windows Update que falha sempre

**Relato:** "A atualização do Windows falha toda vez e fica pedindo reinício. Já fiz isso várias vezes." (Sérgio, Contabilidade)

**Triagem:** um usuário, impacto baixo agora, mas o computador fica sem correções de segurança.

| Teste | Resultado simulado | Leitura |
|---|---|---|
| Mensagem e histórico | Mesma atualização falhando 4 vezes com `0x800F0922` | Falha repetida com o mesmo código |
| Reiniciar de verdade | "Iniciar → Energia → Reiniciar" com o trabalho salvo; falha de novo | O reinício não resolveu |
| Espaço livre | 58 GB livres | Não é falta de espaço comum |
| Solucionador de problemas do Windows Update | Relata que "não foi possível identificar o problema" | Sem causa clara na ferramenta nativa |
| Tentar com rede estável (cabo) | Falha com o mesmo código | Afasta oscilação de rede |

**Diagnóstico:** hipótese: componentes do Windows Update corrompidos ou uma condição do sistema que o N1 não enxerga. O código aparece no dicionário de erros como falha de instalação, geralmente ligada à conexão com o serviço ou ao espaço na partição do sistema. A causa específica não foi confirmada.

**Conduta:** o guia proíbe scripts de reset encontrados na internet e a desinstalação por conta própria. O N1 parou ali.

**Encaminhamento ao N2:**

~~~text
Resumo: a mesma atualização falha 4x com 0x800F0922
Impacto: um usuário; computador sem a atualização de segurança
Testes: reinício completo; 58 GB livres; solucionador sem causa; cabo estável
Hipótese em aberto: componentes do Update corrompidos ou limitação da partição do sistema
Ações no equipamento: nenhuma alteração. Nenhum script de reset foi usado
Pedido: reparar o Windows Update ou os arquivos do sistema, com autorização
Próxima atualização: confirmar com o Sérgio a janela de manutenção
~~~

**Aprendizado:** esgotar os testes do guia e encaminhar com o código e o histórico é um bom resultado. Fazer o que o N1 não tem autorização para fazer seria o erro.

---

## O que os 15 chamados mostram

| Padrão | Chamados |
|---|---|
| A primeira pergunta redefiniu o problema | SIM-04, SIM-10 |
| O teste mais barato achou a causa | SIM-07, SIM-12 |
| A causa estava na credencial antiga salva | SIM-02, SIM-14, SIM-09 |
| O N1 parou no limite e encaminhou com evidências | SIM-03, SIM-08, SIM-11, SIM-15 |
| Resolvido para o usuário, mas com causa em aberto | SIM-06 |

Em quase todos, o diagnóstico andou mais rápido porque alguém mediu o tamanho do problema antes de mexer: um usuário ou vários, o computador ou o sistema, o caminho ou a credencial.

## Seu próximo passo

Escolha três chamados, esconda a tabela de testes e escreva o que você perguntaria e testaria. Depois compare. Os [casos práticos](CASOS_PRATICOS.md) fazem o mesmo exercício com gabarito escondido.
