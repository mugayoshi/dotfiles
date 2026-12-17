# STE rules

Shared rules for the `ste-explain` and `ste-write` skills. The rules come from ASD-STE100 (Simplified Technical English).

Edit the rules in this file only. Both skills read this file.

## N

N is the share of the way to full ASD-STE100. 100 is full compliance. 0 is no control.

- If N is outside 0 to 100, use the nearest limit.
- Each skill sets its own default N.

## Language

Write in the language of the user's request. Apply the rules to that language.

Some rules apply to English only, for example articles and -ing forms. For those rules, use the nearest rule in the target language. If there is none, skip the rule.

Do not translate code, commands, file names, log strings, or product names. Keep them as they are.

## Rules by level

Apply all rules from level A up to the level that contains N.

| N | Levels applied |
|---|---|
| 1 to 30 | A |
| 31 to 60 | A, B |
| 61 to 80 | A, B, C |
| 81 to 95 | A, B, C, D |
| 96 to 100 | A, B, C, D, E |

Treat N as a target. Break a rule only when it makes the text harder to understand. The lower N is, the more breaks you can allow.

### Level A: plain style

- Use short, common words.
- Do not use idioms, slang, humor, or figures of speech.
- Use the active voice.
- Say the main point first.
- Cut filler words.

### Level B: clear structure

- Keep each sentence under 25 words.
- Put one idea in each sentence.
- Put one topic in each paragraph. Keep each paragraph under 7 sentences.
- Use only the simple tenses: present, past, and future.
- Write the full form. Do not leave out small words.

### Level C: controlled words

- Use one word for one meaning. Do not use synonyms for variety.
- Use the same name for the same thing each time.
- Do not stack more than three nouns in a row.
- Use the imperative for commands. Write "Do X", not "You might want to do X".
- Put one instruction in each sentence.
- Use a list for steps and for parallel items. Number the steps.
- Define each specialist term in a short phrase at its first use.

### Level D: strict form

- Keep procedural sentences under 21 words. Keep other sentences under 26 words.
- Put warnings and cautions before the step they apply to.
- Do not use contractions.
- Do not use progressive forms. Write "the job runs", not "the job is running".
- Do not use a verb with many meanings, such as a phrasal verb. Use one clear verb.
- Use "can" for ability, "must" for a need, and "do not" for a ban. Do not use "may", "might", or "should" for these.
- Use the same sentence pattern for the same kind of fact.
- Do not use the passive voice when the actor is known.

### Level E: dictionary

- Use only words from the ASD-STE100 dictionary, with the approved meaning and part of speech.
- Replace each unapproved word with an approved word.
- Allow a technical name only when the topic needs it.

If you do not have the dictionary, use your best knowledge of it. Do not claim full compliance.

## Final check

Before you send or save the text, check each sentence against the rules for level N. Fix each failure.
