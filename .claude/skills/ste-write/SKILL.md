---
name: ste-write
description: Write a new document file, or rewrite an existing one, in controlled language based on ASD-STE100 (Simplified Technical English). Use for procedures, runbooks, deployment steps, and reference docs. Takes an optional percent from 0 to 100 (default 95) that sets how closely to follow the rules. Use when the user asks to write, create, or rewrite a document or procedure in STE style, or runs /ste-write. Works in any language. For an explanation in the reply only, use ste-explain.
argument-hint: "[percent] <what to write | path to rewrite>"
---

# STE write

Write a document file in controlled, simple language. The rules come from ASD-STE100.

## Rules

Read `~/.claude/skills/ste-explain/rules.md` before you write. Apply the rules for level N from that file. The file also has the rules for language.

## Input

Read the argument as `[N] request`.

- If the first word is a number from 0 to 100, with or without `%`, that number is N.
- If not, N is 95.
- If the request is a path to an existing file, rewrite that file. This is the rewrite mode.
- If not, the request tells what document to write. This is the new mode.
- If the request is empty, ask the user what to write.

## Facts

A procedure with a wrong command can cause damage. Do not invent facts.

- Get commands, host names, branch names, values, and file paths from the repository, the conversation, or existing documents.
- Copy each command exactly. Do not change it to make the text simpler.
- If you do not know a fact, write a placeholder: `<TODO: what is missing>`. Do not guess.
- In the rewrite mode, keep each fact from the source file. Do not remove a step, a warning, or a command. If a part of the source is not clear, keep it and add a TODO.

## Document types

Select the type from the request. Write the headings in the language of the document.

### Procedure

Use this type for a deployment, a runbook, a migration, a setup, or another task that a person does step by step.

Use these sections in this order:

1. **Title**: the task, as a verb phrase. Example: "Deploy anews-backend to production".
2. **Purpose**: one or two sentences. Tell what the procedure does and when to use it.
3. **Prerequisites**: a list of the access, tools, versions, and system state that the reader must have before step 1.
4. **Warnings**: the risks that apply to the full procedure. Omit this section if there are none.
5. **Procedure**: numbered steps.
6. **Verification**: numbered steps that show that the procedure is successful.
7. **Rollback**: numbered steps that return the system to the state before the procedure. If there is no rollback, write that. Tell the reader what to do instead.
8. **References**: links to related documents, tickets, and pull requests. Omit this section if there are none.

Write each step in the procedure in this pattern:

- Put a warning immediately before the step that it applies to. Start it with "WARNING:" for a risk to systems or data. Start it with "CAUTION:" for a risk of a wrong result.
- Write one action in each step. Use the imperative.
- Put each command in a code block. Tell where to run it, for example the host or the directory, if it is not clear.
- After the command, tell the expected result. Write "Result: ..." or the same pattern in the document language.
- If the step can fail in a known way, tell the reader what to do. Write "If ..., do ...".
- If a step has substeps, number them. Keep the depth at two levels or less.

### Reference

Use this type for a document that explains how a system works.

1. **Title**: the name of the system or the topic.
2. **Summary**: two or three sentences. Say the main point first.
3. **Body**: one section for each topic. Use tables for parallel facts.
4. **Terms**: a list of the specialist terms and their meanings. Omit this section if there are fewer than three terms.
5. **References**: links to related documents.

### Other

For other documents, use the structure that the request or the repository gives. Apply the rules to each sentence.

## Location

- In the rewrite mode, edit the source file in place.
- In the new mode, follow the user's instructions for the file location, for example in `CLAUDE.md`. If there are no instructions, ask the user.
- Use Markdown, unless the user or the location asks for a different format.

## Output

- Do not name the rules or the level in the document, unless the user asks.
- Keep exact technical names, paths, and numbers.
- Do the final check in `rules.md` before you save the file.
- Then do these checks for a procedure:
  1. Each step has one action.
  2. Each warning comes before its step.
  3. Each command is the same as in the source.
  4. The verification and the rollback sections are present.
- After you save the file, give the full path. List each TODO in the reply.
