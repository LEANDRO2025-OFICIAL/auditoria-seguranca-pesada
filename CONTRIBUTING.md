# Como contribuir / Contributing

## Português

Obrigado por querer melhorar a `auditoria-seguranca-pesada`. Contribuições são bem-vindas.

1. Abra uma issue descrevendo o problema ou a ideia (use os modelos).
2. Faça um fork, crie um branch (`git checkout -b minha-melhoria`).
3. Edite `skills/auditoria-seguranca-pesada/SKILL.md` ou os instaladores. Regras:
   - Frontmatter válido: `name` igual ao nome da pasta, `description` curta e com gatilhos de uso.
   - Não inclua dados pessoais, de clientes ou segredos.
   - Não afirme capacidade que a skill não tem. Exemplos ilustrativos devem ser marcados como tais.
   - Sem travessão nos textos.
   - O instalador não pode usar rede nem sudo.
4. Rode localmente: `shellcheck install.sh` e `HOME=$(mktemp -d) ./install.sh && HOME=$HOME ./install.sh --uninstall`.
5. Atualize o `CHANGELOG.md` e abra o pull request.

Vulnerabilidades: não abra issue pública, veja [SECURITY.md](SECURITY.md).

## English

Thanks for helping improve `auditoria-seguranca-pesada`. Contributions are welcome.

1. Open an issue describing the problem or idea (use the templates).
2. Fork, create a branch (`git checkout -b my-improvement`).
3. Edit `skills/auditoria-seguranca-pesada/SKILL.md` or the installers. Rules:
   - Valid frontmatter: `name` equals the folder name, short `description` with trigger phrases.
   - No personal data, client data or secrets.
   - Do not claim capabilities the skill does not have. Mark illustrative examples as such.
   - No em dashes in text.
   - The installer must not use the network or sudo.
4. Run locally: `shellcheck install.sh` and `HOME=$(mktemp -d) ./install.sh && HOME=$HOME ./install.sh --uninstall`.
5. Update `CHANGELOG.md` and open the pull request.

Vulnerabilities: do not open a public issue, see [SECURITY.md](SECURITY.md).
