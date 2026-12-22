# Documentation

This folder contains guides for the resources in the DfE AI Library.

## Guides

### General guides

- [Using skills with agents](using-skills-with-agents.md): how skills extend agents, how to invoke them and how to make them available in your workspace.

### Agents in this library

- [Using the DfE UCD User Journey Builder](using-the-govuk-prototype-kit-ucd-agent.md): how to start a session with the agent, what it does for you, example prompts, how to review its output, and troubleshooting.

### Agent skills

- [GOV.UK Prototype Kit plugins skill](govuk-prototype-kit-plugins-skill.md): what the plugin workflow covers and how to use it with the User Journey Builder.
- [GOV.UK Prototype Kit assets skill](govuk-prototype-kit-assets-skill.md): add and check styles, scripts, images and downloads with the User Journey Builder.
- [GOV.UK Prototype Kit session-data skill](govuk-prototype-kit-session-data-skill.md): manage stored answers, formatting and date filters, conditional content, fictional scenario defaults, scenario links and research-session resets.
- [GOV.UK Prototype Kit error-states skill](govuk-prototype-kit-error-states-skill.md): design error messages and recovery paths for research without unnecessarily blocking the normal journey.
- [GOV.UK Prototype Kit routes-and-branching skill](govuk-prototype-kit-routes-and-branching-skill.md): connect forms to server-side routes, decisions and redirects.

---

## Use this library in your project

### Copy the User Journey Builder and its skills

Copy these resources from this library into the same relative locations in your prototype repository:

- [The User Journey Builder agent](../.github/agents/govuk-prototype-kit-ucd.agent.md).
- [The plugins skill folder](../.github/skills/govuk-prototype-kit-plugins/).
- [The assets skill folder](../.github/skills/govuk-prototype-kit-assets/).
- [The session-data skill folder](../.github/skills/govuk-prototype-kit-session-data/).
- [The error-states skill folder](../.github/skills/govuk-prototype-kit-error-states/).
- [The routes-and-branching skill folder](../.github/skills/govuk-prototype-kit-routes-and-branching/).

This is automated via a script. Open a terminal and `cd TO-THE-ROOT-OF-THIS-REPO` then run the following command. It will prompt for the destination target, then copy in the files and open VS Code.

```bash
bin/mkdir-proto.sh
```

The resulting structure should be:

```text
your-prototype-repository/
└── .github/
    ├── agents/
    │   └── govuk-prototype-kit-ucd.agent.md
    └── skills/
        ├── govuk-prototype-kit-plugins/
        │   └── SKILL.md
        ├── govuk-prototype-kit-assets/
        │   └── SKILL.md
        ├── govuk-prototype-kit-session-data/
        │   └── SKILL.md
        ├── govuk-prototype-kit-error-states/
        │   └── SKILL.md
        └── govuk-prototype-kit-routes-and-branching/
            └── SKILL.md
```

Merge these files into any existing `.github` folder; do not replace unrelated files or overwrite existing customisations without reviewing them. Keep each skill's complete folder if supporting resources are added later.

Linking to this library from a README or chat message does not install its customisations in another workspace. The agent file and its companion skills must be available in locations your Copilot environment supports.

### Check discovery

After opening the destination repository in VS Code:

- Confirm **DfE UCD User Journey Builder** appears in the Copilot Chat agent picker.
- Select the agent, type `/`, and confirm `govuk-prototype-kit-plugins`, `govuk-prototype-kit-assets`, `govuk-prototype-kit-session-data`, `govuk-prototype-kit-error-states` and `govuk-prototype-kit-routes-and-branching` appear in the suggestions.
- Try an information-only request, such as `/govuk-prototype-kit-plugins Explain how you would identify installed plugins. Do not change files or dependencies.` Ask the agent to report whether it loaded the skill.

These checks confirm discovery and loading, not that every workflow has been tested. For invocation and troubleshooting guidance, see [Using skills with agents](using-skills-with-agents.md).
