# DfE AI Library

This repository is a growing collection of reusable AI tools, documentation and related resources for the Department for Education's Regional Services Division (RSD). It helps RSD colleagues find and apply these resources in their work.

## What's included

The first contribution is the DfE UCD User Journey Builder, a GitHub Copilot custom agent for creating service journey prototypes with the GOV.UK Prototype Kit.

## Using the agent

You need VS Code with GitHub Copilot custom agent support and an installed GOV.UK Prototype Kit project open in your workspace. Open Copilot Chat, select **DfE UCD User Journey Builder** from the agent picker, and describe the service journey you want to prototype. The agent inspects the project before making changes.

The agent does not invent policy, eligibility criteria or research findings, and does not install or upgrade the Prototype Kit. Treat its output as a draft: review service decisions, test the journey and assess accessibility.

## Technical documentation

The agent instructions are in [.github/agents/govuk-prototype-kit-ucd.agent.md](.github/agents/govuk-prototype-kit-ucd.agent.md). This repository does not currently contain a runnable application or an automated test suite.

## Licence

This repository is licensed under the [MIT Licence](LICENCE).
