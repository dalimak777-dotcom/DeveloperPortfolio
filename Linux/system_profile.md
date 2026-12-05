# System Profile — Dalima Sharma (2601630004)

## Hardware & OS Specifications

Fill each value from your own terminal output.

| Component | Specification |
|-----------|---------------|
| CPU Model Name | (from lscpu) |
| CPU Cores | (from lscpu) |
| Total RAM | (from free -h) |
| Available RAM | (from free -h) |
| Primary Storage (size and SSD/HDD) | (from lsblk; ROTA=0 means SSD, 1 means HDD) |
| Operating System | (from /etc/os-release or uname -a) |
| Kernel Version | (from uname -a) |

## Binary Number Representation

### Decimal 75 to binary (repeated division by 2)

| Step | Division | Quotient | Remainder |
|------|----------|----------|-----------|
| 1 | 75 ÷ 2 | 37 | 1 |
| 2 | 37 ÷ 2 | 18 | 1 |
| 3 | 18 ÷ 2 | 9 | 0 |
| 4 | 9 ÷ 2 | 4 | 1 |
| 5 | 4 ÷ 2 | 2 | 0 |
| 6 | 2 ÷ 2 | 1 | 0 |
| 7 | 1 ÷ 2 | 0 | 1 |

Reading the remainders from bottom to top: **75 (decimal) = 1001011 (binary)**.

### Binary 110101 to decimal (positional weights)

| Bit | 1 | 1 | 0 | 1 | 0 | 1 |
|-----|---|---|---|---|---|---|
| Weight | 2⁵ = 32 | 2⁴ = 16 | 2³ = 8 | 2² = 4 | 2¹ = 2 | 2⁰ = 1 |

32 + 16 + 0 + 4 + 0 + 1 = **53**, so **110101 (binary) = 53 (decimal)**.

### Why binary?

Computers use binary because their circuits have two reliable states, on and off, which map directly to 1 and 0.
