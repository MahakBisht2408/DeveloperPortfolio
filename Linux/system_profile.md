# System Profile & Binary Number Representation

**Student Name:** Mahak Bisht  
**Roll Number:** 2601010222  
**University:** K.R. Mangalam University (School of Engineering and Technology)  
**Course:** CS Fundamentals & Career Pathways Lab (CSE103) — CO1  

---

## Workstation Hardware & OS Specifications

The table below documents real system specifications captured directly on macOS (`Darwin 24.6.0`) using `sysctl`, `vm_stat`, `diskutil info /`, `df -h`, `sw_vers`, and `uname -a` (the macOS equivalents of Linux `lscpu`, `free -h`, and `lsblk`).

| Component | Specification |
| :--- | :--- |
| CPU Model Name & Cores | Apple M4 (ARM64) — 10 Cores (10 Physical / 10 Logical) |
| Total RAM & Available RAM | 16 GB Total (17,179,869,184 bytes); ~6.23 GiB Available (free + inactive + speculative pages via `vm_stat`) |
| Primary Storage Size & Type | 245.1 GB (228 GiB APFS Container on `disk0s2`), Solid State Drive (SSD — Apple Fabric NVMe), 144.1 GB (134 GiB) Free |
| Operating System & Kernel Version | macOS 15.6 (Build 24G84) — `Darwin 24.6.0` (`xnu-11417.140.69~1/RELEASE_ARM64_T8132 arm64`) |

---

## Binary Number Representation

### 1. Decimal `75` to Binary (Repeated Division by 2)

Divide `75` repeatedly by `2` and record the quotient and remainder at each step until the quotient reaches `0`:

- `75 ÷ 2 = 37` remainder **1** (LSB)
- `37 ÷ 2 = 18` remainder **1**
- `18 ÷ 2 = 9` remainder **0**
- `9 ÷ 2 = 4` remainder **1**
- `4 ÷ 2 = 2` remainder **0**
- `2 ÷ 2 = 1` remainder **0**
- `1 ÷ 2 = 0` remainder **1** (MSB)

Reading the remainders from bottom to top (MSB to LSB):

**`75₁₀ = 1001011₂`**

*(Verification: $64 + 8 + 2 + 1 = 75$)*

### 2. Binary `110101` to Decimal (Positional Weight Method)

Multiply each binary digit by its positional power of `2` from left ($2^5$) to right ($2^0$):

| Bit Position | $2^5$ (32) | $2^4$ (16) | $2^3$ (8) | $2^2$ (4) | $2^1$ (2) | $2^0$ (1) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| **Binary Digit** | `1` | `1` | `0` | `1` | `0` | `1` |
| **Weighted Value** | $1 \times 32 = 32$ | $1 \times 16 = 16$ | $0 \times 8 = 0$ | $1 \times 4 = 4$ | $0 \times 2 = 0$ | $1 \times 1 = 1$ |

Summing all weighted values:

`32 + 16 + 0 + 4 + 0 + 1 = 53`

**`110101₂ = 53₁₀`**

### Why Computers Use Binary Internally

Computers use binary internally because digital hardware relies on microscopic transistors that can reliably, rapidly, and unambiguously represent and switch between two distinct electrical voltage states (`OFF` = `0` and `ON` = `1`) with maximum noise immunity.
