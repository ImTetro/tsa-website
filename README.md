# TSA web toolkit for Claude

The design, animation and review skills for working on the **Tetro Shachar Architects** website, packaged so that any Claude account can be set up the same way in a couple of minutes.

> This is the `claude-toolkit` branch. The live site is on `gh-pages`. Don't merge the two branches: the deploy script overwrites `gh-pages`.

## What you get

| Plugin | From | What it's for |
|---|---|---|
| `tsa-site` | this repo | Project context: brand, palette, fonts, RTL rules, stack, site map, accessibility rules |
| `web-craft` | this repo (Emil Kowalski + Vercel, MIT) | 17 skills: animate, choreograph, review-animations, animation-performance, emil-design-eng, web-design-guidelines and more |
| `gsap-skills` | GreenSock (official) | GSAP core, timeline, ScrollTrigger, plugins (Flip, SplitText, ScrollSmoother…), performance |
| `frontend-design` | Anthropic | Distinctive, non-template visual design |
| `design` | Anthropic | Design critique, accessibility review, UX copy, design system, handoff |
| `playwright` | Microsoft | Drives a real browser to test pages, mobile widths and screenshots |
| `chrome-devtools-mcp` | Google | Performance traces, layout shifts and network checks for animations |
| `figma` | Figma | Read and write Figma designs (needs a Figma account) |
| `searchfit-seo` | SearchFit | SEO audits, schema markup, content planning |

Full list with descriptions: [SKILLS.md](SKILLS.md)

## Setup: Claude Code (terminal / IDE)

```bash
git clone -b claude-toolkit https://github.com/ImTetro/tsa-website.git tsa-claude-toolkit
cd tsa-claude-toolkit
./setup.sh                    # macOS / Linux / Git Bash
# Windows PowerShell:
powershell -ExecutionPolicy Bypass -File .\setup.ps1
```

Restart Claude Code, then run `/plugin` to check. To update later, run the script again; it pulls first.

**Optional: auto-enable inside the site's source project.** Copy `project-settings/settings.json` to `.claude/settings.json` in the Astro source repo. Anyone who opens that project in Claude Code is then offered the same plugins.

## Setup: claude.ai (web / desktop chat)

claude.ai can't install from GitHub, so it takes three manual steps:

1. **Turn on directory plugins.** In claude.ai's plugin directory, enable:
   - **Website Design** (UXKIN): web-design-system, landing-page, web-review
   - **audit-suite**: web-animation-design, make-interfaces-feel-better, design/UX/a11y/perf audits
   - **Design** (Anthropic)
   - **frontend-design** (Anthropic)
   - **Figma** (optional)
2. **Upload skills.** In claude.ai's skills settings, upload the zips in `claude-ai-uploads/`. At minimum: `tsa-site`, the `gsap-*` zips, `animate`, `choreograph`, `review-animations`, `animation-performance`, `emil-design-eng`, `web-design-guidelines`.
3. **Connect GitHub** (in connectors) so Claude can open this repo.

## Notes
- The third-party skills are copied unmodified under their MIT licenses (see `plugins/web-craft/NOTICE.md` and `claude-ai-uploads/LICENSE-gsap`).
- To add another plugin, add a line to `plugins.txt` (`plugin@marketplace`) and run the setup script again.
