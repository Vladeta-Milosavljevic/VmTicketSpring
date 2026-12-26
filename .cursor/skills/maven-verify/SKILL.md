---
name: maven-verify
description: Runs the VmTicketSpring test suite and reports failures without editing code. Use when an app-verifier run asks to confirm a change.
disable-model-invocation: true
---

# Maven verify

Work from the VmTicketSpring directory.

1. Run the tests named in the task. If none are named, run mvnw.cmd -q test.
2. If that passes, run mvnw.cmd verify.
3. Run npm test in the sibling repo ../VmTicketSpringWeb.

Read the failing test name and the assertion message. Do not rerun with skipped tests, and do not edit code to make the run pass.

## Report

- Commands run, and pass or fail for each
- For each failure: test class, method, and the assertion message
- Whether the new behavior has a test that would fail without the change. Look in TicketServiceTest, TicketStatusTransitionsTest, and TicketApiIntegrationTest when the change touches tickets.
- Anything you could not run

End with a single line: verified, or not verified.
