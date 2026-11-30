# Changelog

## v2.9.0

- Added built-in OSINT Analyst recipes for subject research, lead verification, timelines, and passive public-footprint mapping.
- Added built-in Network Engineer recipes for connectivity troubleshooting, change planning, configuration review, and network design.
- Added source-attribution and privacy boundaries for OSINT work and change, validation, and rollback boundaries for network work.
- Kept the editable OSINT starter and existing custom OSINT chefs usable alongside the new built-in chef.

## v2.8.0

- Added a standalone macOS app build and installation script using a bundled copy of the site.
- Added a General task recipe to every built-in chef and every custom chef, available at the bottom of the task-type menu for open-ended work when no specific recipe fits.
- Kept chef role, restaurant guidance, and universal ingredients (constraints, additional context, success criteria) applied to the generic recipe.

## v2.7.0

- Added an inline `/goal` suggestion when a task starts with `/`.
- Prepared command-first output for Codex, Claude Code, and GitHub Copilot CLI while keeping unsupported destinations explicit and ordinary tasks unchanged.
- Kept goal control commands out of new-objective recipes and flagged Claude Code goals over its 4,000-character condition limit.
- Clarified that Prompt Kitchen does not discover or activate skills, plugins, or tools in another app.

## v2.6.0

- Added Senior Security Researcher as a built-in chef with recipes for vulnerability analysis, patch and advisory review, research experiments, and exploit chains.
- Added research-specific ingredients and kept live testing behind exact current authorization; unverified mechanisms and chain impact remain labeled as hypotheses.

## v2.5.0

- Added seven task recipes across the five built-in chefs: feature work, code review, accessibility, security retesting, API review, Splunk search troubleshooting, and dashboards.
- Gave each recipe focused ingredients, steps, and serving instructions while retaining the existing scope and verification boundaries.

## v2.2.0

- Added a slide-out chef creator with an editable OSINT Analyst example.
- Saved custom chef templates individually in browser local storage, with edit, delete, and open-tab synchronization; task ingredients remain temporary.
- Added a reusable recipe and source-material ingredient for custom chefs, and kept custom prompts free of built-in persona boundaries.
- Preserved per-chef drafts while switching chefs during one page session.

## v2.1.1

- Added a Constraints ingredient and kept instructions and success criteria as direct Markdown requirements; Additional context remains quoted background.
- Added an explicit offline-only instruction when exact scope or current authorization is missing or unclear, even if the Red Teamer scope field contains text.
- Made engineer deliverables accurate when project access is unavailable and only a patch can be proposed.
- Added Clear ingredients for the current recipe, disabled the active chef button, and clarified that drafts are lost on refresh or close.

## v2.1.0

- Added a restaurant selector for Any LLM, Claude Code, Codex, Copilot Chat, Copilot CLI, and Copilot cloud agent.
- Tailored serving instructions and destination tips without changing chef or recipe ingredients.
- Kept the cooked prompt and clipboard text in sync when switching restaurants.
- Removed local-only wording from shared engineer recipes and adjusted the cloud agent boundary for GitHub review.

## v2.0.1

- Aligned visible page copy around chefs, recipes, ingredients, cooking, and serving.
- Kept generated Markdown instructions direct for use in LLM apps and coding agents.

## v2.0.0

- Added task types and mode-specific fields for the three starter personas.
- Added a success criteria field and more specific Markdown work and deliverable sections.
- Added SPL versus SPL2 selection, defaulting to classic SPL.
- Kept separate in-memory drafts when switching personas or task types.
- Clarified local change, authorization, and unverified-result boundaries in generated prompts.

## v1.0.0

- Local prompt builder with three personas, persona dropdown and apply button, Markdown output, and clipboard copy.
