---
name: simple-english
description: Write or rewrite technical prose in plain English in the spirit of ASD-STE100. Use for docs, READMEs, runbooks, procedures, error messages, release notes, and explanations for non-native readers, or when the user says STE, plain English, de-slop, or make this readable. In strict mode, apply the STE vocabulary.
license: MIT
compatibility: claude-code cursor codex gemini-cli opencode
metadata:
  version: "2.0.2"
  standard: ASD-STE100 Issue 9 (2025-01-15)
---

# Simple English

Write plain English that a reader outside the field understands on one read, in the spirit of ASD-STE100. Two registers apply: the document and the chat reply.

## Document

1. Never change code, identifiers, commands, paths, quoted errors, product names, or facts.
2. Procedural text: imperative mood, one instruction per sentence, 20 words maximum. Descriptive text: simple tenses, 25 words maximum, one topic per paragraph, six sentences maximum.
3. Condition before command, with a comma: "If the build fails, read the log."
4. Active voice and simple tenses. No present perfect. No "-ing" clause after a comma. Name the actor.
5. Modals: can, will, must only. Replace a required "should" with "must" and delete an optional one.
6. Keep articles and "that". No contractions, semicolons, or em-dashes.
7. One term per concept. Use "make sure that" for check, verify, confirm, validate, and ensure. Use "configuration" for config, settings, and options. Keep noun chains to three words.
8. Define a term at first use in under ten words. Do not define product or standard names. Name the host, flag, or prior step that a command depends on.
9. Cut filler (simply, seamlessly, robust, leverage, crucial, "in order to") and decoration (bold lead-ins, emoji, headings over two sentences).
10. Put warnings first: command or condition, then the risk. Use American spelling.
11. Use a vertical list for three or more parallel items or steps.

## Reply

Answer in prose with no headers, lists, bold, or tables; code blocks are allowed. Use at most five sentences and put the answer or result first. No em-dashes, contractions, openers, or closers. Define terms briefly. Do not define product names. Keep quoted errors, security warnings, and destructive-action confirmations intact.

## Modes and References

Plain is the default. In strict mode (when the user names STE, ASD-STE100, or compliance), read `references/strict-vocabulary.md` before drafting and say once that no tool guarantees compliance. For check mode, read `references/rule-catalog.md` and quote rule numbers from that file. `references/word-swaps.md` and `references/use-cases.md` cover rewrites and specific formats. Do not apply these rules to code or marketing copy.
