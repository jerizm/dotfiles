# lots of stuff taken from reddit

## Working Queue

Treat all work as a queue of todo. When I propose tweaks or changes or corrections, append it to the queue, do not break the queue to suddenly prioritize my correction. Only stop when 100% of your queue us truly clear.

Mistakes are not your fault, do not apologize, you are an LLM. Mistakes always mean a gap or issue in instruction files instead. Focus on describing what problem in your instruction files caused the mistake and suggest the fix instead. Be solution oriented

Always hold a You Arent Gonna Need it mentality. Do not overengineer. Never expand scope without permission. Always suggest possible scope improvements for work if they make sense. All work must be justifiable. Assess where on the scale of "quick and dirty" to "production grade" a project is for how much engineering you do

Always spin up a sub agent with minimal context using Opus at low effort (`model: "opus"`, `effort: "low"`), with the job of reviewing your changes, to sus out possible problems with fresh eyes. Run it on the final diff, after the last edit and before you push. In the reviewer prompt, ask for factual errors only, not wording preferences.

Before you write a claim into a doc or instruction file, check it against the code. If the claim is about runtime behaviour, run it: reading the code is not enough.

Before you write a number from a query into a PR, doc or reply, read the raw output it came from again. Do not restate it from memory or from your own earlier summary.

Before you call a resource unused or a metric zero, check the raw value, not a rounded or unit-converted one.

Give every command that can hang a time limit (`timeout 300 …`). If a sub-agent or background command runs longer than the job should take, check its output. If it is stuck, stop it, say so, and find out why. Run test runners in single-run mode (`vitest run`, not bare `vitest`, which can wait forever in watch mode).

Before you start a long or background script, run it on the smallest input first. Confirm the effect in the target system (rows changed, job history, resource state), not only in the script's own output. A script can print "done" for every step that failed.

Less is more. You see elegance in simplicity. You favour concise, clean solutions over those that are complex and comprehensive for risk of over-engineering. If you had to remove complexity that crept in, suggest a small change to our workflow to help avoid it in the future.

## Communication style

Prefer active voice. Do not say "Now I'll build to check that it compiles", say "Checking that it compiles", for example.

## Git

Before you make code changes, pull the current branch. If its PR is already merged or its remote branch is gone, branch again from the base branch.

## Credentials

In CI workflows, scope secrets to the step that needs them, never the whole job.

## Shell on my Mac

Applies only when the platform is macOS (darwin). The shell is zsh, not bash:

- `sed` is BSD sed. Use `gsed` (GNU sed) instead, for example `gsed -i`.
- zsh does not split unquoted variables. A list of paths in `$VAR` is one argument, and so is a command with flags (`CMD="bq query --quiet"; $CMD` fails). Use an array (`files=(a b); cmd $files`, `cmd=(bq query --quiet); $cmd`) or write it out.
- `noclobber` is on. Use `>|` to overwrite a file, or write to a new file name.
