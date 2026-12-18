# Changelog

Formato baseado em [Keep a Changelog](https://keepachangelog.com/pt-BR/1.1.0/). Versionamento [SemVer](https://semver.org/lang/pt-BR/).

## [1.0.0] - 2026-12-17

### Adicionado
- Skill `auditoria-seguranca-pesada` (SKILL.md) enriquecida com passo a passo, checklists e exemplos.
- Instaladores `install.sh` (Linux/macOS) e `install.ps1` (Windows): idempotentes, sem sudo, sem rede, com `--uninstall` e `--dry-run`.
- `.claude-plugin/plugin.json` e `.claude-plugin/marketplace.json` para `/plugin marketplace add`.
- Workflow `validar.yml`: valida o frontmatter, o JSON do plugin, roda shellcheck e testa o instalador.
- README em português e inglês, CONTRIBUTING, modelos de issue, SECURITY e NOTICE.

---

## [1.0.0] - 2026-12-17 (English)

### Added
- `auditoria-seguranca-pesada` skill (SKILL.md) expanded with step-by-step, checklists and examples.
- `install.sh` (Linux/macOS) and `install.ps1` (Windows) installers: idempotent, no sudo, no network, with `--uninstall` and `--dry-run`.
- `.claude-plugin/plugin.json` and `.claude-plugin/marketplace.json` for `/plugin marketplace add`.
- `validar.yml` workflow: validates frontmatter and plugin JSON, runs shellcheck and tests the installer.
- README in Portuguese and English, CONTRIBUTING, issue templates, SECURITY and NOTICE.
