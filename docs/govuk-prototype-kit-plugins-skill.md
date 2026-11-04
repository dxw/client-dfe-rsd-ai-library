# GOV.UK Prototype Kit plugins skill

The `govuk-prototype-kit-plugins` skill helps agents answer plugin questions and carry out agreed plugin changes. Its workflow is in [SKILL.md](../.github/skills/govuk-prototype-kit-plugins/SKILL.md).

## What it does

- Inspects project evidence to distinguish declared dependencies from installed plugins and versions.
- Investigates available plugins and updates using the running prototype's Plugins page and current official Kit or provider documentation.
- Explains features, usage and compatibility, linking to sources and identifying uncertainty.
- Requires agreement before installation or updates, follows documented setup instructions and verifies affected features.

It does not keep a fixed catalogue of plugins. If a listing or version cannot be verified, it reports that rather than guessing. A plugin is not automatically GOV.UK Design System guidance or proof of accessibility.

## Use it with the User Journey Builder

Select **DfE UCD User Journey Builder** in the agents option in Copilot Chat and ask a plugin question. The agent's instructions direct it to use this skill for plugin-related tasks.

For example:

> Which plugins are installed in the bursary prototype, and what do they add? Do not install or update anything.

or:

> Are there available plugins that could help with this journey? Explain their providers and compatibility before recommending one.

You can also select `/govuk-prototype-kit-plugins` explicitly. See [Using skills with agents](using-skills-with-agents.md) for invocation and workspace setup.

Information-only questions do not trigger prototype creation or dependency installation. Without a local prototype, the skill can still answer general questions but cannot report a local plugin inventory.

Before a dependency change, the agent explains the package, provider, capability, proposed version and compatibility requirements and obtains your agreement. The User Journey Builder's existing exception permits installing common templates when needed to create pages; it does not permit automatic updates. Other agents do not inherit that exception merely by using this skill.
