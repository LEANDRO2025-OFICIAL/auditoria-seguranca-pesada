<div align="center">

# auditoria-seguranca-pesada

**Bank-grade security audit and hardening workflow for Claude Code: 4 parallel auditors, fixes with tests, adversarial review and a report.**

[![License: MIT](https://img.shields.io/badge/license-MIT-green.svg)](LICENSE)
[![Version](https://img.shields.io/badge/version-1.0.0-blue.svg)](CHANGELOG.md)
[![Claude Code](https://img.shields.io/badge/Claude%20Code-compatible-orange.svg)](https://code.claude.com/docs/en/skills)
[![No network](https://img.shields.io/badge/network-none-lightgrey.svg)](SECURITY.md)
[![Validar](https://github.com/LEANDRO2025-OFICIAL/auditoria-seguranca-pesada/actions/workflows/validar.yml/badge.svg)](https://github.com/LEANDRO2025-OFICIAL/auditoria-seguranca-pesada/actions/workflows/validar.yml)

[Português](README.md) · [Instalar / Install](#install-in-one-command) · [SKILL.md](skills/auditoria-seguranca-pesada/SKILL.md)

</div>

---

## What it solves

- Software reaching production without a systematic security pass.
- "Looks fine" reviews: here every finding needs file:line and a one-sentence exploit.
- Fixes without tests that regress later.
- False sense of security: the skill always lists what is still missing (pentest, MFA, WAF, backups, privacy compliance).

## Before and after

Prompt: "review this app's security".

**Before**:
> The code looks secure. I recommend using HTTPS and validating inputs.

**After** (with the skill):
> HIGH | `src/api/orders.ts:57` | id lookup without org filter (IDOR) | org A user reads org B orders by changing the id | filter by (id, orgId).
> Fixed with a test: org A requests org B order → 404.

*Illustrative example of format.*

## Install in one command

Pick one option. None downloads anything beyond this repository.

**Option A: Claude Code plugin (marketplace)**

```
/plugin marketplace add LEANDRO2025-OFICIAL/auditoria-seguranca-pesada
/plugin install auditoria-seguranca-pesada@ls-agi-auditoria-seguranca-pesada
```

From the shell: `claude plugin marketplace add LEANDRO2025-OFICIAL/auditoria-seguranca-pesada` and `claude plugin install auditoria-seguranca-pesada@ls-agi-auditoria-seguranca-pesada`. As a plugin the skill is prefixed with the plugin name (`/auditoria-seguranca-pesada:auditoria-seguranca-pesada`), and Claude can also trigger it from the description.

**Option B: script (Linux and macOS)**

```bash
git clone https://github.com/LEANDRO2025-OFICIAL/auditoria-seguranca-pesada.git && cd auditoria-seguranca-pesada && ./install.sh
```

**Option B: script (Windows, PowerShell)**

```powershell
git clone https://github.com/LEANDRO2025-OFICIAL/auditoria-seguranca-pesada.git; cd auditoria-seguranca-pesada; powershell -ExecutionPolicy Bypass -File .\install.ps1
```

The script copies `skills/auditoria-seguranca-pesada` to `~/.claude/skills/auditoria-seguranca-pesada`. It is idempotent (safe to re-run), uses no sudo, no network, and backs up a previous copy that is not its own.

Options: `--dry-run` (preview only), `--dir DIR` (another skills folder), `--uninstall` (uninstalls). Windows: `-DryRun`, `-Dir`, `-Uninstall`.

**Option C: manual install (no script)**

```bash
mkdir -p ~/.claude/skills/auditoria-seguranca-pesada
cp -R skills/auditoria-seguranca-pesada/. ~/.claude/skills/auditoria-seguranca-pesada/
```

Windows (PowerShell): `New-Item -ItemType Directory -Force $HOME\.claude\skills\auditoria-seguranca-pesada; Copy-Item -Recurse -Force skills\auditoria-seguranca-pesada\* $HOME\.claude\skills\auditoria-seguranca-pesada`

To uninstall manually, delete the `~/.claude/skills/auditoria-seguranca-pesada` folder. Restart Claude Code or open a new session to load the skill.

## Step-by-step usage

1. Install (above) and open Claude Code.
2. Check the skill loaded: it should show in Claude Code's skill list.
3. Use one of these commands or prompts:

1. **`run auditoria-seguranca-pesada on this project`**
   Runs phases 0 to 5: recon, 4 auditors, fixes, adversarial review, delivery and the what's-missing list.
2. **`only phase 1 of auditoria-seguranca-pesada, fix nothing`**
   Runs the 4 read-only auditors and returns the findings table.
3. **`run the adversarial review (phase 3) on this diff`**
   A fresh reviewer gets only the diff and looks for what breaks production, incomplete fixes and leaks.

4. Read the checklist at the end of the task and, if you like, adapt `SKILL.md` to your workflow (it is a text file).

## FAQ

**Is this a pentest?**
No. It is an AI-assisted code and configuration audit. It does not replace an independent pentest or a specialist.

**Does it install a scanner or send my code anywhere?**
No. The skill is text. The Claude Code agent runs commands, with the permissions you grant.

**Can I use it on third-party systems?**
Only with authorization. It is meant for your own software or software you are authorized to audit.

**Does it work without subagents?**
Yes: the model runs the 4 audits in sequence, same structure.

**How do I uninstall?**
`./install.sh --uninstall`.

## Security

- **What it does:** the skill is plain text (`SKILL.md`) that instructs the agent. The installers only copy files from this repository into `~/.claude/skills/`.
- **What it does not do:** no network calls, no telemetry, does not ask for or send secrets, no sudo, installs no packages.
- **Good practice:** read `SKILL.md` and `install.sh` before running. A skill is an instruction to the agent and can carry prompt injection if it comes from an untrusted source.
- Vulnerabilities: see [SECURITY.md](SECURITY.md).

## Credits and licenses

Original workflow, no third-party code incorporated. Vocabulary follows common vulnerability categories (OWASP, general public knowledge), no text copied. See [NOTICE.md](NOTICE.md).

Repository license: MIT, Copyright (c) 2026 LS AGI Brasil. See [LICENSE](LICENSE).

## Contributing

Issues and pull requests are welcome. See [CONTRIBUTING.md](CONTRIBUTING.md) and the issue templates. Version history is in [CHANGELOG.md](CHANGELOG.md).

## Like it? Give it a star

If the skill saved you time, a star helps other people find it. Tell us in the issues how you use it.

⭐ **[Star this repo](https://github.com/LEANDRO2025-OFICIAL/auditoria-seguranca-pesada)**

<sub>Maintained by LS AGI Brasil.</sub>
