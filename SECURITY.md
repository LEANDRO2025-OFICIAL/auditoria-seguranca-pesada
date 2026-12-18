# Segurança / Security

## Relatar uma vulnerabilidade
Use o recurso "Report a vulnerability" (Security advisories) deste repositório no GitHub. Não abra issue pública com detalhes de exploração. Resposta inicial em até 7 dias.

## Escopo e garantias
- A skill é só texto (`SKILL.md`): sem script, binário, comando de rede ou telemetria dentro dela.
- Os instaladores (`install.sh`, `install.ps1`) só copiam arquivos deste repositório para `~/.claude/skills/auditoria-seguranca-pesada`. Sem rede, sem sudo, sem coleta de dados. São curtos para você ler antes de rodar.
- O instalador só remove o que ele mesmo instalou (marcador `.installed-by-repo`) e faz backup de uma cópia anterior que não seja dele.
- Uma skill é instrução para o agente e pode conter prompt injection: leia o `SKILL.md` antes de instalar qualquer skill de terceiros, esta inclusive.

## Reporting a vulnerability
Use GitHub private vulnerability reporting for this repository. Do not open a public issue with exploit details. First reply within 7 days.

## Scope and guarantees
- The skill is plain text (`SKILL.md`): no script, binary, network call or telemetry inside it.
- The installers (`install.sh`, `install.ps1`) only copy files from this repository to `~/.claude/skills/auditoria-seguranca-pesada`. No network, no sudo, no data collection. They are short enough to read before running.
- The installer only removes what it installed itself (`.installed-by-repo` marker) and backs up a previous copy that is not its own.
- A skill is an instruction to the agent and can carry prompt injection: read `SKILL.md` before installing any third-party skill, this one included.
