# Contributing

The i5k Methodology Observatory teaches reproducible methods for insect and other arthropod genomics. We welcome new tutorials, corrections, tested examples, source updates, and reports of steps that are difficult to reproduce.

## Propose a change

1. For a new topic or method, open an [issue](https://github.com/molikd/i5k_methodology_observatory/issues) describing the audience, task, supporting sources, and where the content belongs. For a reproducibility problem, include the relevant release, expected result, and observed result. Use [SECURITY.md](SECURITY.md) for sensitive reports.
2. Create a branch in a clone of the main repository or in your fork. Edit the source under [wiki/](wiki/) and open a pull request against `main`. Use the same pull-request workflow for repository policies and automation.
3. In the pull request, link the issue and relevant sources. List the topic, tutorials, and navigation entries affected. Record the files, tool versions, and commands used for testing, and say which examples you reviewed by inspection.

GitHub's Wiki tab serves the published copy. Propose edits in the main repository so they can be reviewed and published together.

## Choose the right level

| Level | Directory | What belongs there |
| --- | --- | --- |
| Topic | `wiki/<topic>/` | Broad guidance on decisions, evidence, and responsibilities. Link to the specific skills that carry out the work. |
| Method | `wiki/<topic>/<method>/` | A repeatable task with concrete inputs, steps, a worked example, expected outputs, and interpretation. |

Use the existing topics where they fit. For example, the **Assembly** topic links to a workflow tutorial and a separate assessment tutorial. The **Curation** topic links to FAIR BioHeaders packaging and archive reconciliation. Add another topic when readers need a distinct area of general guidance that can organize related methods.

Use lowercase, hyphenated directory names. Each topic and method directory contains a `SKILL.md` and a uniquely named Markdown guide. For example, `wiki/assembly/Assembly.md` is the topic guide and `wiki/assembly/run-nf-core-genomeassembler/Run-nf-core-genomeassembler.md` is the tutorial. The unique filenames give the wiki pages distinct link targets.

## Write a guide and its skill

For a **topic guide**, explain the decisions readers need to make, the evidence they should collect, and where a specialist or project steward should decide. Link to the applicable tutorials.

For a **method tutorial**, include:

- When to use the method, the assumptions it depends on, and how to recognize that it applies.
- The required inputs and formats, exact reference or database releases, tool or workflow versions, and relevant compute requirements.
- The procedure in order, with important parameter choices and the decisions that depend on project goals or evidence.
- A small public or synthetic example, expected outputs, checks to run, and how to interpret a failure or an ambiguous result.
- Citations for the scientific method and official technical documentation. Credit original contributors and sources for reused material.

For each **skill**, use YAML frontmatter with a `name` identical to the directory name, a specific `description` stating when to use the skill, and `license: MPL-2.0` for original Observatory skills. In the body, give enough context to recognize the task and its limits, link to the adjacent guide, and state what to return to the user. Keep the detailed procedure in the guide. Give topic skills relative links to their method `SKILL.md` files.

End each wiki guide, other wiki page, and `SKILL.md` with a **Citations** block. Cite the page or skill itself first. Use the published wiki URL for a page, or the exact source file URL for a skill. For a skill, include the companion guide. Credit the papers, specifications, software releases, documentation, or internal guidance used to create the content. Use persistent identifiers and version-specific links where available. The sidebar keeps its source citations in a collapsible block below the menu.

## Update both menus

- Add or rename the method in its topic guide and topic skill.
- Update [wiki/Home.md](wiki/Home.md) and [wiki/_Sidebar.md](wiki/_Sidebar.md) together. Show topics as top-level items and indent tutorials under their topic. Keep the sidebar's labels and ordering aligned with the Home page.
- Use GitHub Wiki links such as `[[Run nf-core/genomeassembler|Run-nf-core-genomeassembler]]` in the wiki menus. Use ordinary relative Markdown links inside skills so they resolve in a local checkout. Check for stale links after renames.
- For general assistant behavior, edit the relevant guidance page and update its corresponding human page if expectations change. The guidance pages do not need skill entry points.

## Review before merging

Check that each topic and method guide has a unique page name, that the skill's frontmatter parses and matches its directory, and that the Home page, sidebar, topic, and skill links resolve. Review the methods against primary sources and release documentation. Verify that examples use shareable data and that no credentials, restricted data, private local paths, or unpublished accessions appear in the change.

Run the worked example when feasible and compare the results with the documented checks. Review the Wiki tab after deployment and spot-check the new or changed sidebar links and pages.

## Publish and maintain the wiki

The [Publish wiki workflow](.github/workflows/publish-wiki.yml) runs when wiki files or publisher code change on `main`. A maintainer can also run it manually from `main`. It reads the latest `main` revision, mirrors only the committed `wiki/` tree into the separate GitHub wiki remote, and appends a commit to the wiki's default branch when the tree changes. The commit message records the source revision. Governance files and automation stay in the main repository.

The GitHub Wiki must be enabled and initialized with at least one page. This workflow uses the repository's built-in `GITHUB_TOKEN` with `contents: write`. Keep wiki editing restricted to repository collaborators, and route their proposed edits through pull requests too. Direct edits and wiki-only files are replaced by the next successful publication. Import any standalone wiki edits that should be retained into `wiki/` before enabling the publisher.

If publication fails, inspect the run log for the failed step. Address missing wiki setup or permissions, or reconcile concurrent changes before rerunning from `main`. To roll back a published change, revert the source change on `main` and let the publisher apply the reverted tree.
