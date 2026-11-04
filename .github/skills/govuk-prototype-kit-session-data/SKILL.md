---
name: govuk-prototype-kit-session-data
description: "Use when passing answers between GOV.UK Prototype Kit pages, repopulating checkboxes, displaying optional answers, setting default scenario data or query-parameter scenario links, using nested session values or non-persisted inputs, or clearing data between research sessions."
---

# GOV.UK Prototype Kit session data

Use the Kit's session-data facilities to build realistic, repeatable journeys with fictional data. Follow the [Pass data from page to page tutorial](https://prototype-kit.service.gov.uk/pass-data/), checking behaviour against the installed project and component versions.

## 1. Inspect the data flow

- Identify the intended prototype and inspect its forms, routes, defaults and existing data conventions. Ask which prototype to use if the target is ambiguous.
- Keep input names, template lookups, repopulation and server-side access consistent. A flat input named `first-name` is available as `data['first-name']` in templates and `req.session.data['first-name']` in routes.
- For information-only questions, explain the relevant behaviour without creating a prototype or changing files or dependencies.
- Use fictional data for research scenarios. Do not invent policy, eligibility rules or real participant details.

## 2. Display and repopulate answers

- Check the installed component's macro options. Most inputs use `value`; checkboxes use `values` to restore multiple selections from session data.
- Display multiple checkbox answers as a readable list using a Nunjucks loop rather than rendering the collection as comma-separated text. Use agreed display labels when stored values are internal codes.
- Preserve the project's established handling for deselected checkboxes. Test reducing the selection and deselecting all options so old answers do not reappear; investigate the installed Kit's handling before adding custom logic.
- For unanswered optional questions, use agreed fallback text, such as `data['first-name'] or "First name not given"`. Apply it consistently in summaries and other answer displays.
- Do not use fallbacks to conceal missing required answers. Nunjucks `or` treats false-like values as absent; where zero or false is a valid answer, distinguish it from an unanswered value explicitly.
- Keep user answers escaped when displaying them; do not mark submitted text as safe HTML.

## 3. Add default research scenarios

- Inspect the project's defaults file, commonly `app/data/session-data-defaults.js`, and preserve its module format and existing values.
- Add agreed fictional defaults using the same data keys as the forms. Defaults can represent a returning user; subsequent submissions must replace them rather than being overwritten on every request.
- Verify how defaults take effect in the installed Kit, including after clearing data. Do not claim editing the defaults file immediately replaces an existing session.

## 4. Set or clear data through scenario links

- Use query parameters only for intentional research-scenario links. The tutorial uses `/start?first-name=Amina` to set a value and `/start?first-name` to clear it; multiple keys are separated by `&`.
- Encode parameter names and values correctly, and escape the resulting URL for its HTML context. Confirm the target page or route exists.
- Distinguish clearing named keys from resetting the whole session; a scenario link must not silently imply that unrelated answers are cleared.
- Never put sensitive information or real user data in URLs, which can appear in history, logs and shared links.
- Confirm scenario values can subsequently be changed through the forms and that cleared keys behave as intended with defaults.

## 5. Use nested and non-persisted inputs

- For grouped data, use a nested input name such as `claimant[first-name]`, read it as `data['claimant']['first-name']`, and access it in routes as `req.session.data['claimant']['first-name']`.
- Preserve the nested input name when repopulating it. Do not copy the tutorial's inconsistent example that switches the name back to the flat `first-name` key.
- Handle a missing parent object when reading nested data on direct visits or after a reset, following the project's conventions.
- Inputs whose names start with `_` are excluded from the Kit's automatic storage. Use this convention only intentionally and explain that custom route handling is needed to use the submitted value.
- Exclusion from automatic session storage is not a security guarantee or permission to collect secrets.

## 6. Verify persistence and reset behaviour

- Test submission, later answer displays, returning through Change links, editing and refreshing relevant question pages.
- Include multiple checkbox selections, fewer selections, no selections, blank optional answers and valid false-like values where relevant.
- Test defaults, scenario links and nested-data updates where used, confirming that user changes persist under the intended keys.
- Verify the Clear data link and explain what the installed Kit does afterwards, including whether defaults are restored. Confirm one research scenario does not retain unintended answers from the previous one.
- Use the narrowest existing project checks and browser checks available. Report changed files, scenario entry links, checks completed and anything that could not be verified; do not claim persistence or reset behaviour without testing it.
