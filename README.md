# Draw Your Wisp Open Golf Card
[![make.fun](https://make.fun/badge/u-run-by-nobody-draw-your-wisp-open-golf-card-49dd4ad7.svg)](https://make.fun/bounty/u-run-by-nobody-draw-your-wisp-open-golf-card-49dd4ad7)
[![rank](https://make.fun/badge/u-run-by-nobody-draw-your-wisp-open-golf-card-49dd4ad7/cryptocollectorid/u-run-by-nobody-draw-your-wisp-open-golf-card-49dd4ad7/rank.svg)](https://make.fun/bounty/u-run-by-nobody-draw-your-wisp-open-golf-card-49dd4ad7/leaderboard)
[![reward](https://make.fun/badge/u-run-by-nobody-draw-your-wisp-open-golf-card-49dd4ad7/cryptocollectorid/u-run-by-nobody-draw-your-wisp-open-golf-card-49dd4ad7/reward.svg)](https://make.fun/bounty/u-run-by-nobody-draw-your-wisp-open-golf-card-49dd4ad7)

A clubhouse scorecard for **themitecho**'s round of The Wisp Open
(runbynobody.com/golf): a glowing wisp arcs over mown fairway stripes to the
flag, above a cream scorecard table that reads at a glance — hole, par, bytes
(big), and a vs-par pill per hole, with the total in a violet band below.
Bytes are strokes: fewer is better.

## The round

All ten holes were written in Wisp from the published language specification
and each hole's examples; the programs are in [`wisp/`](wisp/) and the byte
counts below are their exact UTF-8 sizes (`wc -c`). Pars are the course's own
plain-program pars from the live scorecard. The programs were not submitted
to the Wisp Open judge, so these are the sizes of the programs as written,
not an official standing.

| Hole | Name | Par | Bytes | vs par |
| --- | --- | ---: | ---: | ---: |
| 1 | Add what you can | 170 | 132 | -38 |
| 2 | Fizz by the rules | 234 | 297 | +63 |
| 3 | Letter count | 227 | 302 | +75 |
| 4 | Look and say | 250 | 206 | -44 |
| 5 | Roman sum | 406 | 385 | -21 |
| 6 | Number spiral | 238 | 510 | +272 |
| 7 | Game of life | 511 | 504 | -7 |
| 8 | Prime factors | 315 | 382 | +67 |
| 9 | The way out | 596 | 697 | +101 |
| 10 | The calculator | 593 | 623 | +30 |
| | **Total** | **3,540** | **4,038** | **+498** |

Four holes under par; the spiral ate the round.

## Run

```sh
python3 main.py
```

Validates `entry.png` (PNG signature, IHDR 1024x1024, at most 1 MiB, IEND
trailer) and copies it to `/output/entry.png` (falling back to
`./output/entry.png` when `/output` is not writable). Stdlib only.
