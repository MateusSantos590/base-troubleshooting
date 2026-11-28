# 04 · Relatório técnico

> ⚠️ Dados de exemplo. Substitua pelos achados reais antes de publicar.

| Campo | Valor |
|---|---|
| Cliente | Barbearia (anonimizado) · 4 cadeiras · 4 pessoas |
| Avaliador | Seu Nome |
| Período | Nov/2026 · 3 visitas · 9 h |
| Referências | CIS Controls v8 IG1 · NIST CSF 2.0 |
| Versão | 1.0 |

## 1. Sumário

Foram identificados **9 achados**: 2 críticos, 5 altos, 1 médio e 1 baixo. Os dois críticos permitiam acesso pela internet às câmeras e ao roteador, sem nenhum esforço técnico. Todos foram corrigidos e validados. A maturidade nos 7 controles avaliados passou de **2/21 (10)** para **18/21 (86)**.

| Controle | Antes | Depois | O que falta para 3 |
|---|---|---|---|
| Inventário | 0 | 3 | — |
| Wi-Fi e segmentação | 1 | 3 | — |
| Backup e restauração | 0 | 3 | — |
| Senhas e autenticação | 0 | 2 | Equipe usa o cofre, mas o WhatsApp Business ainda está em celular pessoal |
| Antivírus e atualizações | 1 | 2 | Tablet com Android sem suporte (troca prevista mar/2027) |
| Roteador | 0 | 3 | — |
| Câmeras / IoT | 0 | 2 | Fabricante não oferece verificação em duas etapas no app |

## 2. Inventário

| ID | Equipamento | Sistema | Situação inicial | Risco |
|---|---|---|---|---|
| A-01 | Notebook recepção | Windows 10 (sem suporte) | Defender desativado, admin sem senha | Crítico |
| A-02 | Celular do caixa | Android 11 | Sem bloqueio, apps fora da loja | Alto |
| A-03 | Roteador da operadora | Firmware 2022 | Senha de fábrica, WPS | Crítico |
| A-04 | DVR + 4 câmeras | Firmware 2021 | Senha padrão, porta exposta | Crítico |
| A-05 | Smart TV | Fabricante | Na rede interna | Médio |
| A-06 | Tablet check-in | Android 9 (sem suporte) | Conta de ex-funcionário | Alto |
| A-07 | Impressora térmica | — (USB) | — | Baixo |
| A-08 | Celular não identificado | Android | Na rede interna há meses | Alto |

**Observação:** o dono listou 3 equipamentos (notebook, roteador, câmeras). A varredura encontrou 8.

## 3. Achados

Formato de cada achado: **Descrição → Evidência → Risco (P × I) → Recomendação → Ação executada → Validação**.

### F-01 · Câmeras acessíveis pela internet com senha de fábrica · CRÍTICO (P3 × I3)
- **Descrição:** DVR com usuário e senha padrão do fabricante. UPnP ativo no DVR e no roteador abriu automaticamente a porta de serviço para a internet.
- **Evidência:** `evidencias/03-roteador-upnp.png`, `evidencias/05-dvr-login.png`
  ```
  UPnP: porta 37777/tcp → IP do DVR (criada automaticamente)
  Login com credencial padrão: aceito
  ```
- **Risco:** robôs varrem a internet atrás exatamente desse tipo de dispositivo. Acesso a imagens dos clientes (dado pessoal, LGPD), possibilidade de apagar gravações e de usar o DVR como ponto de entrada.
- **Recomendação:** CIS 4.7 (trocar contas padrão), 4.4 (firewall), 12.1.
- **Ação:** firmware atualizado; senha de 20 caracteres no cofre; UPnP desligado no DVR e no roteador; regra removida; acesso remoto apenas pelo app oficial (conexão de saída, sem porta aberta).
- **Validação:** de rede móvel, a porta não responde. App oficial funciona.

### F-02 · Roteador com senha de administrador de fábrica e WPS ativo · CRÍTICO (P3 × I3)
- **Descrição:** a senha do painel era a da etiqueta. WPS por PIN ativo.
- **Evidência:** `evidencias/03-roteador-login.png`, `evidencias/03-roteador-wps.png`
- **Risco:** quem passa pelo balcão lê a etiqueta. Com o painel, dá para trocar o DNS e mandar a equipe para páginas falsas de banco. O WPS por PIN pode ser quebrado em horas por quem estiver no alcance do sinal.
- **Ação:** backup da configuração; firmware atualizado; senha nova no cofre; WPS, UPnP e gerência remota desligados; DNS conferido.
- **Validação:** login com senha antiga falha; WPS aparece como desligado.

### F-03 · Rede única para clientes, caixa e câmeras · ALTO (P2 × I3)
- **Evidência:** 1 SSID, WPA2-PSK, senha de 8 dígitos escrita no espelho; 11 aparelhos de clientes conectados no momento.
- **Risco:** qualquer cliente alcançava o notebook financeiro e o DVR.
- **Ação:** rede interna (WPA2/WPA3, 20 caracteres), rede de clientes com isolamento ligado, QR code no balcão; câmeras retiradas da rede de clientes.
- **Validação:** de um celular na rede de clientes, ping e acesso ao notebook e ao DVR falham.

### F-04 · Nenhuma cópia de segurança · ALTO (P2 × I3)
- **Evidência:** Histórico de Arquivos desligado, nuvem não configurada, nenhuma cópia manual.
- **Risco:** perda total de agenda, cadastro e financeiro com um defeito, roubo ou ransomware.
- **Ação:** pasta de trabalho sincronizada com nuvem com histórico de versões (cópia 1, fora do local); Histórico de Arquivos em HD externo, conectado 1×/semana e guardado desconectado (cópia 2, isolada de ransomware).
- **Validação:** arquivo de teste apagado e restaurado das duas fontes, com o dono presente. Procedimento de 1 página entregue (`modelos/procedimento-backup.md`).

### F-05 · Senha única em todas as contas, sem verificação em duas etapas · ALTO (P2 × I3)
- **Evidência:** 5 contas críticas, 1 senha (padrão nome + ano). 0 de 5 com verificação em duas etapas. E-mail principal presente em 2 vazamentos públicos (Have I Been Pwned).
- **Ação:** cofre de senhas com coleção compartilhada; senhas únicas geradas; verificação em duas etapas por app nas 5 contas; códigos de recuperação impressos e guardados com o dono.
- **Validação:** login em cada conta pede o segundo fator.

### F-06 · Ex-funcionário com acesso ativo · ALTO (P2 × I3)
- **Evidência:** 5 usuários no agendamento para 4 pessoas; o mesmo ex-barbeiro ainda era administrador no Instagram; aparelho dele (A-08) no Wi-Fi interno.
- **Ação:** acessos revogados, senhas trocadas (a troca do Wi-Fi interno já derrubou o aparelho), checklist de saída criado (`modelos/checklist-saida-funcionario.md`).

### F-07 · Windows sem suporte e antivírus desativado · ALTO (P3 × I2)
- **Evidência:** `evidencias/02-notebook.txt`: Windows 10 22H2; Defender desligado por política aplicada por um "otimizador" baixado da internet; única conta com privilégio de administrador e sem senha.
- **Ação:** programa removido; políticas revertidas; varredura completa (nenhuma ameaça ativa); compatibilidade verificada (TPM 2.0 e processador suportado) e upgrade para Windows 11; conta diária sem privilégio + conta administrativa separada com senha no cofre.

### F-08 · Wi-Fi fraco no fundo · MÉDIO (P3 × I1)
- **Evidência:** roteador dentro de armário de metal; 2,4 GHz no canal 6 com 14 redes vizinhas; −81 dBm no fundo.
- **Ação:** roteador fora do armário, 1,8 m de altura; 5 GHz para a rede interna; 2,4 GHz no canal 1 (menos ocupado).
- **Resultado:** ver tabela abaixo.

| Ponto | dBm antes | dBm depois | Mbps antes | Mbps depois |
|---|---|---|---|---|
| Recepção | −48 | −42 | 180 | 410 |
| Cadeiras 1 e 2 | −61 | −51 | 92 | 330 |
| Cadeiras 3 e 4 | −72 | −57 | 31 | 210 |
| Fundo / estoque | −81 | −64 | 4 | 95 |

### F-09 · Nada documentado · BAIXO (P1 × I2)
- **Ação:** inventário, mapa de acessos, procedimento de backup e checklist de saída entregues em PDF. Caderno com senhas destruído na frente do dono.

## 4. Riscos aceitos

| Item | Motivo | Prazo de revisão |
|---|---|---|
| Tablet com Android 9 | Custo de troca; tablet isolado na rede de clientes e só abre o app de check-in | mar/2027 |
| WhatsApp Business em celular pessoal | Decisão do dono | Próxima revisão |

## 5. Recomendações de manutenção

- Mensal: conferir se o backup rodou (2 minutos).
- Trimestral: lista de dispositivos do roteador, atualizações de firmware.
- A cada saída de funcionário: checklist de saída no mesmo dia.
- Anual: nova avaliação rápida (1 visita).
