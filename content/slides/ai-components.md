---
date: 2026-12-10
description: Marketplaces, plugins, APM, quelques outils pour partager skills, agents, hooks, et _tutti quanti_
layout: bundle
outputs: ["Reveal"]
tags:
  - IA
  - AI
  - Components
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
    agents["`**Agent**
    Des comportements spécialisés pour certaines tâches`"]
    commands["`**Commande (ou Prompt)**
    Un prompt au travers d'un simple /hey`"]
    hooks["`**Hook**
    Du déterminisme dans le cycle de vie des agents`"]
    lsp["`**Serveur LSP**
    Analyse du code, interactions, comme un IDE`"]
    mcp["`**Serveur MCP**
    Communication avec des outils externes (enfin presque)`"]
    skills["`**Skill**
    Des recettes, blah blah, au travers d'un simple /hey`"]
    monitors["`**Monitor**
    Supervision en arrière-plan (ça vend du rêve hein ?)`"]
    instructions["`**Instructions**
    Comportement et pratiques de vos agents`"]

    agents ~~~ commands
    hooks ~~~ lsp
    mcp ~~~ skills
    monitors ~~~ instructions

    classDef done fill:#fbefff,stroke:#c297ff,stroke-width:2px,color:#1f2328
    classDef accent fill:#ddf4ff,stroke:#54aeff,stroke-width:2px,color:#1f2328
    classDef danger fill:#ffebe9,stroke:#ff8182,stroke-width:2px,color:#1f2328
    classDef success fill:#dafbe1,stroke:#4ac26b,stroke-width:2px,color:#1f2328
    classDef sponsors fill:#ffeff7,stroke:#ff80c8,stroke-width:2px,color:#1f2328
    classDef severe fill:#fff1e5,stroke:#fb8f44,stroke-width:2px,color:#1f2328
    classDef attention fill:#fff8c5,stroke:#d4a72c,stroke-width:2px,color:#1f2328
    classDef neutral fill:#f6f8fa,stroke:#d0d7de,stroke-width:2px,color:#1f2328
    class agents done
    class commands accent
    class hooks danger
    class lsp success
    class mcp sponsors
    class skills severe
    class monitors attention
    class instructions neutral
```

---

### Quoi pour quoi ?

| Besoin                                         | Composant                                           |
| ---------------------------------------------- | --------------------------------------------------- |
| "Règle" systématique                           | _Hook_                                              |
| Contexte permanent                             | _Instructions_                                      |
| Savoir-faire à la demande                      | _Skill_                                             |
| Action manuelle via `/nom`                     | _Skill_ avec `disable-model-invocation`             |
| Comportement spécialisé                        | _Agent_                                             |
| Système externe (**Jira**, **Context7**, etc.) | Serveur _MCP_, ou un CLI et un bon _skill_          |
| Diagnostic et navigation dans le code          | Serveur _LSP_ (et/ou Serveur _MCP_ côté navigation) |
| Surveillance en arrière-plan                   | _Monitor_ (**Claude Code** uniquement)              |

---

### Notes importantes

- Un _agent_ vit avec son propre contexte et ses outils
- Un _agent_ peut être votre agent principal ou un sous-agent
- Un _hook_ peut bloquer une commande, enrichir le contexte, tracer une action, etc.
- Les _instructions_ peuvent être chargées par type de fichier ou en permanence (_always on_)
- Un _skill_ sans nom ni description claire ne sert à rien (il ne sera jamais chargé)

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

{{% /section %}}

---

## Pourquoi ce Quickie ?

C'est le bordel, quelques standards, mais chacun fait à sa sauce

Du partage en bonne et due forme, fini les copier-coller, une seule source de vérité

Comprendre avant d'abstraire

C'est avant tout de l'amélioration continue, vos composants ne seront jamais parfait, les affiner tout comme le reste

Le mot de la fin :
[AI Integration](https://ai.kilianpaquier.dev),
[Reins](https://github.com/kilianpaquier/reins),
[Devkit](https://github.com/kilianpaquier/reins/-/tree/main/plugins/devkit)
