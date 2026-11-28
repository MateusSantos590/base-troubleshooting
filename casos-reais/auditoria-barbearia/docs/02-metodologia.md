# 02 · Metodologia

## 1. Por que essas referências

| Referência | Por que usei | O que ela dá ao case |
|---|---|---|
| **CIS Controls v8, IG1** | É o "mínimo obrigatório" para empresas pequenas sem equipe de TI: 56 salvaguardas priorizadas | Uma régua reconhecida pelo mercado, em vez de "achei que estava ruim" |
| **NIST CSF 2.0** | Organiza o trabalho em 6 funções e tem um guia específico para pequenas empresas | Estrutura o plano de ação de forma que qualquer gestor entende |
| **Cartilha CERT.br** | Referência brasileira, em português, com linguagem acessível | Material para treinar a equipe |
| **LGPD** | A barbearia trata dados pessoais de clientes (nome, telefone, histórico) | Justifica o backup e o controle de acesso em termos legais |

## 2. Os 7 controles avaliados

| # | Controle | Salvaguardas CIS v8 IG1 relacionadas | Função NIST CSF 2.0 |
|---|---|---|---|
| 1 | Inventário de equipamentos | 1.1 inventário de ativos · 1.2 tratar ativos não autorizados · 2.1 inventário de software | Identificar |
| 2 | Wi-Fi e segmentação | 12.1 infraestrutura atualizada · 3.12 segmentar dados sensíveis¹ | Proteger |
| 3 | Backup e restauração | 11.1 processo de recuperação · 11.2 backup automático · 11.3 proteger backups · 11.4 cópia isolada | Recuperar |
| 4 | Senhas e autenticação | 5.2 senhas únicas · 5.3 desativar contas inativas · 6.1/6.2 conceder e revogar acesso · 6.3/6.5 MFA | Proteger |
| 5 | Antivírus e atualizações | 7.3/7.4 atualização automática · 10.1 antimalware · 10.2 atualização de assinaturas | Proteger / Detectar |
| 6 | Configuração do roteador | 4.1 configuração segura · 4.6 gerenciar com segurança · 4.7 trocar contas padrão | Proteger |
| 7 | Câmeras e IoT | 4.7 contas padrão · 4.4/4.5 firewall · 12.1 | Proteger |

¹ 3.12 é IG2 no CIS. Incluí porque, no contexto (cliente no mesmo Wi-Fi do financeiro), o custo é zero e o risco é alto. Registrar quando você sai da régua mostra critério, não descuido.

## 3. Régua de maturidade (0 a 3)

| Nível | Nome | Critério objetivo |
|---|---|---|
| 0 | Inexistente | Não há o controle |
| 1 | Informal | Existe, mas depende de alguém lembrar; nada escrito |
| 2 | Implementado | Funciona de forma automática ou padronizada, mas nunca foi testado |
| 3 | Verificado | Implementado + testado na minha frente + documentado para o cliente |

**Pontuação final** = soma dos 7 controles ÷ 21 × 100.

> Por que 0–3 e não 0–10? Porque cada nível tem um critério verificável. Com escala de 10 pontos, a nota vira opinião. Um recrutador técnico vai perguntar "por que 7 e não 8?". Com 0–3, a resposta é "porque a restauração foi testada".

## 4. Classificação de risco

Risco = **Probabilidade × Impacto**, cada um de 1 a 3.

| | Impacto 1 (incômodo) | Impacto 2 (perda de dinheiro ou dados) | Impacto 3 (operação para / dano legal) |
|---|---|---|---|
| **Probabilidade 3** (explorável hoje, sem esforço) | Médio | Alto | **Crítico** |
| **Probabilidade 2** (exige alguma condição) | Baixo | Médio | Alto |
| **Probabilidade 1** (improvável) | Baixo | Baixo | Médio |

**Exemplo de raciocínio (F-01, câmeras):** porta aberta para a internet + senha de fábrica = qualquer robô que varre a internet entra (P=3). Acesso a imagens de clientes + porta de entrada para a rede (I=3). → **Crítico**.

## 5. Priorização do plano de ação

Ordem de execução = **risco primeiro, depois custo e esforço**. Itens críticos de custo zero (trocar senha do roteador) vão no mesmo dia. Itens que dependem de compra (HD externo) entram na visita seguinte.

## 6. Limitações (seja honesto, isso conta pontos)

- Avaliação de configuração, não teste de invasão.
- Medições de Wi-Fi feitas em um único horário; o pico de uso pode ser diferente.
- Contas em serviços de terceiros foram revisadas pelo titular, eu não tive acesso direto.
- Revisão de 30 dias foi remota, baseada em prints enviados pelo dono.
