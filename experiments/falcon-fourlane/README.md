# Four-lane Falcon NTT: reproducible negative result

This is an explicitly non-formal failed-approach study, not a winning ratchet,
not a full-calldata equivalence proof, and not a production Falcon verifier.
The target is the synthetic degree-64 `ethfalcon-ntt64-norm-evm` kernel.

## Observed result

| Runtime | Bytes | Gas on the same accepting corpus witness |
|---|---:|---:|
| Credited PR 122 | 10,494 | 23,234 |
| Four lanes, 2^64 radix with polynomial projections | 14,947 | 26,581 |
| Four lanes, q*2^52 radix with positive digit recovery | 14,413 | 25,491 |

Every runtime returns true on that witness. Its SHA-256 is
`ad441a754b398e4f9f0885883da848ba944330c67fb346f435bdbd121f881b00`.
The observed witness alone gives a lower bound on each candidate's worst case;
both therefore fail the 19,584-gas qualification ceiling against PR 122.
There is no claim that every possible four-lane optimization is impossible.

## Reproduce

Use native Python 3.12+, Node 22.22+ and Git. No wallet or transaction is needed.
From this directory, clone the unchanged official verifier and pin it:

```text
git clone https://github.com/MuncleUscles/pnp.fun.git tools
git -C tools checkout b27b6f5b323fed09eb0d36649801bf469c33fced
python -m venv .venv
```

Use `.venv\Scripts\python.exe` on Windows, or `.venv/bin/python` elsewhere,
for the following `python` commands:

```text
python -m pip install z3-solver==5.5.0.0
npm ci --ignore-scripts --no-audit --no-fund
python falcon_fourlane_bounds.py
python build_falcon_fourlane.py
python build_falcon_radix.py
node compile-yul.mjs FalconFourLane.yul unoptimized
node compile-yul.mjs FalconRadix.yul unoptimized
python measure_fourlane.py FalconFourLane.yul.hex
python measure_fourlane.py FalconRadix.yul.hex
python profile_fourlane_gas.py
```

The generators compare 100 and 200 deterministic random instances against the
independent scalar model in the pinned protocol, checking 12,800 and 25,600
scalar projections. Each EVM comparison runs the official 13-case corpus and
eight additional deterministic accepting instances against the pinned reference.
These finite checks do not establish all-input equivalence.

`profile_fourlane_gas.py` counts executed instructions with Python's tracing API;
it does not edit the verifier. The returned gas minus the static opcode sum is
203 gas of memory expansion in all three cases. The reported gas is from the
pinned concrete interpreter, not an independently reproduced revm run.

## Bounds and provenance

The rational schedule has 80 packed butterflies through five levels rather
than the 192 butterflies in PR 122. But rational denominator multiplication,
four-lane packing and recovery remove the anticipated EVM saving. The q-radix
candidate still executes 640 MULs, exactly as many as the credited runtime,
while executing 96 extra DIVs, 64 extra MODs and 256 extra memory operations.
See `fourlane-opcode-census.json` for exact counts, runtime hashes and costs.

The schedule chooses small a,b with b = a*zeta modulo q and propagates exact
integer coefficient bounds. The largest growth bound is 48,211,954,168. For
q-radix recovery, all four digits are made positive with q-multiple biases;
the final packed word's conservative bound occupies at most 247 bits.

Original four-lane construction, bounds, generators and measurements:
klopp78, assisted by Codex. The range-check and padded-norm prefix is copied
with attribution from MuncleUscles/pq-ratchets PR 122, commit
`a6c9047611f3b8363973a82db8f593ce4cd7cac6`, and inherits its PR 47 antecedent.
The rational-twiddle precedent is credited PR 154. No discovery credit is
claimed for those earlier constructions. New work uses
`CC0-1.0 OR MIT OR Apache-2.0`; copied prefix retains its existing same license.

`falcon122.hex` is the credited public comparison runtime, not our contribution.
The corresponding original artifact is pinned at:
https://github.com/MuncleUscles/pq-ratchets/blob/a6c9047611f3b8363973a82db8f593ce4cd7cac6/research/artifacts/r-falcon-202612081735.json
