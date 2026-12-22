# Logic Specification & Truth Table

## 1. Boolean Equation
From `practice-data.csv`, `expected_output` is `1` only in row `T08` (`reset=0`, `enable=1`, `input_a=1`, `input_b=1`) and `0` in all other 15 rows:

`out = (~reset) & enable & input_a & input_b`

Functionally, this is a synchronous **2-input AND gate** with an **active-high `enable`** and a higher-priority **active-high `reset`**.

---

## 2. Clock & Reset Assumptions
* **Clock (`clk`):** Positive-edge triggered (`posedge clk`), single clock domain. All inputs are assumed synchronous to `clk` and meet setup/hold timing requirements.
* **Reset (`reset`):** Active-high, synchronous reset. When `reset = 1`, `out` is forced to `0` on the next rising clock edge, overriding `enable`, `input_a`, and `input_b`.
* **Enable (`enable`):** Active-high enable. When `reset = 0` and `enable = 1`, `out` evaluates `input_a & input_b`; when `enable = 0`, `out` is forced to `0`.
* **Input Domain:** All inputs (`reset`, `enable`, `input_a`, `input_b`) must be strictly binary (`0` or `1`). Missing or unknown inputs (`X`) are not silently coerced to `0`.

---

## 3. Condensed Functional Truth Table

| `reset` | `enable` | `input_a` | `input_b` | `expected_output` | Behavior |
| :---: | :---: | :---: | :---: | :---: | :--- |
| `1` | `X` | `X` | `X` | `0` | Reset active (`T09`–`T16`) |
| `0` | `0` | `X` | `X` | `0` | Disabled (`T01`–`T04`) |
| `0` | `1` | `0` | `0` | `0` | Enabled: `0 AND 0 = 0` (`T05`) |
| `0` | `1` | `0` | `1` | `0` | Enabled: `0 AND 1 = 0` (`T06`) |
| `0` | `1` | `1` | `0` | `0` | Enabled: `1 AND 0 = 0` (`T07`) |
| `0` | `1` | `1` | `1` | `1` | Enabled: `1 AND 1 = 1` (`T08`) |

---

## 4. Complete 16-Row Truth Table (`practice-data.csv`)

| `case_id` | `reset` | `enable` | `input_a` | `input_b` | `expected_output` |
| :---: | :---: | :---: | :---: | :---: | :---: |
| T01 | 0 | 0 | 0 | 0 | 0 |
| T02 | 0 | 0 | 0 | 1 | 0 |
| T03 | 0 | 0 | 1 | 0 | 0 |
| T04 | 0 | 0 | 1 | 1 | 0 |
| T05 | 0 | 1 | 0 | 0 | 0 |
| T06 | 0 | 1 | 0 | 1 | 0 |
| T07 | 0 | 1 | 1 | 0 | 0 |
| T08 | 0 | 1 | 1 | 1 | 1 |
| T09 | 1 | 0 | 0 | 0 | 0 |
| T10 | 1 | 0 | 0 | 1 | 0 |
| T11 | 1 | 0 | 1 | 0 | 0 |
| T12 | 1 | 0 | 1 | 1 | 0 |
| T13 | 1 | 1 | 0 | 0 | 0 |
| T14 | 1 | 1 | 0 | 1 | 0 |
| T15 | 1 | 1 | 1 | 0 | 0 |
| T16 | 1 | 1 | 1 | 1 | 0 |
