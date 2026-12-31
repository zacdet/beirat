# beirat

An advisory board (German: *Beirat*) for [Claude Code](https://code.claude.com). Several personalities
discuss your question, each in its own subagent with its own context. You get a verbatim transcript and a
one-page summary.

```
/beirat Should we rewrite the importer now? with taleb, munger, "an expert for this codebase"
/beirat weiter: And if we only had two weeks?     # continue the last discussion
/beirat-allein taleb: Should I sign this lease?    # one-to-one, just keep typing, "ende" to stop
/beirat wer                                        # list the personalities
/beirat-person Marie Curie                         # add a personality
/beirat-person behalten <path>                     # keep one that was made up on the spot
```

The skills and personalities are written in German. The board answers in the language of your question.

## How it works

1. **Opening.** Everyone answers at the same time without seeing the others.
2. **Discussion.** Everyone reads the transcript, answers a pointed question from the chair and has to
   address someone by name.
3. **Closing.** One recommendation each, and what would change it.
4. **Summary.** Agreement, open disputes, unproven claims, next step.

Each contribution is written to its own file by the subagent. A script joins the files, so the transcript is
verbatim. Everything lands in `beirat-protokolle/<date>-<name>/` in your current folder. In a Git repo that
folder is hidden through `.git/info/exclude`.

In a one-to-one talk there are no rounds and no subagents. Claude speaks as the personality right in the chat and
only gives in to arguments, not to insistence.

## Personalities

Taleb, Kahneman, Dobelli, Gigerenzer, Munger, Tetlock, Thorp, Gelman, Flyvbjerg, O'Neil, Popper and Rosling. One Markdown
file each in `personen/`: theories, thinking tools, what they never let pass, voice, blind spots, sources. `haltung.md` holds
the rule they all share: the strongest objection first, no praise as padding, and give in only to arguments. Private ones
go to `personen/privat/`, which is ignored by Git.

Real people are imitated from their published work ("im Stil von" = in the style of). The contributions are
generated, are not statements by these people, and are not endorsed by them.

## Install

```
git clone https://github.com/zacdet/beirat ~/.claude/beirat
bash ~/.claude/beirat/einrichten.sh
```

Then start a new session. The script links the skills and adds a `SessionStart` hook to
`~/.claude/settings.json` that pulls new personalities (`git pull --ff-only`) whenever a session starts. Offline, or
if your own changes conflict, nothing happens. Needs `jq`. Check changes with `bash pruefe.sh`.

## Without Claude Code

The personality files are plain text. Paste one or more into any chat model together with your question and the
rules from `skills/beirat/SKILL.md`. One model playing all roles works, but the voices are less independent.

## Related

[leitstelle](https://github.com/zacdet/leitstelle) and [claude-mods](https://github.com/zacdet/claude-mods). All
repos of this kind share the topic [`arbeitsweise`](https://github.com/search?q=user%3Azacdet+topic%3Aarbeitsweise&type=repositories).
