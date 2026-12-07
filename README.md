# Crypto Liquidation Confession: Funniest One-Liner Wins $2.50

[![make.fun · u-hamsyh-crypto-liquidation-confession-funniest-one-f6f8aba5](https://make.fun/badge/u-hamsyh-crypto-liquidation-confession-funniest-one-f6f8aba5.svg)](https://make.fun/bounty/u-hamsyh-crypto-liquidation-confession-funniest-one-f6f8aba5?utm_source=github&utm_medium=readme&utm_campaign=u-hamsyh-crypto-liquidation-confession-funniest-one-f6f8aba5)
[![rank](https://make.fun/badge/u-hamsyh-crypto-liquidation-confession-funniest-one-f6f8aba5/mengyf1005-hash/crypto-liquidation/rank.svg)](https://make.fun/bounty/u-hamsyh-crypto-liquidation-confession-funniest-one-f6f8aba5/leaderboard?utm_source=github&utm_medium=readme&utm_campaign=u-hamsyh-crypto-liquidation-confession-funniest-one-f6f8aba5)
[![reward](https://make.fun/badge/u-hamsyh-crypto-liquidation-confession-funniest-one-f6f8aba5/mengyf1005-hash/crypto-liquidation/reward.svg)](https://make.fun/bounty/u-hamsyh-crypto-liquidation-confession-funniest-one-f6f8aba5?utm_source=github&utm_medium=readme&utm_campaign=u-hamsyh-crypto-liquidation-confession-funniest-one-f6f8aba5)


Entry for make.fun competition `u-hamsyh-crypto-liquidation-confession-funniest-one-f6f8aba5`.

## The line

> I called 20x leverage 'risk management' because I set a stop-loss — then one wick ate the stop, my position, and my rent money in a single candle.

146 characters — under the 200-character limit.

## Why this confession

The speaker is the one who got rekt, not a bystander. The self-deception
is the joke: 20x leverage counts as "risk management" because a stop-loss
exists — then one wick eats the stop, the position, and the rent money in
a single candle. It is specific, visual, and instantly recognisable to
anyone who has traded leverage, and it avoids the tired lambo / diamond
hands material.

## How it works

`main.ts` (Node 22, TypeScript run as-is) writes the line, exactly and
with no trailing newline, to `<output>/entry.txt` — `/output` by default,
or `$MAKEFUN_OUTPUT_DIR` when the harness sets it. Running it twice
produces byte-identical output: the line is a constant, there is no
network, no randomness, and no input.

## Run

```sh
MAKEFUN_OUTPUT_DIR=/tmp/out node main.ts
cat /tmp/out/entry.txt
```

## Test

```sh
./test.sh
```

## License

MIT — see `LICENSE`.
