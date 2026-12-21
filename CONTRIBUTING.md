# Contributing

Contributions are welcome, especially ports to new platforms and fixes for existing ones.

1. Fork the repository and create a feature branch.
2. Add or update files in the relevant platform directory, including a short README with install instructions.
3. Include the attribution requested in [LICENSE](LICENSE) somewhere in any new implementation file:

   ```
   The Workman Keyboard Layout created by OJ Bucao.
   https://workmanlayout.org
   ```
4. Open a pull request describing the platform and how you tested it.

Please [open an issue](https://github.com/workman-layout/Workman/issues) for bugs or questions.

## Local checks

CI runs `python3 scripts/validate.py` on every pull request. It checks that the macOS `.keylayout` and `.plist` files are well-formed, that no key code is repeated within a key map, and that the OpenBSD shell scripts parse. It needs Python 3 and nothing else.

To run the same check before each commit, install [pre-commit](https://pre-commit.com) and enable the hook once:

```
pre-commit install
```

To run it by hand, use `python3 scripts/validate.py` or `pre-commit run --all-files`.
