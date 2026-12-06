# System Profile

**Student:** Vardaan | **Roll No:** `2601060034` | **Machine:** `DESKTOP-6VTPOO7`

## Hardware & OS Specifications

| Component | Specification | Source Command |
| :--- | :--- | :--- |
| CPU Model Name & Core Count | AMD Ryzen 3 3250U with Radeon Graphics — 4 logical CPUs (2 cores, 2 threads/core) | `lscpu`, `nproc` |
| Total & Available RAM | Total: `4.7Gi`, Available: `4.1Gi` | `free -h` |
| Primary Storage Size & Type | Physical Host: `240 GB` SATA **SSD** (`GIGABYTE GP-GSTFS31240GNTD`); WSL2 Root (`lsblk`): `/dev/sdd` `1T` (`1007G` mounted at `/`) | `lsblk`, `df -h` |
| Operating System & Kernel | Ubuntu 26.04.1 LTS (Resolute Raccoon) — `Linux DESKTOP-6VTPOO7 6.18.40.1-microsoft-standard-WSL2 #1 SMP PREEMPT_DYNAMIC Fri Jul 31 22:12:15 UTC 2026 x86_64 GNU/Linux` | `/etc/os-release`, `uname -a` |

## Binary Number Representation

### Decimal 75 to Binary (Repeated Division by 2)

- `75 ÷ 2 = 37` — remainder **`1`** (LSB)
- `37 ÷ 2 = 18` — remainder **`1`**
- `18 ÷ 2 = 9` — remainder **`0`**
- `9 ÷ 2 = 4` — remainder **`1`**
- `4 ÷ 2 = 2` — remainder **`0`**
- `2 ÷ 2 = 1` — remainder **`0`**
- `1 ÷ 2 = 0` — remainder **`1`** (MSB)

Reading the remainders from bottom to top gives **`1001011`**.

### Binary `110101` to Decimal (Positional Weights)

- `1 × 2^5 = 1 × 32 = 32`
- `1 × 2^4 = 1 × 16 = 16`
- `0 × 2^3 = 0 × 8  = 0`
- `1 × 2^2 = 1 × 4  = 4`
- `0 × 2^1 = 0 × 2  = 0`
- `1 × 2^0 = 1 × 1  = 1`

Sum of positional weights: `32 + 16 + 0 + 4 + 0 + 1` = **`53`**.

### Why Computers Use Binary

Computers use binary (`0` and `1`) internally because digital circuits and transistors operate most reliably with two distinct voltage states—low voltage (OFF / `0`) and high voltage (ON / `1`). Using only two states provides strong immunity to electrical noise and signal degradation, keeps logic gate hardware simple and inexpensive to manufacture at scale, and enables exact Boolean arithmetic.
