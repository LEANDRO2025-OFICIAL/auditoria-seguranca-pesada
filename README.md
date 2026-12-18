<div align="center">

# auditoria-seguranca-pesada

**Auditoria e endurecimento de segurança com roteiro de nível bancário para Claude Code: 4 auditores em paralelo, correção com teste, revisão adversarial e relatório.**

[![License: MIT](https://img.shields.io/badge/license-MIT-green.svg)](LICENSE)
[![Version](https://img.shields.io/badge/version-1.0.0-blue.svg)](CHANGELOG.md)
[![Claude Code](https://img.shields.io/badge/Claude%20Code-compatible-orange.svg)](https://code.claude.com/docs/en/skills)
[![No network](https://img.shields.io/badge/network-none-lightgrey.svg)](SECURITY.md)
[![Validar](https://github.com/LEANDRO2025-OFICIAL/auditoria-seguranca-pesada/actions/workflows/validar.yml/badge.svg)](https://github.com/LEANDRO2025-OFICIAL/auditoria-seguranca-pesada/actions/workflows/validar.yml)

[English](README.en.md) · [Instalar / Install](#instalação-em-um-comando) · [SKILL.md](skills/auditoria-seguranca-pesada/SKILL.md)

</div>

---

## O que resolve

- Software indo para produção sem uma passada sistemática de segurança.
- Revisão "parece ok": aqui cada achado exige arquivo:linha e um exploit em 1 frase.
- Correções sem teste, que voltam a quebrar.
- Falsa sensação de segurança: a skill sempre lista o que ainda falta (pentest, MFA, WAF, backup, LGPD).

## Antes e depois

Pedido: "revise a segurança deste app".

**Antes**:
> O código parece seguro. Recomendo usar HTTPS e validar entradas.

**Depois** (com a skill):
> ALTA | `src/api/orders.ts:57` | consulta por id sem filtrar a organização (IDOR) | usuário da org A lê pedidos da org B trocando o id | filtrar por (id, orgId).
> Corrigido com teste: org A pede pedido da org B → 404.

*Exemplo ilustrativo de formato.*

## Instalação em um comando

Escolha uma opção. Nenhuma baixa nada além deste repositório.

**Opção A: plugin do Claude Code (marketplace)**

```
/plugin marketplace add LEANDRO2025-OFICIAL/auditoria-seguranca-pesada
/plugin install auditoria-seguranca-pesada@ls-agi-auditoria-seguranca-pesada
```

Pela linha de comando: `claude plugin marketplace add LEANDRO2025-OFICIAL/auditoria-seguranca-pesada` e `claude plugin install auditoria-seguranca-pesada@ls-agi-auditoria-seguranca-pesada`. Como plugin, a skill aparece com o prefixo do plugin (`/auditoria-seguranca-pesada:auditoria-seguranca-pesada`), e o Claude também a aciona pelo gatilho da descrição.

**Opção B: script (Linux e macOS)**

```bash
git clone https://github.com/LEANDRO2025-OFICIAL/auditoria-seguranca-pesada.git && cd auditoria-seguranca-pesada && ./install.sh
```

**Opção B: script (Windows, PowerShell)**

```powershell
git clone https://github.com/LEANDRO2025-OFICIAL/auditoria-seguranca-pesada.git; cd auditoria-seguranca-pesada; powershell -ExecutionPolicy Bypass -File .\install.ps1
```

O script copia `skills/auditoria-seguranca-pesada` para `~/.claude/skills/auditoria-seguranca-pesada`. É idempotente (pode rodar várias vezes), não usa sudo, não usa rede e faz backup de uma cópia anterior que não seja dele.

Opções: `--dry-run` (só mostra), `--dir DIR` (outra pasta de skills), `--uninstall` (desinstala). Windows: `-DryRun`, `-Dir`, `-Uninstall`.

**Opção C: instalação manual (sem rodar script)**

```bash
mkdir -p ~/.claude/skills/auditoria-seguranca-pesada
cp -R skills/auditoria-seguranca-pesada/. ~/.claude/skills/auditoria-seguranca-pesada/
```

Windows (PowerShell): `New-Item -ItemType Directory -Force $HOME\.claude\skills\auditoria-seguranca-pesada; Copy-Item -Recurse -Force skills\auditoria-seguranca-pesada\* $HOME\.claude\skills\auditoria-seguranca-pesada`

Para desinstalar manualmente, apague a pasta `~/.claude/skills/auditoria-seguranca-pesada`. Reinicie o Claude Code ou abra uma nova sessão para carregar a skill.

## Uso passo a passo

1. Instale (acima) e abra o Claude Code.
2. Confira que a skill carregou: ela deve aparecer na lista de skills do Claude Code.
3. Use um destes comandos ou prompts:

1. **`rode a auditoria-seguranca-pesada neste projeto`**
   Executa as fases 0 a 5: reconhecimento, 4 auditores, correção, revisão adversarial, entrega e lista do que falta.
2. **`só a fase 1 da auditoria-seguranca-pesada, sem corrigir nada`**
   Roda os 4 auditores somente leitura e entrega a tabela de achados.
3. **`rode a revisão adversarial (fase 3) neste diff`**
   Um revisor novo recebe só o diff e procura o que quebra produção, correção incompleta e vazamento.

4. Leia o checklist no fim da tarefa e, se preferir, ajuste o `SKILL.md` ao seu fluxo (é um arquivo de texto).

## Perguntas frequentes

**Isso é um pentest?**
Não. É uma auditoria de código e configuração assistida por IA. Não substitui pentest independente nem especialista.

**Instala algum scanner ou envia meu código para fora?**
Não. A skill é texto. Quem roda comandos é o agente do Claude Code, com as permissões que você der.

**Posso usar em sistema de terceiros?**
Só com autorização. A skill é para software seu ou que você esteja autorizado a auditar.

**Funciona sem subagentes?**
Sim: o modelo faz as 4 auditorias em sequência, com a mesma estrutura.

**Como desinstalo?**
`./install.sh --uninstall`.

## Segurança

- **O que faz:** a skill é só texto (`SKILL.md`) que instrui o agente. Os instaladores só copiam arquivos deste repositório para `~/.claude/skills/`.
- **O que não faz:** não faz chamada de rede, não tem telemetria, não pede nem envia segredos, não usa sudo, não instala pacotes.
- **Boa prática:** leia o `SKILL.md` e o `install.sh` antes de rodar. Uma skill é instrução para o agente, e por isso pode carregar prompt injection se vier de fonte não confiável.
- Vulnerabilidades: veja [SECURITY.md](SECURITY.md).

## Créditos e licenças

Roteiro autoral, sem código de terceiros incorporado. Referências de vocabulário: categorias comuns de vulnerabilidade (OWASP, de domínio público como conhecimento geral), sem texto copiado. Veja [NOTICE.md](NOTICE.md).

Licença do repositório: MIT, Copyright (c) 2026 LS AGI Brasil. Veja [LICENSE](LICENSE).

## Como contribuir

Issues e pull requests são bem-vindos. Veja [CONTRIBUTING.md](CONTRIBUTING.md) e os modelos de issue. O histórico de versões está no [CHANGELOG.md](CHANGELOG.md).

## Gostou? Dê uma estrela

Se a skill economizou seu tempo, uma estrela no repositório ajuda outras pessoas a encontrá-la. Conte nos issues como você a usa.

⭐ **[Dar uma estrela](https://github.com/LEANDRO2025-OFICIAL/auditoria-seguranca-pesada)**

<sub>Mantido pela LS AGI Brasil.</sub>
