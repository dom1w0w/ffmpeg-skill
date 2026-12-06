# cutline verification

1 files, 6 steps, 0 failed

## /workspace/forks/ffmpeg-skill/demo/out/sample_tight.mp4
9.7s, h264 640x360 @ 30.0 yuv420p, audio aac 1ch

| step | result | time | error |
|---|---|---|---|
| probe | PASS | 0s |  |
| cut copy | PASS | 1.3s |  |
| cut accurate | PASS | 1.2s |  |
| fit 9:16 | PASS | 1.3s |  |
| caption | PASS | 1.6s |  |
| export x | PASS | 3.8s |  |
| overlay text | SKIP | - | --quick runs probe, copy cut, fit, caption and export only |
| look sheet | SKIP | - | --quick runs probe, copy cut, fit, caption and export only |
| color to-sdr | SKIP | - | --quick runs probe, copy cut, fit, caption and export only |
| hdr preserved | SKIP | - | --quick runs probe, copy cut, fit, caption and export only |
| probe analyze | SKIP | - | --quick runs probe, copy cut, fit, caption and export only |
| loudness measure | SKIP | - | --quick runs probe, copy cut, fit, caption and export only |
| silence list | SKIP | - | --quick runs probe, copy cut, fit, caption and export only |
| audio downmix | SKIP | - | --quick runs probe, copy cut, fit, caption and export only |
