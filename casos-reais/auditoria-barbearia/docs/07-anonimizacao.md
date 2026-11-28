# 07 · Checklist de anonimização

> Publicar um case de segurança com dados que identificam o cliente é, ironicamente, uma falha de segurança. E pode violar a LGPD e o termo assinado. Recrutador de segurança **olha isso**.

## Antes de qualquer publicação

### Identidade do negócio
- [ ] Nome da barbearia (inclusive em prints, abas do navegador, títulos de arquivo)
- [ ] Endereço, bairro, cidade pequena (use "região metropolitana de X" ou nada)
- [ ] CNPJ, telefone, @ do Instagram, domínio de e-mail
- [ ] Logotipo, fachada, interior reconhecível, espelhos com reflexo

### Pessoas
- [ ] Nomes do dono, equipe e ex-funcionário
- [ ] Rostos (inclusive em imagens das câmeras)
- [ ] Nomes de clientes na agenda, em prints do sistema

### Dados técnicos
- [ ] **SSID** (nome da rede Wi-Fi, que costuma ter o nome do negócio)
- [ ] IP público (identifica o endereço com boa precisão)
- [ ] Endereços MAC e números de série
- [ ] Modelo exato do roteador e do DVR **com versão de firmware vulnerável** (um atacante pode usar isso). Use "roteador da operadora" e "DVR de 4 canais"
- [ ] Senhas, mesmo as antigas, mesmo parciais
- [ ] Nomes de redes vizinhas (identificam a rua)
- [ ] Metadados de fotos (GPS no EXIF): remova com `exiftool -all= foto.jpg`

### O que pode ficar
- Porte (4 cadeiras), número de pessoas, faixa de clientes/mês
- Tipo de equipamento e de sistema (ex.: "Windows 10", "Android 9")
- Medições (dBm, Mbps), contagens, custos
- Prints **depois de recortar e desfocar** tudo da lista acima

## Validação automática

```bash
bash scripts/validar-publicacao.sh
```

O script procura: marcadores de exemplo, IPs, MACs, CNPJ, CPF, telefone, e-mail e palavras que você listar em `.termos-proibidos` (nome do negócio, nome da rua, nome do dono). Esse arquivo fica fora do Git.

## Última barreira

- [ ] Mostrar a página e o post ao dono e perguntar: *"Alguém que te conhece reconheceria a barbearia?"* Se sim, ajuste.
