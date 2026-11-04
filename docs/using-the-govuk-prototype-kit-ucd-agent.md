# Using the DfE UCD User Journey Builder

The DfE UCD User Journey Builder is a GitHub Copilot custom agent. It helps user-centred designers turn a service journey into an interactive prototype in the [GOV.UK Prototype Kit](https://prototype-kit.service.gov.uk/).

This guide explains how to use the agent, what it does for you, and what you still need to check yourself. The agent's instructions are in [.github/agents/govuk-prototype-kit-ucd.agent.md](../.github/agents/govuk-prototype-kit-ucd.agent.md).

## Before you start

You need:

- VS Code with GitHub Copilot custom agent support.
- Node.js LTS 24.x. Check with `node --version`.
- This repository (or your own prototype repository) open as your VS Code workspace.
- A clear idea of the service journey you want to prototype: the entry point, the questions, the possible answers, any branching rules, and the outcomes.

You do not need a Prototype Kit project already set up. The agent can create one for you.

## Start a session

1. Open Copilot Chat in VS Code.
2. Select **DfE UCD User Journey Builder** from the agent picker.
3. Describe the service journey you want to prototype. Include the service name if you have one.

The agent will then check the repository for a prototype before it makes any changes.

You can also ask about installed or available plugins without requesting a build. For these questions, the agent uses project evidence and current documentation; it does not create a prototype or install dependencies just to answer.

## What the agent does

### 1. Checks for a prototype

The agent looks for a Prototype Kit project in the workspace. A folder counts as a prototype when its `package.json` lists `govuk-prototype-kit` and it has an `app/views/` folder.

Depending on what it finds, the agent will:

- **Find one prototype:** use it and tell you which folder it is using.
- **Find several prototypes:** ask you which one to work on, or whether to create a new one.
- **Find none:** ask you for a folder name, then create a new prototype in that folder.
- **You want a new prototype beside an existing one:** create it in a new folder and leave the existing prototype unchanged.

If Node.js is missing or is not version 24 LTS, the agent stops and asks you to install it.

### 2. Creates a prototype (when needed)

The agent runs the official command in a new folder:

```shell
npx govuk-prototype-kit@latest create
```

It does not create a prototype at the repository root unless you ask it to.

To check the new prototype works, the agent runs `npm run dev` from its folder and uses the actual startup URL. It checks that the responding server belongs to that prototype, then stops only its own verification server. If a port is occupied, it uses an available port without stopping an existing server. It reports the prototype folder and verified URL, noting that its verification server has stopped.

### 3. Builds the journey

Once it has a prototype folder, the agent builds your journey in that folder. It typically:

- Creates pages from the Prototype Kit's templates (Start, Question, Check answers, Confirmation and Content).
- Uses shared layouts for common headers, navigation and footers, checking affected pages when a layout changes. It preserves Kit base-layout functionality and uses the unbranded template when requested.
- Uses supported variables or blocks for template customisations, scoped to the page or shared layout as appropriate. It preserves inherited behaviour and checks page titles, main content and skip links.
- Can override the service name on one page without changing the shared name, checking the affected navigation and title and confirming another page retains the shared name.
- Connects pages with links and forms, and stores answers using consistent input names.
- Builds a Check answers page with Change links.
- Adds branching routes for outcomes that depend on an answer.
- Links the start page from `app/views/index.html`.

It uses GOV.UK Design System components rather than custom controls. Before implementing or changing a component or pattern, it consults the official guidance and checks compatibility with the project's installed GOV.UK Frontend and Prototype Kit versions. It then renders affected pages and checks the components in the journey, reporting any unavailable guidance, unresolved compatibility issues or checks it could not perform. It does not silently upgrade dependencies to match online examples.

### 4. Explains and manages plugins

The agent uses the [GOV.UK Prototype Kit plugins skill](govuk-prototype-kit-plugins-skill.md) to explain installed plugins, their versions and features, and investigate available plugins or updates. It distinguishes confirmed information from unavailable listings or unverified compatibility, and links to its sources. For how skills are loaded or selected explicitly, see [Using skills with agents](using-skills-with-agents.md).

Before installing or updating a plugin, it explains what the change adds and asks for your agreement. The existing exception allows it to install the common-templates plugin when needed to create pages, but not automatically update it. After a change, it checks the intended feature and, for updates, affected existing pages. Community or organisation plugins are not automatically GOV.UK Design System guidance or proof of accessibility.

### 5. Adds styles, scripts and files

The agent uses the [GOV.UK Prototype Kit assets skill](govuk-prototype-kit-assets-skill.md) for custom CSS, Sass, JavaScript, images and downloads. It prefers existing Design System solutions, preserves inherited layout behaviour and checks affected pages and asset URLs. Images receive appropriate alternative text, and downloads use descriptive links. Do not supply sensitive information or real user data for publicly served assets.

### 6. Manages answers and research scenarios

The agent uses the [GOV.UK Prototype Kit session-data skill](govuk-prototype-kit-session-data-skill.md) for answer formatting with Nunjucks filters, date and time filters, conditional content based on answers, checkbox answers, optional-answer fallbacks, fictional defaults, scenario links, nested data and inputs excluded from automatic storage. Formatting preserves original stored answers and escaping. Date features distinguish dynamic scenario dates from stable recorded events and require agreement before installing missing filter dependencies. It checks content variants and persistence when answers change, and verifies Clear data behaviour, including interaction with defaults. Conditional content is selected when a page renders, not updated live. Use fictional scenario data, not real participant details.

### 7. Designs error states

The agent uses the [GOV.UK Prototype Kit error-states skill](govuk-prototype-kit-error-states-skill.md) to create separate error-state pages for research, with matching summary and inline messages, retained answers and a recovery path. It checks summary links, keyboard/focus behaviour and continuation. Actual validation requires agreement on its behaviour; a simulated error page does not validate submissions.

### 8. Connects custom routes

The agent uses the [GOV.UK Prototype Kit routes-and-branching skill](govuk-prototype-kit-routes-and-branching-skill.md) for custom server-side handlers and answer-based redirects. It matches form methods and actions to routes, preserves existing router conventions and tests submissions through to agreed destinations. Missing answers are not automatically treated as negative answers or eligibility decisions.

## Example prompts

First, select **DfE UCD User Journey Builder** from the agent picker.

**Starting from an empty repository:**

> I want to prototype a service where a user applies for a bursary. They start on a guidance page, answer whether they are a new or returning student, enter their details, check their answers, and then see a confirmation page.

**Adding a second prototype to an existing repository:**

> Create a new prototype for the teacher training eligibility checker. It should sit alongside the existing bursary prototype and not change it.

**Adding a branch to an existing prototype:**

> In the bursary prototype, add a question asking whether the applicant lives in England. If they answer no, send them to a Content page that explains they may not be eligible, and tell them what to do next.

Give the agent the facts it needs. The agent will ask you focused questions when a missing decision would change the journey.

**Asking about plugins without making changes:**

> Which plugins are installed in this prototype, what do they add, and are there other available plugins that could help with this journey? Explain the options without installing or updating anything.

## Review the output

The agent produces a draft for review and user research. It is not validated service design.

Before you share a prototype, check:

- **Policy and eligibility:** The agent does not invent policy, eligibility criteria or outcomes. Confirm every branch and the wording of every outcome with your service team.
- **Content:** Check the wording, headings and error messages.
- **Journey:** Click through every path, including each branch, Change links on Check answers, and refreshing a question page. Confirm that answers are kept.
- **Accessibility:** GOV.UK styling does not prove a page is accessible. Check the semantic structure, labels, screen reader text and keyboard use yourself. The agent reports which checks it did not run.

At the end of each session, the agent summarises:

- What changed, and in which folder.
- How to try the flow.
- What it checked, and what it could not check.
- Assumptions and open content or design decisions for you to resolve.

## Trying the prototype

From the prototype folder, run:

```shell
npm run dev
```

Open the URL shown in the terminal. The default is [http://localhost:3000](http://localhost:3000), but another port may be used.

To run another prototype at the same time, start it from its own folder on a different available port. For example, on macOS or Linux:

```shell
PORT=3001 npm run dev
```

Check the startup output for the actual URL. Port overrides are temporary by default. If you want a persistent port setting, ask the agent to inspect your project's configuration format before changing it. See [Run multiple prototypes](https://prototype-kit.service.gov.uk/run-multiple-prototypes/).

## Troubleshooting

**The agent does not appear in the agent picker.**
Check that the workspace you have open contains `.github/agents/govuk-prototype-kit-ucd.agent.md`. Open the repository folder itself as the workspace, rather than a parent folder.

**The agent says Node.js is the wrong version.**
Install Node.js LTS 24.x, then restart VS Code and start a new chat. Confirm with `node --version`.

**The agent does not find my prototype.**
The agent only recognises folders whose `package.json` lists `govuk-prototype-kit` and that contain `app/views/`. If your prototype was created another way, tell the agent the folder path. Check that it contains those items.

**`npm run dev` fails, or port 3000 is already in use.**
Use another available port rather than stopping an unrelated process or another prototype. Check the terminal output for the actual startup URL. If startup still fails, ask the agent to investigate and report the error; a response from an existing server does not prove your intended prototype started.

**I want to change an existing prototype's Prototype Kit version.**
The agent can explain the installed Kit version and distinguish it from the version range declared in `package.json`, without changing dependencies. For updates, it directs you to [the official Kit update process](https://prototype-kit.service.gov.uk/update-to-latest-version/) and Manage your prototype rather than performing the upgrade.

## Related guidance

- [GOV.UK Prototype Kit: getting started – advanced](https://prototype-kit.service.gov.uk/install/getting-started-advanced/)
- [GOV.UK Design System](https://design-system.service.gov.uk/)
