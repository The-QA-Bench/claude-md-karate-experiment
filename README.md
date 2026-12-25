# Same 10 prompts, with and without a CLAUDE.md

Files from the video **I Gave an AI Agent 8 Testing Rules. Did It Follow Them?** by The QA Bench.

**Watch the video:** https://youtu.be/QVe6n5NpUg0

Claude Code got the same 10 test automation prompts twice, on the same small [Karate](https://github.com/karatelabs/karate) project. The first time there was no rules file. The second time the project had a `CLAUDE.md` with 8 rules. Every output was then scored against those rules.

| | Checks passed |
| --- | --- |
| Without `CLAUDE.md` | 37 of 80 (46%) |
| With `CLAUDE.md` | 80 of 80 (100%) |

This is a small demo with one session per prompt, not a benchmark. The [limits](how-it-ran.md#limits) are written down.

## What's here

| Path | What it is |
| --- | --- |
| [`starter-project/`](starter-project/) | The Karate project every session started from |
| [`CLAUDE.rules.md`](CLAUDE.rules.md) | The 8 rules. It only takes effect once you copy it into a project as `CLAUDE.md` |
| [`prompts.md`](prompts.md) | The 10 prompts, word for word |
| [`results/run-baseline/`](results/run-baseline/) | The 10 outputs without the rules file |
| [`results/run-rules/`](results/run-rules/) | The 10 outputs with the rules file |
| [`scores.md`](scores.md) | The score table, how each rule was checked, and the judgement calls |
| [`how-it-ran.md`](how-it-ran.md) | Model, settings and limits |

To see the difference quickly, compare prompt 6 [without the file](results/run-baseline/06/src/test/java/examples/store/place-order.feature) and [with it](results/run-rules/06/src/test/java/api/store/place-order.feature).

## Try it yourself

You need JDK 21 or newer, Maven and [Claude Code](https://code.claude.com/docs).

1. Copy `starter-project/` to a folder **outside** this repository, so the agent can't see the saved results.
2. In that copy, run `mvn test`. You should see one passing test.
3. For the run without rules, start `claude` in the copy and paste one prompt from `prompts.md`.
4. For the run with rules, take another fresh copy, save `CLAUDE.rules.md` in it as `CLAUDE.md`, start `claude` and paste the same prompt.
5. Score both outputs with the checks in `scores.md`.

Use a new copy and a new session for every prompt. Turn off auto memory with `/memory`, or notes from one session can reach the next. Don't run `/init` in the project, because it creates a `CLAUDE.md` of its own.

Your outputs will differ from the saved ones, because the agent doesn't write the same thing twice.

The tests call the public [Swagger Petstore](https://petstore.swagger.io), a shared demo server. Send only made-up data to it, and expect an occasional failure that isn't your fault.

## About the saved results

Each numbered folder matches the prompt with the same number. It holds the final message and the feature files that session wrote or changed, with their contents unedited.

Left out: build output (`target/`), and project files that were still identical to the starter project. In `run-rules/01` the agent moved the example test to `api/pet/` instead of adding a second file.

Some of the saved tests fail when you run them. The demo API accepts requests that the tests expect it to reject, and the final messages say which ones.

## Licence

[MIT](LICENSE). Swagger Petstore, Karate and Claude Code belong to their owners, and this project isn't affiliated with them.
