# DfE AI Library

An evolving collection of AI tools, documentation, guidance and other useful resources for the Department for Education's Regional Services Division (RSD).

The aim is to make useful, reusable AI capabilities and knowledge easier for RSD colleagues to find, understand and apply in their work. The collection will grow over time; its contents are not limited to one tool, platform or format.

## First contribution: User Journey Builder

### DfE UCD User Journey Builder

The first contribution is a GitHub Copilot custom agent for DfE user-centred designers. It helps turn a service journey into an interactive prototype using the GOV.UK Prototype Kit. Its definition is in `.github/agents/govuk-prototype-kit-ucd.agent.md`.

The agent assumes that you have installed the GOV.UK Prototype Kit and opened an existing Prototype Kit project in your workspace. Open Copilot Chat and select **DfE UCD User Journey Builder** from the agent picker, then describe the service journey you want to prototype. The agent will inspect your project before making changes.

### Working principles

- Your service journey and decisions remain yours. The agent does not invent policy, eligibility criteria, or user research findings; clarify decisions that affect the journey.
- The GOV.UK Prototype Kit tutorial is a guide to the Kit's capabilities, not a request to create its fictional juggling-licence service.
- The agent uses GOV.UK Design System patterns where appropriate, but GOV.UK styling does not by itself establish accessibility or production readiness. Review and test the complete prototype.
- Existing prototype work should be inspected and preserved. The agent does not install or upgrade the Prototype Kit unless you ask.

## Contributing

This is the start of the library, not a finished catalogue. Contributions can include reusable AI tools, documentation, guidance and other resources that are useful to RSD teams. Make their purpose, intended users, setup and limitations clear so colleagues can decide when and how to use them.
