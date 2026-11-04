# DfE AI Library

This repository is a growing collection of reusable AI tools, documentation and related resources for the Department for Education's Regional Services Division (RSD). It helps RSD colleagues find and apply these resources in their work.

## What's included

The first contribution is the DfE UCD User Journey Builder, a GitHub Copilot custom agent for creating service journey prototypes with the GOV.UK Prototype Kit.

Its companion skills provide on-demand workflows for [plugin questions and agreed changes](docs/govuk-prototype-kit-plugins-skill.md), [styles, scripts, images and downloads](docs/govuk-prototype-kit-assets-skill.md), and [session data and research scenarios](docs/govuk-prototype-kit-session-data-skill.md). See [Using skills with agents](docs/using-skills-with-agents.md) for setup and invocation.

## Using the agent

You need VS Code with GitHub Copilot custom agent support, Node.js LTS 24.x, and this repository open in your workspace. Open Copilot Chat, select **DfE UCD User Journey Builder** from the agent picker, and describe the service journey you want to prototype.

The agent first checks the repository for a GOV.UK Prototype Kit prototype. If there is none, or you want a new one alongside existing work, it creates one in a new folder using `npx govuk-prototype-kit@latest create`, then inspects the project before making changes.

The agent does not invent policy, eligibility criteria or research findings, and does not install or upgrade the Prototype Kit in existing prototypes.

For a full guide, including example prompts, how to review the output and troubleshooting, see [docs/using-the-govuk-prototype-kit-ucd-agent.md](docs/using-the-govuk-prototype-kit-ucd-agent.md). Treat its output as a draft: review service decisions, test the journey and assess accessibility.

## Technical documentation

The agent instructions are in [.github/agents/govuk-prototype-kit-ucd.agent.md](.github/agents/govuk-prototype-kit-ucd.agent.md). This repository does not currently contain a runnable application or an automated test suite.

## Licence

This repository is licensed under the [MIT Licence](LICENCE).
