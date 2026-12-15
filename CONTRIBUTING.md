# Contributing

We welcome new methods, corrections, tested examples, and reports of steps that are difficult to reproduce. Suggestions from people learning a method are welcome.

## Propose a change

1. Open an issue in the [main repository](https://github.com/molikd/i5k_methodology_observatory/issues). Name the method, link the wiki page if it exists, and explain what you want to add or change. For a reproducibility problem, include relevant software versions and the expected and observed result. Follow [SECURITY.md](SECURITY.md) for sensitive reports.
2. For a wiki change, edit a local clone of the wiki and attach a patch or link to a branch containing the proposed files in the issue. Include the wiki commit you started from. A maintainer can review and publish the change through the wiki repository.
3. For a change to the main repository's files, open a pull request there.
4. Explain how you checked the change. If an example has only been checked by inspection, say so.

## Write a method

Use a lowercase, hyphenated method name for the directory. Include `SKILL.md` with YAML frontmatter containing a `name` that matches the directory and a `description` that explains when to use the skill. Give the human-readable guide a unique Markdown filename based on the method name so readers can find it from the wiki home page. Link to the guide from `SKILL.md` using a path relative to the skill directory.

In the guide, describe:

- The purpose, scope, and situations where the method is appropriate.
- Required inputs and formats, reference assemblies or database releases, tool versions, and computing requirements.
- The procedure in order, including parameter choices that affect results and where expert judgment is needed.
- Expected outputs, quality checks, and how to interpret failures or ambiguous results.
- A small reproducible example using shareable data, along with source citations, accessions, and relevant permissions.

Keep the detailed steps in the guide. Use the skill entry point to describe when to use the method, what to check before starting, and when a decision needs the user's input. Add or update the link on the wiki home page. For supporting files, use relative links and include attribution and license information for reused material.

## Review before publishing

Confirm that the guide and skill agree, links resolve in the intended reading environment, and the skill loads from a local checkout. If you can run the example, compare its output with the documented checks and record the tool versions and result in the issue. Use public or synthetic examples that contributors have permission to share.
