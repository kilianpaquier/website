---
date: 2026-12-13
description: Marketplaces, plugins, APM, quelques outils pour partager skills, agents, hooks, et _tutti quanti_
layout: bundle
outputs: ["Reveal"]
tags:
  - AI
title: Partager ses composants IA
---

{{< svg src="https://raw.githubusercontent.com/primer/octicons/main/icons/package-24.svg" remote="true" width="125" height="125" >}}
{id="logo"}

# {{% param "title" %}}

---

{{% section %}}

## Composants

---

```mermaid
---
config:
  htmlLabels: false
  themeVariables:
    fontSize: 20px
  flowchart:
    nodeSpacing: 20
    rankSpacing: 30
    wrappingWidth: 320
    minNodeWidth: 320
---
flowchart LR
    instructions["`**Instructions**
      Comportement et pratiques de vos agents`"]
    mcp["`**Serveur MCP**
      Communication avec des outils externes (enfin presque)`"]
    commands["`**Commande (ou Prompt)**
      Un prompt au travers d'un simple /hey`"]
    hooks["`**Hook**
      Du déterminisme dans le cycle de vie des agents`"]
    agents["`**Agent**
      Des comportements spécialisés pour certaines tâches`"]
    skills["`**Skill**
      Des recettes, blah blah, au travers d'un simple /hey`"]
    lsp["`**Serveur LSP**
      Analyse du code, interactions, **exactement** comme un IDE`"]
    monitors["`**Monitor**
      Supervision en arrière-plan
      (ça vend du rêve hein ?)`"]

    instructions ~~~ mcp
    commands ~~~ hooks
    agents ~~~ skills
    lsp ~~~ monitors

    classDef done fill:#fbefff,stroke:#c297ff,stroke-width:2px,color:#1f2328
    classDef accent fill:#ddf4ff,stroke:#54aeff,stroke-width:2px,color:#1f2328
    classDef danger fill:#ffebe9,stroke:#ff8182,stroke-width:2px,color:#1f2328
    classDef success fill:#dafbe1,stroke:#4ac26b,stroke-width:2px,color:#1f2328
    classDef sponsors fill:#ffeff7,stroke:#ff80c8,stroke-width:2px,color:#1f2328
    classDef severe fill:#fff1e5,stroke:#fb8f44,stroke-width:2px,color:#1f2328
    classDef attention fill:#fff8c5,stroke:#d4a72c,stroke-width:2px,color:#1f2328
    classDef neutral fill:#f6f8fa,stroke:#d0d7de,stroke-width:2px,color:#1f2328
    class instructions neutral
    class mcp sponsors
    class commands accent
    class hooks danger
    class agents done
    class skills severe
    class lsp success
    class monitors attention
```

---

### Quoi pour quoi ?

| Besoin                                                     | Composant                                                                   |
| ---------------------------------------------------------- | --------------------------------------------------------------------------- |
| Action garantie (commande à bloquer, enrichir le contexte) | _Hook_                                                                      |
| Contexte permanent (optionnellement par type de fichier)   | _Instructions_                                                              |
| Savoir-faire chargé à la demande                           | _Skill_                                                                     |
| Action manuelle via `/nom`                                 | _Skill_ avec `disable-model-invocation` (eh non ni _command_ ni _prompt_)   |
| Tâche isolée, avec son contexte et ses outils              | _Agent_ (enfin sous-agent)                                                  |
| Système "externe" (**Jira**, **Context7**, etc.)           | Un CLI et un bon _skill_ ou un Serveur _MCP_                                |
| Diagnostic et navigation dans le code                      | Serveur _LSP_ (et/ou Serveur _MCP_ côté navigation, _tousse_ **codegraph**) |

{{% note %}}
- Un _skill_ à la description floue ...
- Un serveur _MCP_ ne coûte plus autant qu'avant ...
- Les _instructions_ (contenu) coûtent ...
{{% /note %}}

{{% /section %}}

---

{{% section %}}

## Quelques standards

---

### [AGENTS.md](https://agents.md/)

- Oubliez `CLAUDE.md`, `copilot-instructions.md`, et _tutti quanti_
- Selon votre _runtime_, à la racine, par dossier

```text
mon-projet/
├── api/
│   └── AGENTS.md
├── web/
│   └── AGENTS.md
└── AGENTS.md
```

```md
# mon-projet

- Un exemple très moche et pas du tout structuré
- Faut simplement retenir que c'est du **Markdown** 🫣
```

---

### [Agent Skills](https://agentskills.io/specification)

```yaml
---
# obligatoires
name: code-review
description: Relit un diff, à utiliser pour toute revue de code
# optionnels
license: MIT
compatibility: Nécessite git
metadata:
  version: "1.0"
allowed-tools: Bash(git:*) Read
---
# Blah

Blah blah blah, blah blah, blah blah blah
```

---

### [Agent Plugins](https://agent-plugins.org/specification)

```text
mon-plugin/
├── ai.mistral.vibe/
│   ├── agents/
│   │   └── reviewer.toml
│   ├── knowledge/
│   │   └── glossaire/
│   │       └── KNOWLEDGE.md
│   └── hooks.toml
├── com.github.copilot/
│   ├── agents/
│   │   └── reviewer.agent.md
│   ├── hooks/
│   │   └── hooks.json
│   └── lsp.json
├── skills/
│   └── code-review/
│       └── SKILL.md
├── mcp.json
└── plugin.json
```

{{% /section %}}

---

{{% section %}}

## Vif du sujet

Un jeu d'équilibre entre les possibilités de partage (au moins deux), les compatibilités, les _bugs_, tout ça tout ça

---

### Les plugins

Chacun son format, et chacun le gère correctement (normalement), mais _quid_ de devoir s'adapter à tous les formats ?

```text
ma-marketplace/
├── .agents/plugins/marketplace.json # Codex
├── .claude-plugin/marketplace.json # Claude Code
├── .github/plugin/marketplace.json # GitHub Copilot
└── plugins/
    └── mon-plugin/
        ├── .codex-plugin/plugin.json # Codex
        ├── .claude-plugin/plugin.json # Claude Code
        ├── .plugin/plugin.json # GitHub Copilot
        ├── agents/
        │   └── reviewer.md
        ├── hooks/
        │   └── hooks.json
        ├── skills/
        ├── plugin.json # Agent Plugins
        └── ...
```

---

### Démo

{class="h2"}

{{% note %}}

- <https://github.com/docker/skills>
- <https://github.com/spf13/go-skills>

```sh
copilot plugin marketplace add docker/skills
copilot plugin install docker-skills@docker
copilot plugin marketplace add spf13/go-skills
copilot plugin install go@go-skills
```

{{% /note %}}

---

### [Agent Package Manager (APM)](https://microsoft.github.io/apm/)

Un outil pour gérer tous les _runtimes_ (mais dépendant de l'implémentation et des _bugs_)

```text
mon-projet/
├── .apm/
│   ├── agents/
│   │   └── reviewer.agent.md
│   ├── instructions/
│   │   └── style.instructions.md
│   └── skills/
├── apm.lock.yaml
└── apm.yml
```

---

### Démo

{class="h2"}

{{% note %}}

- <https://github.com/mattpocock/skills> (`diagnosing-bugs`)
- <https://github.com/akin-ozer/cc-devops-skills> (`k8s-debug`)
- S'installe aussi au niveau global avec `-g`

```sh
apm install mattpocock/skills/skills/engineering/diagnosing-bugs
apm install akin-ozer/cc-devops-skills/devops-skills-plugin/skills/k8s-debug
```

{{% /note %}}

{{% /section %}}

---

## Pourquoi ce Quickie ?

Du partage en bonne et due forme, fini les copier-coller, une seule source de vérité

C'est le bordel, quelques standards, mais chacun fait à sa sauce

Comprendre avant d'abstraire

C'est avant tout de l'amélioration continue, vos composants ne seront jamais parfait, les affiner tout comme le reste

Le mot de la fin :
[AI Integration](https://ai.kilianpaquier.dev),
[Reins](https://github.com/kilianpaquier/reins),
[Devkit](https://github.com/kilianpaquier/reins/-/tree/main/plugins/devkit)
