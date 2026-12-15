# i5k Methodology Observatory

This i5k-affiliated training project documents reproducible methods for arthropod genomics. It is intended for researchers, curators, trainers, and learners who want to understand and apply a method, as well as for AI assistants working with those users.

## Documentation and skills

Browse the [GitHub Wiki](https://github.com/molikd/i5k_methodology_observatory/wiki), starting with topics such as sampling, vouchering, assembly, curation, and comparative genomics. The Home page and sidebar link from each topic to its specific tutorials.

The [wiki/](wiki/) directory in this repository is the source for all wiki pages and [Agent Skills](https://agentskills.io/specification). Each topic and tutorial has a `SKILL.md` entry point and an adjacent human-readable guide.

The [Publish wiki workflow](.github/workflows/publish-wiki.yml) mirrors `wiki/` to GitHub's wiki remote after changes land on `main`.

Learn more about the [i5k Initiative](https://i5k.github.io/about).

## Add this repository to your agent's skills

Clone the Observatory to a stable location outside or alongside your research project:

```sh
git clone https://github.com/molikd/i5k_methodology_observatory.git
```

Each skill lives in a directory with its own `SKILL.md` and adjacent tutorial. From **your research project**, copy the full directory for each skill you want to use. For example, to install the BUSCO skill for Codex or OpenCode:

```sh
observatory_checkout=/absolute/path/to/i5k_methodology_observatory
skill=assess-completeness-with-busco
mkdir -p .agents/skills
test ! -e ".agents/skills/$skill" && \
  cp -R "$observatory_checkout/wiki/assembly/$skill" .agents/skills/
```

For Claude Code, use `.claude/skills/` in place of `.agents/skills/`. For a personal installation across projects, use `~/.agents/skills/` for Codex, `~/.config/opencode/skills/` for OpenCode, or `~/.claude/skills/` for Claude Code. Other clients document their own skills directories.

A topic directory includes its method subdirectories. Keep that hierarchy when your client supports nested discovery. If your client stops discovery at the topic level, install the specific method directories individually. Avoid registering the same skill name from multiple locations.

Open or restart the agent from the research project and ask it to use the installed skill by name. Keep the [arthropod project guidance](wiki/Arthropod-genomics-agent-guidance.md) available alongside the skills. For a versioned install, check out the desired Observatory commit before copying and record it in the research project.

[Codex installation paths](https://developers.openai.com/api/reference/cli) · [OpenCode skills](https://opencode.ai/docs/skills/) · [Claude Code skills](https://code.claude.com/docs/en/skills)

## How to cite

For the collection as a whole, use this citation:

> i5k Methodology Observatory contributors. *i5k Methodology Observatory*. GitHub repository, revision `<commit SHA>`. https://github.com/molikd/i5k_methodology_observatory

For a specific guide or skill, use the citation at the start of its **Citations** block. To identify the exact version you used, find the corresponding file under `wiki/` in the main repository. Link to that source file at the full commit SHA, with the guide or skill title. For example, a permalink for the BUSCO skill has the form:

```text
https://github.com/molikd/i5k_methodology_observatory/blob/<commit-SHA>/wiki/assembly/assess-completeness-with-busco/SKILL.md
```

Cite the underlying papers, datasets, specifications, and tools you relied on as well. Use the relevant dataset or software release and its DOI when available.

## Project information

- Read [CONTRIBUTING.md](CONTRIBUTING.md) to suggest a method or propose an edit.
- Read [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md) for community expectations and reporting.
- Read [SECURITY.md](SECURITY.md) for private vulnerability reporting.
- Read [LICENSE.md](LICENSE.md) for the Mozilla Public License 2.0 terms.
- Read [AGENTS.md](AGENTS.md) for repository-specific instructions for AI coding assistants.
