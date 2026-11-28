# 03 · Roteiro de campo

Guia de execução para cada visita. Marque cada item e salve as evidências em `evidencias/` com o nome indicado.

**Leve:** notebook com Nmap instalado, celular com WiFiAnalyzer (Android) ou similar, pendrive com os scripts, termo impresso (2 vias), fita crepe para marcar os pontos de medição, etiquetas para identificar equipamentos.

---

## Visita 1 · Diagnóstico (≈3 h)

### 1.1 Abertura (20 min)
- [ ] Explicar o que vai ser feito em 2 minutos, sem jargão
- [ ] Ler junto e assinar o termo (`docs/01`) → foto em `evidencias/00-termo.jpg`
- [ ] Perguntar: *"O que mais te incomoda na tecnologia hoje?"* (anote a frase exata, vira o gancho do case)
- [ ] Perguntar: *"Se o computador sumisse hoje, o que você perderia?"*
- [ ] Perguntar: *"Quem já trabalhou aqui e saiu nos últimos 12 meses?"*

### 1.2 Inventário (40 min)
- [ ] Pedir ao dono a lista do que ele acha que existe (anote, vai comparar)
- [ ] Inspeção física: notebook, celulares da empresa, roteador, DVR, TV, impressora, tablet
- [ ] Varredura da rede, **apenas na rede do cliente, com autorização**:
  ```bash
  bash scripts/varredura-rede.sh 192.168.0.0/24
  ```
  → `evidencias/01-varredura.txt`
- [ ] Para cada IP desconhecido: consultar fabricante pelo MAC, perguntar à equipe, olhar a lista de clientes DHCP no roteador
- [ ] Rodar no notebook (PowerShell como administrador, somente leitura):
  ```powershell
  Set-ExecutionPolicy -Scope Process Bypass
  .\scripts\inventario-windows.ps1
  ```
  → `evidencias/02-notebook.txt`
- [ ] Preencher `modelos/inventario.csv`

### 1.3 Roteador (30 min, com o dono ao lado)
- [ ] Testar se o painel aceita a senha da etiqueta (o dono digita)
- [ ] Anotar: modelo, versão do firmware, data do firmware
- [ ] Verificar: WPS, UPnP, redirecionamento de portas (port forwarding), DMZ, acesso remoto ao painel, DNS configurado
- [ ] Print de cada tela → `evidencias/03-roteador-*.png`
- [ ] Verificar portas abertas vistas de fora: no celular **com dados móveis**, acessar o IP público em portas comuns (80, 443, 8080, 37777, 554) ou usar o "Port Scan" do painel do roteador se houver
- [ ] **Não mudar nada ainda** (exceto se for crítico e o dono aprovar na hora)

### 1.4 Wi-Fi (30 min)
- [ ] Marcar 4 pontos com fita: recepção, meio do salão, fundo do salão, estoque/fundo
- [ ] Em cada ponto, 3 testes de velocidade (fast.com ou Speedtest) + sinal em dBm
  ```powershell
  .\scripts\wifi-windows.ps1 -Ponto "Recepcao"
  ```
- [ ] Anotar canais e quantidade de redes vizinhas em 2,4 e 5 GHz
- [ ] Anotar: quantos SSIDs, tipo de criptografia, onde a senha está exposta
- [ ] Preencher `modelos/medicao-wifi.csv` (colunas "antes")

### 1.5 Câmeras / DVR (20 min)
- [ ] Senha padrão aceita? (dono digita)
- [ ] Firmware e data
- [ ] P2P/nuvem ligado? UPnP ligado no DVR?
- [ ] Porta do DVR aparece no redirecionamento do roteador?

### 1.6 Contas e backup (30 min, conversa)
- [ ] Listar contas críticas: e-mail principal, Instagram, WhatsApp Business, sistema de agendamento, banco, nuvem
- [ ] Para cada uma: senha igual a outra? (sim/não) · verificação em duas etapas? · quem tem acesso?
- [ ] Usuários ativos no sistema de agendamento vs. equipe atual
- [ ] Onde estão: agenda, cadastro de clientes, planilha financeira? Existe cópia? Quando foi a última?
- [ ] Verificar e-mails da empresa em haveibeenpwned.com **com o titular ao lado**

### 1.7 Encerramento (10 min)
- [ ] Contar o que achou em linguagem simples: "encontrei X coisas, 2 são urgentes"
- [ ] Combinar data da visita 2 e o que precisa comprar

---

## Entre visitas
- [ ] Classificar cada achado (matriz em `docs/02`)
- [ ] Escrever `docs/04-relatorio-tecnico.md` e `docs/05-plano-de-acao.md`
- [ ] Escrever `docs/06-relatorio-executivo.md` e enviar ao dono para aprovação

---

## Visita 2 · Correções (≈4 h)

Ordem sugerida (do mais crítico e barato para o resto):

1. [ ] **Exportar backup da configuração do roteador** antes de qualquer mudança
2. [ ] Roteador: atualizar firmware, nova senha de administrador, desligar WPS, UPnP e acesso remoto ao painel, remover redirecionamentos desnecessários
3. [ ] Redes: rede interna (WPA2/WPA3, senha ≥ 16 caracteres), rede de clientes isolada (*guest* com "isolamento de clientes" ligado), câmeras fora da rede de clientes
4. [ ] Reposicionar roteador, ajustar canal 2,4 GHz, habilitar 5 GHz
5. [ ] DVR: firmware, senha forte, desligar UPnP, acesso remoto só pelo app oficial
6. [ ] Notebook: remover software suspeito, reativar Defender, varredura completa, atualizações, conta de uso diário **sem** privilégio de administrador
7. [ ] Gerenciador de senhas: criar cofre, cadastrar contas, trocar senhas (titular digita), ativar verificação em duas etapas, imprimir códigos de recuperação
8. [ ] Revogar acessos de ex-funcionários
9. [ ] Backup: configurar nuvem com versionamento + HD externo semanal
10. [ ] Novo print de cada configuração → `evidencias/10-depois-*.png`

---

## Visita 3 · Validação e treinamento (≈2 h)

- [ ] Repetir medições de Wi-Fi nos mesmos 4 pontos (colunas "depois")
- [ ] Repetir varredura: só aparecem dispositivos conhecidos?
- [ ] Do celular na rede de clientes: tentar acessar IP do notebook e do DVR → deve **falhar**
- [ ] Verificar de fora (dados móveis) que nenhuma porta do DVR responde
- [ ] **Teste de restauração**: apagar um arquivo de teste e restaurar do backup, com o dono olhando
- [ ] Treinamento de 30 min: golpe do PIX/falso suporte, phishing, como usar o cofre, o que fazer se suspeitar de algo
- [ ] Entregar PDF: inventário, mapa de acessos, procedimento de backup, checklist de saída de funcionário
- [ ] Pedir um depoimento curto (1–2 frases) e confirmar autorização de publicação anônima

## +30 dias
- [ ] Pedir prints: último backup, lista de dispositivos do roteador
- [ ] Perguntar se alguma mudança atrapalhou a rotina
