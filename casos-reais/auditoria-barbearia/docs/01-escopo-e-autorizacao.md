# 01 · Escopo e autorização

> Regra número um de qualquer auditoria: **sem autorização por escrito, não existe auditoria, existe invasão.** Fazer varredura de rede ou testar senha em equipamento de terceiros sem permissão pode ser enquadrado na Lei 12.737/2012 (art. 154-A do Código Penal). Este documento protege você e o cliente.

## 1. Objetivo

Avaliar a situação básica de segurança e funcionamento da TI do estabelecimento, corrigir o que for aprovado pelo proprietário e entregar documentação para manutenção.

## 2. Dentro do escopo

| Área | O que será verificado | Tipo de teste |
|---|---|---|
| Inventário | Todos os equipamentos ligados à rede e usados no negócio | Varredura de descoberta (ping/ARP), inspeção visual |
| Wi-Fi | Cobertura, velocidade, criptografia, separação de redes | Medição passiva, configuração do roteador |
| Roteador | Senha de administrador, firmware, WPS, UPnP, portas abertas | Acesso ao painel com o dono presente |
| Câmeras / DVR | Senha, firmware, exposição à internet | Verificação de portas abertas no roteador e no DVR |
| Backup | Existência, frequência, local, teste de restauração | Entrevista + inspeção |
| Contas e senhas | Reuso, verificação em duas etapas, contas de ex-funcionários | Entrevista + revisão **com o titular digitando** |
| Antivírus e atualizações | Estado do Defender/antivírus, versão do sistema, programas suspeitos | Script somente leitura (`scripts/inventario-windows.ps1`) |

## 3. Fora do escopo

- **Maquininha de cartão / POS**: pertence à credenciadora e segue as regras dela (PCI DSS).
- **Celulares pessoais** dos funcionários (só o celular do caixa, que é da empresa).
- Qualquer teste de invasão, quebra de senha, ataque de negação de serviço ou engenharia social.
- Sistemas de terceiros (sistema de agendamento, banco): só configurações da conta do cliente, feitas por ele.

## 4. Regras de engajamento

1. **Eu nunca vejo ou anoto senhas.** O titular digita. Para medir reuso, pergunto "essa senha é igual ou parecida com outra?" e anoto só a resposta.
2. Toda mudança é **explicada antes e aprovada** pelo dono.
3. Antes de mudar configuração do roteador, faço **backup da configuração** (exportar arquivo) e anoto como voltar.
4. Senhas novas vão direto para o cofre do cliente. Não ficam no meu celular, e-mail ou caderno.
5. Evidências (prints, saídas de comando) ficam criptografadas na minha máquina e são **apagadas 90 dias** após a entrega, salvo pedido do cliente.
6. Horário de trabalho combinado para não atrapalhar atendimento.

## 5. Termo de autorização (imprimir e assinar em 2 vias)

---

**TERMO DE AUTORIZAÇÃO PARA AVALIAÇÃO DE TECNOLOGIA DA INFORMAÇÃO**

Eu, ______________________________________, CPF ____________________, responsável pelo estabelecimento ______________________________________, CNPJ ____________________, autorizo ______________________________________, CPF ____________________, a realizar avaliação dos equipamentos, da rede e das contas digitais utilizadas no estabelecimento, conforme o escopo descrito no documento "Escopo e Autorização", que recebi e li.

Declaro que:
1. Sou o responsável legal pelos equipamentos e pela rede avaliados, ou tenho autorização de quem é.
2. Fui informado(a) de que a avaliação inclui varredura de dispositivos conectados à rede e acesso às configurações do roteador e das câmeras, sempre com minha presença ou de pessoa indicada por mim.
3. Qualquer alteração será explicada e aprovada por mim antes de ser feita.

**Uso do caso para portfólio (marque uma opção):**
- [ ] Autorizo a publicação do caso **de forma anônima**, sem nome, endereço, imagens identificáveis ou qualquer dado que permita identificar o estabelecimento, as pessoas ou os clientes.
- [ ] Não autorizo a publicação.

Período: de ___/___/______ a ___/___/______.

Local e data: ______________________________

_______________________________ &nbsp;&nbsp;&nbsp;&nbsp; _______________________________
Responsável pelo estabelecimento &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Avaliador

---

> **Dica de mercado:** guarde a via assinada (foto em `evidencias/`). Se um recrutador perguntar "o cliente autorizou?", a resposta é "sim, por escrito, inclusive a publicação anônima". Isso mostra maturidade que pouca gente júnior tem.
