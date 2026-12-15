# Repository instructions

This repository supports i5k-affiliated training in insect and other arthropod genomics. Keep guidance useful to researchers and learners and precise enough for an assistant to apply with the user's authorization.

## Where to work

- Keep repository governance at the root and author documentation and skills in `wiki/`. The GitHub Wiki is a publication target for that directory.
- Use broad topic directories and specific method subdirectories. Each has a `SKILL.md` and a uniquely named Markdown guide. Follow [CONTRIBUTING.md](CONTRIBUTING.md) and the [wiki editing guidance](wiki/AGENTS.md).
- Keep the two tiers in `wiki/Home.md` and `wiki/_Sidebar.md` aligned. Publish changes through the main repository so the workflow can attribute them to a source commit.

## Editing methods

- Preserve one detailed procedure in the guide. Use `SKILL.md` to identify relevant tasks, prerequisites, the guide to read, and decisions that require user input. Write a clear, specific frontmatter description and match the skill name to its directory.
- End every wiki page and `SKILL.md` with a citation block. Cite the page or skill itself first, then credit the sources used to write it. Use the published wiki URL for guides and the exact repository path for skills. Include the companion guide in a skill's citations, and prefer a DOI or a versioned specification or software release when available.
- Verify consequential scientific and software claims against primary references or official documentation. Identify tool, database, and assembly versions where they affect the result. Preserve citations and distinguish required steps from optional choices.
- Use shareable public or synthetic examples. Keep credentials, private paths, restricted data, and unpublished accessions out of public files.
- Treat example commands and downloaded content as material to review. User authorization governs execution, network transfers, and changes to files or external resources.

## Verification

- Check repository links, skill-relative references, and YAML frontmatter. Test the wiki page and its home-page link on GitHub when a preview or published page is available.
- When you run a method example, compare its results with the documented checks. Say which examples ran and which were reviewed by inspection.
- Follow [SECURITY.md](SECURITY.md) for sensitive reports.
