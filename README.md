# EyalSec Homebrew tap

Homebrew formulae for the open-source tools of EyalSec, the makers of es-python: `eyalsec-guard`, which reports or blocks shell commands, `eval`/`exec`, pickle loads and network connections in a running Python program, and `eyalsec-cli`, which reads your EyalSec events and machines from a terminal. For macOS and Linux.

```bash
brew install eyalsec/tap/eyalsec-guard
brew install eyalsec/tap/eyalsec-cli
```

[![OpenSSF Scorecard](https://api.scorecard.dev/projects/github.com/EyalSec/homebrew-tap/badge)](https://scorecard.dev/viewer/?uri=github.com/EyalSec/homebrew-tap)

| Formula | What it is |
|---|---|
| [`eyalsec-guard`](Formula/eyalsec-guard.rb) | See and stop risky operations in a running Python program: `eyalsec-guard app.py` reports every shell command, `eval`/`exec`, pickle load and connection with the line of code that made it, `--block command,code` stops them, and `--deps` shows what each installed dependency did. Built on Python audit hooks (PEP 578), MIT. Source and docs: [EyalSec/eyalsec-guard](https://github.com/EyalSec/eyalsec-guard). |
| [`eyalsec-cli`](Formula/eyalsec-cli.rb) | Read your EyalSec events and machines from a terminal or a CI step: list, search and export events as CSV or JSON, show one event's full detail, list machines and runs. Source and docs: [EyalSec/eyalsec-cli](https://github.com/EyalSec/eyalsec-cli). |

`eyalsec-cli` installs the binaries published on its GitHub release page, which carry build provenance attestations; its checksums come from that release's `checksums.txt`. `eyalsec-guard` installs the source distribution published on PyPI into its own virtual environment. This repository's CI installs and tests every formula on macOS and Linux before you do.

es-python is runtime application self-protection (RASP) and interactive application security testing (IAST) for Python, made by EyalSec. It runs your Django, Flask or FastAPI application, worker, script or test suite unchanged and reports or blocks SQL injection, command injection, insecure deserialization, path traversal and SSRF at the operation. Sign up at [eyalsec.com](https://eyalsec.com); the first month is free, and the guides are at [eyalsec.com/docs/python-security-guides](https://eyalsec.com/docs/python-security-guides).

Questions: support@eyalsec.com. Security reports: security@eyalsec.com.

## License

MIT. See [LICENSE](LICENSE).
