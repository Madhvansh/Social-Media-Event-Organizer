# Contributing

Thanks for helping improve Social Media Event Organizer. Small, reviewable
changes with a clear reproduction or test are easiest to merge.

## Before opening a change

1. Use JDK 11 or newer.
2. Run `bash build.sh && bash test.sh` on macOS/Linux/Git Bash, or
   `build.bat` followed by `test.bat` on Windows.
3. Describe the user-visible behaviour and add or update a JUnit test when the
   change affects domain or service logic.
4. Do not commit generated `out/`, `out-test/`, runtime data, preferences, or
   log files.

## Useful contribution areas

- Cross-platform build and accessibility checks.
- Persistence failure cases and migration tests.
- Event, invitation, notification, and reporting edge cases.
- Documentation corrections and reproducible bug reports.

For a bug report, include the operating system, JDK version, exact command,
expected behaviour, observed behaviour, and a minimal sequence of actions.

## Attribution

Project and repository contributors are recorded in [CONTRIBUTORS.md](CONTRIBUTORS.md).
Do not add or change another person's role without their confirmation.
