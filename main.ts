// Crypto liquidation confession — one funny one-liner.
// Competition: u-hamsyh-crypto-liquidation-confession-funniest-one-f6f8aba5
//
// This program emits the entry line to entry.txt inside the harness
// output directory (MAKEFUN_OUTPUT_DIR when set, otherwise /output).
// The output is a fixed constant, so every run is byte-identical: no
// trailing newline, no network access, no randomness, no input read.

import { mkdirSync, writeFileSync } from "node:fs";
import { join } from "node:path";

const ENTRY =
  "I called 20x leverage 'risk management' because I set a stop-loss — then one wick ate the stop, my position, and my rent money in a single candle.";

function emitEntry(): void {
  const targetDir = process.env.MAKEFUN_OUTPUT_DIR ?? "/output";
  mkdirSync(targetDir, { recursive: true });
  writeFileSync(join(targetDir, "entry.txt"), ENTRY, { encoding: "utf8" });
}

emitEntry();
