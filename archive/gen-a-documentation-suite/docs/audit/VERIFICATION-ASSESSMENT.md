# Assessment of VERIFICATION_REPORT.md
The original is preserved unchanged at [VERIFICATION_REPORT](../history/VERIFICATION_REPORT.md).

## Reproduced in this audit
| Claim | Result |
|---|---|
| Archive size 8,393,014 bytes | Matches |
| SHA-256 `de1ab6e9…baa2a0` | Matches |
| MD5 `419718a562cbfdf0776773400efbcb16` (session summary) | Matches |
| Archive integrity | No errors |
| 114 files | Matches |
| 111 source references resolve, 80 generated | Matches |
| `config/features` is 4.8 | Confirmed |
| Headlight tween fix present | Confirmed by reading |

The report says 15 directories; this audit counted 14 below `TruckTown/` (15 including `TruckTown/` itself).

## Previously reported, not reproduced
179/179 functional checks, headless and Forward+ runs, `--import` and `--check-only` results, screenshots, measured speeds 2.65–5.11 m/s and 9.10 m/s. The test harness and screenshots are not in the archive, so they cannot be re-run.

## Where the report is incomplete
- "NIGHT/SUNSET enable lights + lamps": the code does this only when cycling moods (D-01).
- "No errors" runs do not detect D-02 to D-13.

## Environment limits
This audit had no Godot binary, GPU, sound device or Android device. The earlier session had no GPU (SDFGI never rendered) and no sound card.

## Unverified
Everything on Android; physical gamepad; audible audio; SDFGI appearance; Compatibility renderer path.
