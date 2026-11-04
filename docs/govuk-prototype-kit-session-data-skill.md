# GOV.UK Prototype Kit session-data skill

The `govuk-prototype-kit-session-data` skill helps agents manage answers and repeatable research scenarios. Its workflow is in [SKILL.md](../.github/skills/govuk-prototype-kit-session-data/SKILL.md).

## What it does

- Displays and repopulates checkbox selections and provides agreed fallback text for unanswered optional questions.
- Formats answers using existing or custom Nunjucks filters without changing stored values, preserving escaping and checking missing inputs and filter chains.
- Uses supported X-GOVUK date and time filters, distinguishing dynamic dates from stored event dates and checking scenario timing and date boundaries. Dependency changes follow the [plugins workflow](govuk-prototype-kit-plugins-skill.md).
- Shows conditional content using stored answers and Nunjucks conditions, distinguishing small content variations from journeys that need separate pages.
- Sets fictional default data for returning-user scenarios without overwriting subsequent answers.
- Creates scenario links that set or clear specific answers, without exposing sensitive data in URLs.
- Keeps nested input names consistent across forms, templates and routes, and checks that different people's grouped answers do not overwrite each other.
- Explains inputs excluded from automatic storage and their need for custom route handling.
- Checks answer persistence and Clear data behaviour, including interaction with defaults.
- Explains how to separate research sessions using Clear data or fresh private browsing, and checks that previous answers are absent while intended defaults return. Another tab is not a separate session; private windows may share a session until all are closed.
- Checks conditional variants, missing-answer states and changes to answers so obsolete content disappears.

It does not invent service rules or real participant details. It distinguishes missing answers from valid values such as zero or false, and does not treat excluded inputs as secure storage.

## Use it with the User Journey Builder

Select **DfE UCD User Journey Builder** in Copilot Chat and describe the data behaviour you need. The agent's instructions direct it to use this skill for these scenarios; basic answer storage and Check answers guidance remain in the agent.

For example:

> Show selected support needs as a list on Check answers and restore the checkboxes when the user returns to edit them. Check that deselecting every option clears the old selection.

> Add agreed fictional defaults for a returning applicant, and check that edited answers persist and Clear data resets the scenario as expected.

> Show the agreed returning-applicant guidance only when the stored answer is "returning". Define what happens when the question is unanswered and check the content after changing the answer.

> Display the application reference in uppercase on Check answers without changing its stored value. Reuse an existing filter where possible and check missing values and special characters.

> Display the date the application was submitted using a supported date filter. Keep it unchanged on later visits, agree how it resets for research, and check filter availability before proposing any dependency change.

Conditional template content is selected when a page renders; it does not change immediately within an already loaded page. Live interactions and Design System conditional reveals are different mechanisms.

You can also select the skill explicitly:

```text
/govuk-prototype-kit-session-data Explain how to create links that set or clear scenario answers. Do not change files.
```

See [Using skills with agents](using-skills-with-agents.md) for workspace setup and invocation. Review the scenario content and the agent's reported checks before using the prototype in research.
