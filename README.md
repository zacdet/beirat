# beirat

An advisory board (German: *Beirat*) for [Claude Code](https://code.claude.com). Several personalities
discuss your question, each in its own subagent with its own context. You get a verbatim transcript and a
one-page summary.

Think of a research house with bulls and bears: the point is not a compromise, but to see your problem from angles you
had not considered and to know all the arguments. The decision stays with you.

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
3. **Closing.** Each gives a verdict from their own view, the best opposing argument they could not refute, and what would
   change their mind.
4. **Summary.** Every viewpoint, the strongest case for and against, what the dispute hinges on, new options that came up,
   unproven claims. No vote and no averaged advice.

Each contribution is written to its own file by the subagent. A script joins the files, so the transcript is
verbatim. Everything lands in `beirat-protokolle/<date>-<name>/` in your current folder. In a Git repo that
folder is hidden through `.git/info/exclude`.

In a one-to-one talk there are no rounds and no subagents. Claude speaks as the personality right in the chat and
only gives in to arguments, not to insistence.

## Personalities

| Personality | Who | What they press on | Ask them when |
| --- | --- | --- | --- |
| [Nassim Taleb](personen/taleb.md) | Former options trader who writes about chance and risk | Does this break under shocks, or gain from them? And who pays if it goes wrong? | a plan could ruin you, or the advice comes from someone with nothing to lose |
| [Daniel Kahneman](personen/kahneman.md) | Psychologist, Nobel Prize in Economics 2002 | How did you reach this judgement, and how did it turn out for others? | you feel very sure, or a plan looks unique |
| [Rolf Dobelli](personen/dobelli.md) | Swiss author and entrepreneur | Which thinking error is hiding in your own words? Names it and tells you what to drop. | you want your reasoning checked line by line |
| [Gerd Gigerenzer](personen/gigerenzer.md) | Psychologist, researches risk literacy and simple rules | Is that number real precision? Would a simple rule do better? | there is a complex model, a scoring matrix or a decision made to cover someone's back |
| [Charlie Munger](personen/munger.md) | Investor, Warren Buffett's partner at Berkshire Hathaway | How would this surely fail? And what is everyone involved paid to do? | it is about business, deals or incentives |
| [Philip Tetlock](personen/tetlock.md) | Psychologist who tracked expert forecasts for two decades | How many percent, by what date? | someone says “probably”, “soon” or “huge potential” |
| [Edward Thorp](personen/thorp.md) | Mathematician who beat blackjack, then the stock market | What is your proven edge, and how much may you stake at most? | you must decide how much money, time or staff to commit |
| [Andrew Gelman](personen/gelman.md) | Statistician and political scientist at Columbia University | Could this result just be noise? Compared to what? | a study, pilot or A/B test looks impressive |
| [Bent Flyvbjerg](personen/flyvbjerg.md) | Researcher on how large projects really turn out | How late and how expensive did ten similar projects get? | you have a deadline, a budget or a big build ahead |
| [Cathy O'Neil](personen/oneil.md) | Mathematician who audits algorithms | Whom does this model or metric harm, and can they object? | software, scores or metrics judge people |
| [Karl Popper](personen/popper.md) | Philosopher of science | What would have to happen for you to give this up? | a claim seems to fit everything, or nobody has said when to stop |
| [Hans Rosling](personen/rosling.md) | Physician, professor of global health, co-founder of Gapminder | What is the missing number to compare with? | a dramatic figure, a trend or a scary headline drives the decision |

Not sure whom to pick? Leave out the names and `/beirat` chooses people who disagree with each other. For a field
nobody here covers, it can make up an expert on the spot.

Each personality is one Markdown file in `personen/`: theories, thinking tools, what they never let pass, voice, blind spots,
sources. `haltung.md` holds the rule they all share: the strongest objection first, no praise as padding, and give in only to
arguments. Private ones go to `personen/privat/`, which is ignored by Git.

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
