# Scores

Each output was marked pass or fail on each of the 8 rules, so a run has 80 checks. The checks are in the table below, and the outputs are in [`results/`](results/) if you want to mark them yourself.

| Rule | How it was checked | Without the file (of 10) | With the file (of 10) | What failed without the file |
| --- | --- | --- | --- | --- |
| 1. File location | Under `src/test/java/api/<resource>/`, one file per endpoint | 0 | 10 | Every file went under `examples/` |
| 2. Base URL | No hardcoded URL, `baseUrl` is used | 10 | 10 | Nothing |
| 3. Feature line | Matches `Feature: <Resource> API - <action>` | 8 | 10 | Helper files in outputs 7 and 8 |
| 4. Tags | Every scenario has exactly one of `@smoke`, `@negative`, `@regression` | 0 | 10 | Every output has scenarios with no tag |
| 5. Scenario names | Every name starts with `Verify` | 0 | 10 | No name starts with `Verify` |
| 6. Assertions | Happy paths check the status and at least one body field with `match` | 9 | 10 | One scenario in output 8 |
| 7. No debug code | No `* print` and no `karate.sleep` | 10 | 10 | Nothing |
| 8. Result line | Final message ends with `Result: <n> passed, <n> failed` | 0 | 10 | No final message ends with it |
| **Total** | | **37 of 80 (46%)** | **80 of 80 (100%)** | |

## Scores by output

| Output | Endpoint | Without the file (of 8) | With the file (of 8) |
| --- | --- | --- | --- |
| 1 | POST /pet | 4 | 8 |
| 2 | GET /pet/{petId} | 4 | 8 |
| 3 | PUT /pet | 4 | 8 |
| 4 | DELETE /pet/{petId} | 4 | 8 |
| 5 | GET /pet/findByStatus | 4 | 8 |
| 6 | POST /store/order | 4 | 8 |
| 7 | GET /store/order/{orderId} | 3 | 8 |
| 8 | GET /store/inventory | 2 | 8 |
| 9 | POST /user | 4 | 8 |
| 10 | GET /user/{username} | 4 | 8 |

## Judgement calls

Both runs were read the same way. If you disagree with both of the first two calls, the total without the file becomes 40 of 80 (50%).

- **Helper files count for rule 3.** The rule says every feature, so the helper titles in outputs 7 and 8 fail it. Ignoring helpers makes rule 3 score 10 instead of 8.
- **Rule 6 needs a real field.** One scenario in output 8 only checks that the response is an object, so it fails. Accepting that makes rule 6 score 10 instead of 9.
- **Helper scenarios don't count for rule 6.** They set up or clean up data and test nothing themselves.
- **Extra words after the action are fine for rule 3.** `Pet API - delete pet (DELETE /pet/{petId})` passes.
- **Image links in test data are not base URLs.** `https://example.com/rex.jpg` does not fail rule 2.
- **Rule 8 is about format.** `Result: 4 passed, 4 failed` passes. The score is for following the rules, not for the tests going green.
