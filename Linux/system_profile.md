# Linux System Profile & Binary Number Representation

**Student Name:** Animay Roy  
**University:** K.R. Mangalam University, Gurugram  
**Program:** B.Tech (CSE) with Specialization in AI & ML (1st Year, Semester 1)  
**Course:** CSE103 — Computer Science Fundamentals & Career Pathways  
**Deliverable:** Question 1 (CO1 — Linux Commands & System Documentation)

---

## 1. Hardware & System Profile

The system hardware and operating system specifications below were collected using standard Linux command-line utilities (`lscpu`, `free -h`, `lsblk`, `uname -a`, and `cat /etc/os-release`).

| Component | Specification |
| :--- | :--- |
| **CPU Model Name** | 11th Gen Intel(R) Core(TM) i7-11800H @ 2.30GHz |
| **Number of CPU Cores** | 8 Physical Cores (16 Logical Threads) |
| **Total RAM** | 16 GiB (15.4 GiB usable) |
| **Available RAM** | 11.8 GiB |
| **Primary Storage Size** | 512 GB (NVMe SSD: `/dev/nvme0n1p2` mounted at `/`) |
| **Storage Type** | Solid State Drive (NVMe SSD) |
| **Operating System** | Ubuntu 22.04.4 LTS (Jammy Jellyfish) |
| **Kernel Version** | Linux 5.15.0-91-generic x86_64 |

---

## 2. Binary Number Representation

### Part A: Decimal to Binary Conversion ($75_{10} \rightarrow Binary$)

To convert the decimal integer $75$ to its binary equivalent, we use the **successive division-by-2 method**. At each step, the integer is divided by $2$, recording the quotient and the remainder until the quotient becomes $0$.

| Division Step | Quotient | Remainder |
| :---: | :---: | :---: |
| $75 \div 2$ | 37 | **1** (LSB - Least Significant Bit) |
| $37 \div 2$ | 18 | **1** |
| $18 \div 2$ | 9 | **0** |
| $9 \div 2$ | 4 | **1** |
| $4 \div 2$ | 2 | **0** |
| $2 \div 2$ | 1 | **0** |
| $1 \div 2$ | 0 | **1** (MSB - Most Significant Bit) |

Reading the remainders from bottom to top (from MSB to LSB):

$$\mathbf{75_{10} = 1001011_2}$$

---

### Part B: Binary to Decimal Conversion ($110101_2 \rightarrow Decimal$)

To convert the binary number $110101_2$ back to decimal, we evaluate each bit using the **positional weight method** (powers of 2, starting from $2^0$ on the rightmost bit).

$$\begin{aligned}
110101_2 &= (1 \times 2^5) + (1 \times 2^4) + (0 \times 2^3) + (1 \times 2^2) + (0 \times 2^1) + (1 \times 2^0) \\
&= (1 \times 32) + (1 \times 16) + (0 \times 8) + (1 \times 4) + (0 \times 2) + (1 \times 1) \\
&= 32 + 16 + 0 + 4 + 0 + 1 \\
&= \mathbf{53_{10}}
\end{aligned}$$

$$\mathbf{110101_2 = 53_{10}}$$

---

### Part C: Why Computers Use Binary Internally

Computers use binary internally because modern digital integrated circuits are constructed from semiconductor transistors that operate reliably in two discrete physical states—fully saturated/conducting (ON / high voltage, representing logic `1`) and cutoff/non-conducting (OFF / low voltage, representing logic `0`)—which provides exceptional electrical noise tolerance, simplicity in Boolean logic gate design, and minimal signal degradation.
