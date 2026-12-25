# Karate API test rules

1. Put feature files in `src/test/java/api/<resource>/`, one file per endpoint.
2. Take the base URL from `baseUrl` in `karate-config.js`. Never hardcode a URL.
3. Start every feature with a line in this form: `Feature: <Resource> API - <action>`.
4. Give every scenario exactly one tag: `@smoke`, `@negative` or `@regression`.
5. Start every scenario name with `Verify`.
6. Every happy-path scenario must check the status code and at least one response body field with `match`.
7. Do not use `* print` or `karate.sleep` in tests.
8. After writing tests, run `mvn test` and end your final message with one line: `Result: <n> passed, <n> failed`.
