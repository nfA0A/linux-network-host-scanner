# Linux Network Host Scanner (Active Discovery)

Ferramenta nativa em Shell Script desenvolvida para varredura ativa de sub-redes locais (Ping Sweep), mapeamento de ativos e detecção precoce de *Shadow IT* na infraestrutura de rede.

---

## 🎯 Objetivo do Projeto
Este script automatiza a descoberta de dispositivos online em um segmento de rede utilizando o protocolo ICMP de forma sequencial controlada por um loop. Ele avalia dinamicamente os códigos de retorno do Kernel (Exit Status) para validar a presença de hosts ativos e mapear o inventário local sem a necessidade de ferramentas externas ou dependências pesadas de terceiros.

## 🛠️ Tecnologias e Ferramentas Utilizadas
* **Shell Script (Bash):** Loop condicional e controle de fluxo iterativo.
* **ICMP Network Utility (`ping`):** Disparos de pacotes de eco controlados por volumetria (`-c`) e tempo limite (`-W`).
* **Kernel Exit Status (`$?`):** Interpolação binária de sucesso (`0`) ou falha (`1`/`2`) de comandos executados no nível de sistema.
* **Operadores Relacionais Aritméticos (`-le`):** Controle lógico numérico (*Less or Equal*).

## ⚠️ Análise de Engenharia e OpSec: O Ajuste de Threshold (`-W`)
Durante os testes de estresse em laboratório, o parâmetro de Timeout de resposta (`-W`) foi otimizado para **0.01 segundos** (10ms) visando acelerar drasticamente o tempo de varredura das 254 máscaras da sub-rede. No entanto, para implantação em cenários de produção de Cybersecurity IT, os seguintes trade-offs devem ser considerados:

1. **Falsos Negativos (Hosts Fantasmas):** Em ambientes Wi-Fi instáveis ou links de alta latência, o tempo de ida e volta do pacote (RTT) pode facilmente ultrapassar 10ms. Um timeout agressivo fará o scanner classificar um host ativo como offline, comprometendo a precisão da auditoria.
2. **Assinatura e Barulho no IDS/Firewall:** Disparar pings sequenciais em rajadas de milissegundos gera um volume de tráfego que bate perfeitamente com assinaturas de scanners de vulnerabilidades. Ferramentas de defesa (como Snort, Suricata ou Firewalls de Próxima Geração) bloquearão o IP do auditor e soarão alertas na consola do SOC por atividade de *Network Scanning*.

---

## 📋 Como Executar e Testar

1. **Ajuste a sua rede base no script (ex: `192.168.1` ou `10.0.2`):**
2. **Execute o scanner no terminal:**
   ```bash
   chmod +x scanner.sh
   ./scanner.sh
