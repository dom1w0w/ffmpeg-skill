# Cutline demo

A real run on a Linux box (FFmpeg 7.1.5, Python 3.13), captured with `script` so the log is the actual terminal output.

```bash
bash demo/run_demo.sh            # what was run
script -q -e -c "bash demo/run_demo.sh" demo/cutline-demo.log
```

Steps (all through this fork's renamed surfaces):

1. `cutline doctor`: capability check through the renamed `cutline` command (`package.json` "bin", `bin/install.js`).
2. `scripts/probe.py demo/sample.mp4`: probe first.
3. `scripts/silence.py --list`, then `scripts/silence.py -o ...`: find and remove the silent gap.
4. `scripts/probe.py` on the output: 12.2 s in, 9.7 s out.
5. `scripts/check.py --platform youtube`: delivery check (it FAILs loudness at -20.8 LUFS; that is the real result for this TTS sample, left as-is).
6. `scripts/verify.py --quick`: toolchain verification on the output; report in `verify-report.md` (6 steps, 0 failed).
7. `cutline mcp`: the MCP server over stdio. `initialize` returns `serverInfo.name = "cutline"`, then `tools/list`, then `tools/call probe`.

Files:

- `cutline-demo.log`: full terminal output
- `verify-report.md`: report written by `verify.py`
- `sample.mp4`: the input, generated on the box (`testsrc2` video + espeak-ng speech with a 2.5 s silent gap; no third-party media)
- `run_demo.sh`: the script

Generated outputs go to `demo/out/` (git-ignored).
