# Using skills with agents

A custom agent defines a role and its working rules. A skill supplies a specialised workflow that the agent can load when relevant, rather than carrying all its instructions into every task. A skill is not a separate agent and does not add tools or permissions.

## Use a skill in VS Code

1. Open a workspace containing the agent and skill, using a version of VS Code and GitHub Copilot that supports Agent Skills.
2. Select your custom agent in Copilot Chat.
3. Describe the task. Copilot can discover relevant skills from their names and descriptions and load their instructions when needed. The agent may also explicitly direct their use.
4. To select a skill explicitly, type `/` in Chat and choose its name from the suggestions, then add your request. For example:

   ```text
   /govuk-prototype-kit-plugins Which plugins are installed in this prototype? Do not make changes.
   ```

You stay in the same agent conversation. Using a skill does not bypass the agent's safeguards or authorise installations.

## Make the skill available

Workspace skills live in `.github/skills/<skill-name>/SKILL.md`. If you use an agent in a different repository, copy its required skill folders as well as the agent file, preserving their relative locations. Copy the whole skill folder, including any supporting resources.

For this library's copy instructions and discovery checks, see [Use this library in your project](README.md#use-this-library-in-your-project).

If a skill is missing from the slash-command suggestions, check that its folder is in the open workspace, that its `SKILL.md` has a name and description in YAML frontmatter, and that your Copilot environment supports skills. You can also explicitly ask the agent to use the named skill and report whether it could load it.

## Available skills

- [GOV.UK Prototype Kit plugins](govuk-prototype-kit-plugins-skill.md): investigate installed and available plugins, explain their features, and manage agreed changes.
- [GOV.UK Prototype Kit assets](govuk-prototype-kit-assets-skill.md): add and troubleshoot styles, scripts, images and downloadable files.
- [GOV.UK Prototype Kit session data](govuk-prototype-kit-session-data-skill.md): display, format and restore answers, use date filters, show conditional content, set up fictional scenarios and check data resets.
- [GOV.UK Prototype Kit error states](govuk-prototype-kit-error-states-skill.md): design error messages, separate error-state pages and recovery paths.
- [GOV.UK Prototype Kit routes and branching](govuk-prototype-kit-routes-and-branching-skill.md): connect forms, server-side decisions and redirects.

For platform details and supported environments, see [Agent Skills in VS Code](https://code.visualstudio.com/docs/agent-customization/agent-skills).
