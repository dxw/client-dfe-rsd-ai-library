# GOV.UK Prototype Kit routes-and-branching skill

The `govuk-prototype-kit-routes-and-branching` skill helps agents connect forms to server-side decisions and redirects. Its workflow is in [SKILL.md](../.github/skills/govuk-prototype-kit-routes-and-branching/SKILL.md).

## What it does

- Inspects existing router setup and registration order, avoiding duplicate or conflicting handlers.
- Uses automatic page rendering unless custom server-side behaviour is needed.
- Distinguishes branching from conditional content and maps agreed questions, outcomes and rejoin points before coding.
- Matches form methods and actions to GET or POST handlers.
- Reads actual stored answer values and uses agreed destinations and missing-answer behaviour.
- Checks that requests complete once and tests submissions through to their destination pages.
- Checks changed branching answers and agrees how previously collected, now-irrelevant answers are handled rather than silently deleting them.

It does not invent eligibility rules or treat an unanswered question as a negative answer. Basic routing guidance remains in the User Journey Builder.

## Use it with the User Journey Builder

Select **DfE UCD User Journey Builder** in Copilot Chat and describe the intended decision, answer values and destination pages. Its instructions direct it to use this skill for custom routes and redirects.

For example:

> Connect the applicant-type form to a POST route. Send "new" to the new-applicant page and "returning" to the review-details page. Ask me to agree missing-answer behaviour before implementing it, and test both routes.

or:

> Map where the new and returning applicant paths rejoin. Check what happens when an applicant changes their answer, and agree how answers from the previous path should appear on Check answers.

You can also select the skill explicitly:

```text
/govuk-prototype-kit-routes-and-branching Explain why following a link does not run our POST handler. Do not change files.
```

See [Using skills with agents](using-skills-with-agents.md) for invocation and [library setup](README.md#use-this-library-in-your-project) for copying the agent and skills.
