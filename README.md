# EyalSec Homebrew tap

Homebrew formulae of EyalSec: `es-python`, real-time protection (RASP and IAST) for Python, and `eyalsec-cli`, which reads your EyalSec events and machines from a terminal.

```bash
brew install eyalsec/tap/es-python      # Linux
brew install eyalsec/tap/eyalsec-cli    # macOS and Linux
```

[![OpenSSF Scorecard](https://api.scorecard.dev/projects/github.com/EyalSec/homebrew-tap/badge)](https://scorecard.dev/viewer/?uri=github.com/EyalSec/homebrew-tap)

| Formula | What it is |
|---|---|
| [`es-python`](Formula/es-python.rb) | Run your Python program protected: `es-python --conf default app.py` reports or blocks SQL injection, command injection, unsafe deserialization, path traversal and SSRF at the operation. The first run installs es-python for your user and connects this computer to a new EyalSec account; `es-python web` opens your dashboard, already signed in. Guide: [Install es-python with one command](https://eyalsec.com/docs/install-package-manager). |
| [`eyalsec-cli`](Formula/eyalsec-cli.rb) | Read your EyalSec events and machines from a terminal or a CI step: list, search and export events as CSV or JSON, show one event's full detail, list machines and runs. Source and docs: [EyalSec/eyalsec-cli](https://github.com/EyalSec/eyalsec-cli). |

`eyalsec-cli` installs the binaries published on its GitHub release page, which carry build provenance attestations; its checksums come from that release's `checksums.txt`. This repository's CI installs and tests every formula before you do.

Using `eyalsec-guard`? es-python replaces it: `brew install eyalsec/tap/es-python`.

es-python is runtime application self-protection (RASP) and interactive application security testing (IAST) for Python, made by EyalSec. It runs your Django, Flask or FastAPI application, worker, script or test suite unchanged and reports or blocks SQL injection, command injection, insecure deserialization, path traversal and SSRF at the operation. No sign-up is needed first, the first month is free with no card, and the guides are at [eyalsec.com/docs/python-security-guides](https://eyalsec.com/docs/python-security-guides).

Questions: support@eyalsec.com. Security reports: security@eyalsec.com.

## Find EyalSec

[Website](https://eyalsec.com) · [Python security guides](https://eyalsec.com/docs/python-security-guides) · [Live attack demo](https://vp.eyalsec.com) · [YouTube](https://www.youtube.com/@EyalSec) · [LinkedIn](https://www.linkedin.com/company/eyalsec/) · [X](https://x.com/eyalsec) · [Bluesky](https://bsky.app/profile/eyalsec.com) · [DEV](https://dev.to/eyalsec) · [Medium](https://medium.com/@eyalsec_team) · [HackerOne](https://hackerone.com/eyalsec) · [PyPI](https://pypi.org/project/es-python/)

## License

MIT. See [LICENSE](LICENSE).
