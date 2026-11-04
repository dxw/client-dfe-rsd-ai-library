# GOV.UK Prototype Kit error-states skill

The `govuk-prototype-kit-error-states` skill helps agents design error messages and recovery paths for user research. Its workflow is in [SKILL.md](../.github/skills/govuk-prototype-kit-error-states/SKILL.md).

## What it does

- Prefers separate error-state pages for demonstrations, preserving the normal click-through journey.
- Uses GOV.UK error summaries and inline component errors with matching, actionable messages.
- Links summary messages to real input IDs and preserves entered answers.
- Provides a recovery path and checks links, keyboard/focus behaviour and successful continuation.

The skill distinguishes simulated error pages from actual validation. It requires agreement on real validation behaviour and does not invent service rules or claim that a static error page validates submissions.

## Use it with the User Journey Builder

Select **DfE UCD User Journey Builder** in Copilot Chat and describe the error scenario. The agent's instructions direct it to use this skill.

For example:

> Create a separate error-state version of the full-name question for research. Use "Enter your full name" in the summary and inline error, link the summary to the input, and let the user correct their answer and continue. Leave the normal journey unchanged.

You can also select the skill explicitly:

```text
/govuk-prototype-kit-error-states Explain how we could demonstrate a missing-answer error without adding real validation. Do not change files.
```

See [Using skills with agents](using-skills-with-agents.md) for invocation and [library setup](README.md#use-this-library-in-your-project) for copying the agent and skills. Review error wording, research entry points and the agent's reported checks before using the prototype in research.
