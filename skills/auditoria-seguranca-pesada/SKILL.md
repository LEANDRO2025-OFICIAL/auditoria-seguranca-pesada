---
name: "auditoria-seguranca-pesada"
description: "Auditoria e endurecimento de segurança em nível bancário de qualquer software: 4 auditores em paralelo, correção, revisão adversarial e relatório. Use antes de publicar ou ao pedir segurança. English: bank-grade security audit and hardening workflow (4 parallel auditors, fixes, adversarial review, report)."
---

# Auditoria de segurança pesada

## Início rápido (passo a passo)

1. Abra o Claude Code na pasta do projeto que será auditado (em um branch, com tudo commitado).
2. Peça: "rode a auditoria-seguranca-pesada neste projeto".
3. O agente executa as fases 0 a 5 abaixo. Confirme os pontos que pedem aprovação (backup, qualquer mudança em produção, deploy).
4. Ao final você recebe: tabela de achados, correções com teste, revisão adversarial e a lista do que ainda falta (Fase 5).

Pré-requisitos: um repositório git, e a capacidade de rodar subagentes (Claude Code). Em chat sem subagentes, o próprio modelo faz as 4 auditorias em sequência; a estrutura é a mesma.

Escopo: auditoria de código e configuração. A skill não faz teste de invasão em sistemas de terceiros nem varredura de rede. Só audite software seu ou que você tenha autorização para auditar.

Objetivo: nenhum software vai para produção, ou recebe cliente, sem passar por esta rotina. Mentalidade de atacante, não de revisor gentil. Nada de "parece ok": cada achado precisa de arquivo:linha e de um exploit concreto em 1 frase.

Verdade a dizer ao usuário sempre: sistema impenetrável não existe. Bancos chegam perto com camadas (defesa em profundidade), monitoramento e pentest externo. Esta skill entrega a parte de código e configuração; o resto vai no plano final.

## Quando usar
- Antes de qualquer deploy de produto novo ou mudança grande.
- Quando o usuário pedir segurança, blindagem, pentest, auditoria.
- Ao encontrar qualquer sinal de abuso (conta estranha, tentativa de login suspeita).

## Fase 0. Reconhecimento (o orquestrador faz, 5 min)
- Stack, onde roda (ex.: Railway, Vercel, Render), banco (ex.: Postgres gerenciado, SQLite), quem chama o quê (cron, webhooks).
- Repo público ou privado. Se público e for produto comercial: propor privado imediatamente (cartão de decisão).
- Variáveis de ambiente presentes em produção (só nomes, nunca valores; ler com script que imprime só metadados).
- Contas e dados existentes em produção (só leitura). Procurar contas de teste ou hostis.
- Backup antes de qualquer mudança em produção.

## Fase 1. Quatro auditores em paralelo (agentes novos, nunca fork, modelo sonnet, só leitura)
Cada um recebe briefing curto com o caminho do app e devolve no máximo 40 linhas no formato:
`SEVERIDADE | arquivo:linha | defeito | exploit em 1 frase | correção em 1 frase`

1. Acesso: sessão em toda rota e server action, licença, isolamento por organização (IDOR), papéis, cookie, login (limite, enumeração), cron com segredo, CSRF, redirect aberto.
2. Entrada: SQL bruto, SSRF (fetch ou navegador para URL vinda do usuário ou do banco), XSS (href javascript:, HTML perigoso), upload, abuso de IA (tamanho, quantidade, custo), validação zod, injeção em exportações (ICS, CSV).
3. Segredos e exposição: segredos no código e no histórico git inteiro, chaves com valor padrão no código, criptografia (IV, AAD, rotação), o que o repo público revela, bundle do cliente, logs com PII, Dockerfile e .dockerignore.
4. Infra e abuso: headers (CSP, HSTS, Permissions-Policy, COOP, CORP, X-Powered-By), limite de requisições e de onde vem o IP (X-Forwarded-For forjável), DoS (paginação, consultas pesadas, conexões abertas), erros vazando detalhes, trilha de auditoria, MFA, contêiner como root, healthcheck, backup do banco real.

## Fase 2. Correção (agentes EXEC sonnet em paralelo, arquivos disjuntos)
- Dividir por área sem sobreposição de arquivos (ex: robô ou integrações; APIs; auth, headers e infra). Cada briefing lista os arquivos permitidos e proíbe git.
- Ordem: crítico, alto, depois médio. Todo conserto com teste que falharia sem ele.
- Regras fixas de endurecimento:
  - Falhar fechado: segredo ausente bloqueia, nunca libera. Comparação de segredo com timingSafeEqual.
  - Chave de criptografia sem valor padrão no código.
  - Allowlist de hosts para qualquer navegação ou fetch que leve credencial.
  - Toda consulta por id também filtra pela organização do usuário.
  - Ação destrutiva ou financeira exige papel dono; parada de emergência qualquer membro aciona, só o dono libera.
  - Limite de requisições por usuário e organização, nunca pelo primeiro X-Forwarded-For.
  - Bloqueio de login por e-mail+IP e por IP, nunca só por e-mail (evita trancar a vítima).
  - Hash de senha scrypt com custo OWASP e rehash no login.
  - Mensagem de erro genérica ao cliente; detalhe só no log do servidor.
  - href de dado externo só http/https.
  - Contêiner sem root; .dockerignore com .env*.
  - Trilha de auditoria append-only (trigger bloqueia UPDATE e DELETE).
  - Cadastro público fechado até haver verificação de e-mail e CAPTCHA.
- Verificar: typecheck, testes, build.

## Fase 3. Revisão adversarial (1 agente CRIT novo, modelo forte)
- Recebe só o diff e o contexto de produção, nunca as conclusões do orquestrador.
- Procura: o que quebra produção depois do deploy, correção incompleta ou contornável, vazamento.
- Corrigir os itens marcados com !! antes do PR.

## Fase 4. Entrega
- PR em rascunho com tabela de achados (severidade, status), o que foi corrigido e o que falta.
- Deploy só com backup feito e com a aprovação do usuário; depois conferir no ar: saúde, rotas protegidas (401, 307), headers presentes.
- Registrar nas notas do projeto (ex.: CLAUDE.md ou docs/seguranca.md) os fatos novos. Nunca registrar segredos.

## Fase 5. O que falta para nível bancário (sempre listar ao usuário)
- Pentest externo por empresa independente, antes do primeiro cliente pagante.
- MFA (TOTP) obrigatório para dono e dono do sistema.
- WAF e proteção DDoS na borda (ex: um proxy de borda na frente da hospedagem).
- Limite de requisições compartilhado (Redis ou banco), não em memória.
- Monitoramento e alerta de eventos (login suspeito, muitos 401, troca de licença).
- Backup automático criptografado do banco com restauração testada.
- LGPD: base legal, política de privacidade, registro de tratamento, encarregado.
- Revisão jurídica de automações em portais públicos (robô de lances).
- Dependências: Dependabot e npm audit no CI.
- Repetir esta skill a cada release grande.

## Modelo de achado

    SEVERIDADE: ALTA
    ONDE: src/api/orders.ts:57
    DEFEITO: consulta por id sem filtrar pela organização do usuário (IDOR)
    EXPLOIT: usuário da org A lê pedidos da org B trocando o id na URL
    CORREÇÃO: filtrar por (id, orgId) e devolver 404 quando não bater
    TESTE: usuário A pede pedido da org B → 404
    STATUS: corrigido em <commit> | pendente

## Exemplo de relatório final (formato)

| # | Severidade | Onde | Defeito | Status |
|---|---|---|---|---|
| 1 | Crítica | `src/auth/login.ts:31` | comparação de segredo com `===` | corrigido + teste |
| 2 | Alta | `src/api/orders.ts:57` | IDOR | corrigido + teste |
| 3 | Média | `next.config.js` | sem CSP | corrigido |
| 4 | Baixa | `Dockerfile` | contêiner como root | pendente |

Depois da tabela: o que foi corrigido, o que ficou de fora e por quê, e a lista da Fase 5. (Os valores acima são só um modelo de formato.)

## Checklist de saída (antes de dizer "seguro o bastante")

- [ ] Nenhum achado crítico ou alto em aberto.
- [ ] Cada correção tem teste que falharia sem ela.
- [ ] typecheck, testes e build passam (saída lida nesta sessão).
- [ ] A revisão adversarial rodou com agente novo, recebendo só o diff.
- [ ] Nenhum segredo apareceu em log, relatório ou commit.
- [ ] A lista da Fase 5 foi entregue ao usuário.

## Limites honestos

- Auditoria assistida por IA reduz risco, mas não o elimina e não substitui pentest independente nem revisão de um especialista.
- A skill é instrução em texto. Ela não instala scanner nenhum: quem roda comandos é o agente, com as permissões que você der. Revise as permissões antes de aceitar comandos em produção.
- "Nível bancário" descreve o rigor do roteiro, não uma certificação.
