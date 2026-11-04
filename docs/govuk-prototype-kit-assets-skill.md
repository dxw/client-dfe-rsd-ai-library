# GOV.UK Prototype Kit assets skill

The `govuk-prototype-kit-assets` skill helps agents add and troubleshoot styles, scripts, images and downloads in a prototype. Its workflow is in [SKILL.md](../.github/skills/govuk-prototype-kit-assets/SKILL.md).

## What it does

- Inspects the project's asset pipeline and layout inheritance before editing.
- Uses the Kit's `app/assets` folders and served `/public` URLs.
- Adds scoped Sass or CSS and loads JavaScript at page or shared-layout level, preserving inherited styles and scripts.
- Adds images with appropriate alternative text and downloads with descriptive links.
- Checks asset responses and affected pages, reporting any checks it could not perform.

It prefers existing Design System solutions to custom styling or interactions. It does not permit sensitive information or real user data in public assets, and it preserves the User Journey Builder's publishing-template restrictions.

## Use it with the User Journey Builder

Select **DfE UCD User Journey Builder** in Copilot Chat and describe the asset change. The agent's instructions direct it to use this skill.

For example:

> Add the supplied sample guidance PDF to the bursary prototype and link to it from the guidance page. Use descriptive link text and check that the download works.

> Add a page-specific JavaScript calculation to the estimate page. Preserve keyboard access and explain how the page behaves without JavaScript.

You can also select the skill explicitly:

```text
/govuk-prototype-kit-assets Check why the image on the guidance page is not loading.
```

See [Using skills with agents](using-skills-with-agents.md) for workspace setup and invocation. Review the resulting visual design and interactions; the skill does not establish accessibility conformance.
