# Prompt Kitchen v2.9.0

A local, static prompt builder. Choose a chef persona from the dropdown (click **Use this chef** when changing chefs), pick a restaurant and recipe (task type), and enter a goal. Optional fields add the context each task needs. Cook and copy the resulting Markdown prompt. Use **Create or manage chefs** to add a reusable persona.

## Screenshots

Choose a chef and restaurant:

![Prompt Kitchen showing the chef selector and restaurant section](assets/prompt-kitchen-overview.png)

Review and copy a cooked prompt:

![Prompt Kitchen showing a cooked software engineer prompt and copy button](assets/prompt-kitchen-cooked.png)

## Start

1. **Terminal:** Clone this repository and enter it:

   ```sh
   git clone https://github.com/CyberGunz7/prompt-kitchen-public.git
   cd prompt-kitchen-public
   ```

2. **Terminal:** On macOS, run `./start.command`. On another system, run `python3 -m http.server 4173 --bind 127.0.0.1`.
3. **Browser:** Open `http://127.0.0.1:4173/`.
4. **Terminal:** Press `Control-C` to stop the server.

Python 3 is required. The server binds to your computer's loopback interface; this command does not publish a website.

## Source-only release

This repository contains the browser source, not a desktop application or installer. The earlier Nativefier-based macOS build is unsupported for distribution and is intentionally excluded from this release.

The page makes no remote or model requests. Task ingredients remain in browser memory and are not saved; drafts last while the page stays open, separately for each persona and task type. **Clear ingredients** resets only the current persona and recipe. Custom chef templates are saved in this browser's local storage so they remain available after refresh and in other open tabs. They contain only the chef fields you save, not the task ingredients.

## Personas and task types

- Software Engineer: Fix a bug; Change a UI; Build a feature; Review code
- Web Developer: Build a page; Refine a component; Fix a browser issue; Improve accessibility
- Red Teamer: Plan tests; Validate a lead; Draft a finding; Retest a fix
- Bug Hunter: Explore an attack surface; Check a trust boundary; Reproduce a bug lead; Review an API
- Senior Security Researcher: Analyze a vulnerability; Review a patch or advisory; Design a research experiment; Evaluate an exploit chain
- OSINT Analyst: Research a subject; Verify a lead; Build a timeline; Map a public footprint
- Network Engineer: Troubleshoot connectivity; Plan a network change; Review a configuration; Design a network
- Splunk Analyst: Write a search; Tune a detection; Investigate an entity; Troubleshoot a search; Build a dashboard

Only the task is required. The generated prompt includes populated fields and omits empty ones. Put must/must-not instructions and output requirements in **Constraints**; use **Additional context** for background or examples. The Splunk template defaults to classic SPL; choose SPL2 only when your environment supports it. The Red Teamer, Bug Hunter, and Senior Security Researcher templates direct offline analysis when exact targets or current authorization are missing or unclear.

## Slash commands

Type `/` at the start of **Your task** to see the `/goal` suggestion. For **Codex**, **Claude Code**, and **GitHub Copilot CLI**, a task beginning with `/goal` cooks command-first text for the destination's interactive prompt box. Give `/goal` an objective; the command alone is not a task. Goal control commands such as `/goal clear` belong directly in the destination app. Claude Code limits a goal condition to 4,000 characters; Prompt Kitchen flags an oversized cooked command and disables copying until you shorten it. For **Any LLM**, **GitHub Copilot Chat**, and the **GitHub Copilot cloud agent**, `/goal` remains literal task text rather than a claimed native command.

Prompt Kitchen prepares text to copy. It cannot discover installed skills or plugins, execute tools, or activate a command in another app. The destination must support and recognize the command when you paste it there.

## Your own chefs

Click **Create or manage chefs** to open the sidebar. Saved chefs appear in **Your chefs**, where you can edit or delete any one directly. Give a new chef a name and role instructions, then add up to eight task types. Each task type has its own name and optional description, cooking steps, and serving style. **Fill editable OSINT example** adds three task types you can customize, separate from the built-in OSINT Analyst. After saving, the chef appears under **Your chefs** in the selector; its task types appear in the recipe menu. Use **Edit this chef** to edit the active custom chef. An OSINT Analyst chef saved in the previous version can use **Add OSINT task types** while editing to keep its existing recipe and add the missing ones. Task drafts stay separate from the saved chef and still clear on refresh.

## Restaurants

The restaurant selector tailors serving instructions for Any LLM, Claude Code, Codex, GitHub Copilot Chat, GitHub Copilot CLI, or GitHub Copilot cloud agent. It keeps the selected chef, recipe, and ingredients intact when you switch destinations, including after cooking. Tips beside the selector explain actions to take in the destination app, such as attaching files or selecting a GitHub repository and base branch. Copying a prompt does not perform those actions or send data to an AI service.

Edit persona wording, task modes, fields, tips, restaurant guidance, and examples in `app.js`. Edit the page structure in `index.html` and styling in `styles.css`. See `CHANGELOG.md` for the version summary.

## License

MIT. See `LICENSE`.
