---
name: readme
description: Write or revise a README.md with one fixed structure that is the same in every project. Use whenever you create, rewrite, extend or check a README, or the user asks to document how to run, structure, configure or deploy the project, or types /readme.
---

# README

Every README uses the same structure, so a reader finds the same information at the same place in every project. The sections follow the order of work: understand the project, install the tools, configure it, run it locally, deploy it.

## Structure

Use exactly these headings, in this order, with these names. If a section does not apply, leave it out. Never rename a heading and never change the order.

```markdown
# <Project name>

<One or two sentences: what the project is and who it is for.>
<Link to the live site or the package, if there is one.>

## Requirements

## Structure

## Configuration

## Run locally

## Deployment

## Decisions
```

| Section | Content |
|---|---|
| Intro | What the project does and for whom. No heading, no feature list. |
| Requirements | One table of the tools a developer installs to run the commands in "Run locally". See "Requirements table" below. |
| Structure | One code block with a tree of the folders and files a reader needs to find their way. See "Structure tree" below. |
| Configuration | Files, environment variables and secrets that are not in Git, and how to create them. Numbered steps if the order matters. |
| Run locally | One table: `Command` and `Effect`. Install, start, test, build, format, in that order. Put the dev server URL in the start row. Below the table, name what does not work locally. |
| Deployment | Where the project runs and how to bring a new version there. Numbered steps. |
| Decisions | Choices a reader would question or undo by mistake. Each one: a bold title, then one to three sentences on why. |

### Requirements table

Use two columns: `Tool` and `Version`. List only the tools that the commands in "Run locally" need, such as Node.js, npm or the JDK. Leave out frameworks and libraries, because the package manager installs them. Leave out tools that a wrapper downloads, such as Gradle through `gradlew`. Leave out tools that only the deployment needs, such as Docker on the server.

Write the major version only, for example `24`. The README is the place where readers look up the versions. Do not add `engines` or `packageManager` to `package.json` for this. If a file such as a `Dockerfile` or the Java toolchain in `build.gradle` sets the version for the build, check the README against that file. Below the table, add a setup hint only if the tool needs one, such as `JAVA_HOME`.

```markdown
| Tool    | Version |
| ------- | ------- |
| Node.js | 24      |
| npm     | 11      |
```

### Structure tree

Draw the tree with `├──`, `└──` and `│`, like the output of `tree`. Put sub-folders under their parent folder, never as a path such as `src/app/pages/`. End folder names with `/`. Align the explanations in one column, one short explanation per line. Show folders only, unless a single file is important. A parent folder may stay without an explanation. Leave out other folders that need no explanation.

```
src/
├── app/
│   ├── components/   Sections of the home page
│   └── pages/        One folder per route
└── styles.css        Global styles
public/               Static files such as images and robots.txt
```

If a topic does not fit any section, put it as a `###` subsection under the section it belongs to most. Do not add new `##` sections.

## Content rules

- Write only what the code cannot show. Do not list components, functions, tests, dependencies or versions: they change and the README becomes wrong. The only exception is the major versions in "Requirements".
- Do not repeat information that a file in the repository already holds, such as `package.json` scripts beyond the table in "Run locally". Link to the file instead.
- Check every fact against the code before you write it: names, paths, commands, numbers. Remove any statement you cannot verify.
- Keep the README under about 100 lines.
- No table of contents, no badges, no emojis, no license section: the `LICENSE` file shows it.

## Language

- Write in English.
- Follow Simplified Technical English: one thought per sentence, active voice, one term for one concept, commands as direct instructions.
- Put conditions before actions: "If the build fails, check the logs."
- Use bullet lists for three or more parallel items. Use numbered lists only for steps in a fixed order.
- Put commands, paths and file names in backticks.
