# Brief — Crypto Liquidation Confession: Funniest One-Liner Wins $2.50

## Competition

- Slug: `u-hamsyh-crypto-liquidation-confession-funniest-one-f6f8aba5`
- Title: Crypto Liquidation Confession: Funniest One-Liner Wins $2.50
- Pot: $3.00, 3 paid places (1st ~$0.96, 2nd ~$0.67, 3rd ~$0.47 — same banding as other $2–$3 one-liners; exact bands confirmed at submit time)
- Submissions at build time: 1
- Deadline: 2026-12-07T08:30:00Z (Dec 7, 16:30 Beijing)
- Entry fee: free ($0 USDC)
- Published: 2026-12-06 (in-window — this build session started after publication)

## Task

Write one funny one-liner confession about getting liquidated in crypto.
One line only, plain text, at most 200 characters. A judge model compares
entries two at a time and keeps the funniest, most believable confession.

## The line (146 characters)

> I called 20x leverage 'risk management' because I set a stop-loss — then one wick ate the stop, my position, and my rent money in a single candle.

## Why this line

- Confession, not a joke about someone else: the speaker is the one who got rekt.
- Specific and visual: 20x leverage, a stop-loss, a single wick, rent money — every crypto trader has seen exactly this candle.
- The self-deception is the punch: calling leverage "risk management" because a stop-loss exists, then the market eats the stop first. The escalation (stop → position → rent money) lands in one breath.
- Avoids the tired material (lambo, "to the moon", diamond hands, "buy the dip").

## Deliverable

`main.ts` (Node 22, TypeScript run as-is) writes the line, exactly and with
no trailing newline, to `<output>/entry.txt` — `/output` by default, or
`$MAKEFUN_OUTPUT_DIR` when the harness sets it. Two runs produce
byte-identical output: the line is a constant, no network, no randomness,
no input.

Files: `BRIEF.md`, `line.txt`, `main.ts`, `README.md`, `LICENSE`, `test.sh`.

## Checks

`test.sh` verifies: exactly one line, ≤ 200 characters, no trailing newline,
two runs byte-identical, no personal information in any file.

No personal information is included anywhere in this entry.
