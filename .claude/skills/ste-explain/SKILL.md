---
name: ste-explain
description: Explain a topic in simple, controlled language based on ASD-STE100 (Simplified Technical English). Takes an optional percent from 0 to 100 (default 80) that sets how closely to follow the rules. Use when the user asks for a plain, simple, clear, or STE-style explanation in the reply, or runs /ste-explain. Works in any language. Do not use to write or rewrite a document file; use ste-write for that.
argument-hint: "[percent] <topic>"
---

# STE explain

Explain a topic in controlled, simple language. The rules come from ASD-STE100.

## Rules

Read `~/.claude/skills/ste-explain/rules.md` before you write. Apply the rules for level N from that file. The file also has the rules for language.

## Input

Read the argument as `[N] topic`.

- If the first word is a number from 0 to 100, with or without `%`, that number is N.
- If not, N is 80.
- The rest of the argument is the topic.
- If the topic is empty, explain the last subject in the conversation.
- If the topic is a path to a file, read the file and explain its content. Do not rewrite or edit the file. To rewrite a file, use the `ste-write` skill.

## Scope

Use this skill at any time in a session, also in the middle of coding work. Apply the rules to the explanation in the current reply only. Return to the normal style in the next reply.

## Output

- Give the explanation. Do not name the rules or the level unless the user asks.
- Keep it short. Cover only what the reader needs to understand or act.
- Keep exact technical names, paths, and numbers.
- Do the final check in `rules.md` before you send the text.
