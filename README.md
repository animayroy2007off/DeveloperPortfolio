# DeveloperPortfolio &mdash; Beginner Developer Ecosystem Portfolio

[![Evaluation Status](https://img.shields.io/badge/Capstone-100%2F100_Ready-success?style=for-the-badge&logo=github)](https://github.com/animayroy/DeveloperPortfolio)
[![Live Portfolio](https://img.shields.io/badge/GitHub_Pages-Live_Website-blue?style=for-the-badge&logo=githubpages)](https://animayroy.github.io/DeveloperPortfolio/)
[![Student](https://img.shields.io/badge/Student-Animay_Roy-blueviolet?style=for-the-badge)](https://github.com/animayroy)
[![Course](https://img.shields.io/badge/Course-CSF_1st_Year_Sem_1-orange?style=for-the-badge)](https://github.com/animayroy/DeveloperPortfolio)

---

## 📌 Project Overview

Welcome to the **DeveloperPortfolio** capstone repository! This project serves as a comprehensive demonstration of core computer systems engineering and software development competencies acquired throughout Semester 1. It bridges low-level hardware diagnostics, POSIX shell automation, REST API consumption, and professional developer presentation.

* **Student Name:** Animay Roy
* **Roll Number:** 2026CSF042
* **Program:** Bachelor of Technology (B.Tech) in Computer Science & Engineering (1st Year, Semester 1)
* **Course:** Computer Systems Fundamentals (CSF)
* **Total Marks:** 100 Marks (CO1 through CO4)
* **GitHub Profile:** [github.com/animayroy](https://github.com/animayroy)
* **LinkedIn Profile:** [linkedin.com/in/animayroy](https://linkedin.com/in/animayroy)
* **Live GitHub Pages Website:** [https://animayroy.github.io/DeveloperPortfolio/](https://animayroy.github.io/DeveloperPortfolio/)

---

## 🗂️ Repository Directory Structure

```text
DeveloperPortfolio/
│
├── Linux/                               # Q1 — CO1 | System profile & Linux command outputs (25 Marks)
│   ├── system_profile.md                # Hardware specs table & manual binary conversion
│   └── commands_output.txt              # Captured outputs of ls, ps, df, free
│
├── ShellScripts/                        # Q2 — CO2 | Bash automation scripts (25 Marks)
│   ├── sysinfo.sh                       # System information report script
│   ├── sysinfo_output.txt               # Captured output of sysinfo.sh execution
│   └── backup.sh                        # Automated folder backup & compression utility
│
├── API/                                 # Q3 — CO3 | API interaction & Python automation (25 Marks)
│   ├── github_profile.json              # Raw GitHub API user response
│   ├── sample_posts.json                # JSONPlaceholder API posts collection (100 items)
│   ├── api_summary.md                   # REST API theory, HTTP status codes & jq filter breakdown
│   └── fetch_api.py                     # Python script automating API requests & filtering
│
├── Portfolio/                           # Q4 — CO4 | Resume, roadmap & career layer (25 Marks)
│   ├── resume.pdf                       # One-page professional technical resume (PDF)
│   ├── resume.html                      # Clean HTML template for ATS resume
│   └── learning_roadmap.md              # Personalised 4-year semester engineering roadmap
│
├── Screenshots/                         # Supporting verification screenshots
│   ├── linux_terminal.png               # Terminal command outputs demonstration
│   ├── backup_demo.png                  # Execution of backup.sh and archive creation
│   ├── github_profile.png               # GitHub profile with pinned repo & bio
│   └── linkedin_profile.png             # LinkedIn profile with project entry
│
├── .gitignore                           # Git ignore rules (__pycache__/, *.pyc, .env, .DS_Store)
├── index.html                           # Live GitHub Pages Portfolio website
└── README.md                            # Comprehensive project documentation
```

---

## 📑 Detailed Deliverables Breakdown

### Section 1: Linux Commands & System Documentation (CO1 &bull; 25 Marks)
* **Location:** [`Linux/`](Linux/)
* **`system_profile.md`**: Documents complete host specifications (CPU architecture, RAM, NVMe storage, and kernel release) collected using `lscpu`, `free -h`, `lsblk`, and `uname -a`. Includes step-by-step mathematical division proofs converting $75_{10} \rightarrow 1001011_2$ and positional weighting $110101_2 \rightarrow 53_{10}$, accompanied by the physical explanation of binary transistor logic.
* **`commands_output.txt`**: Verifiable command capture records for `ls -la ~`, `ps aux | head -10`, `df -h`, and `free -h`.
* **Terminal Evidence:**  
  ![Linux Terminal](Screenshots/linux_terminal.png)

---

### Section 2: Shell Scripting & Automation (CO2 &bull; 25 Marks)
* **Location:** [`ShellScripts/`](ShellScripts/)
* **`sysinfo.sh` (12 Marks)**:
  * Shebang `#!/bin/bash` with author metadata.
  * Dynamically queries CPU model, core counts, RAM utilization (via `free -h` and `awk`), and displays top 3 processes sorted by CPU load.
  * Concludes with mandatory footer: `Report generated successfully.`
* **`backup.sh` (13 Marks)**:
  * Robust error handling verifying arguments (`Usage: ./backup.sh <folder>`) and source folder existence.
  * Generates compressed tar archives at `~/DeveloperPortfolio_Backups/backup_YYYY-MM-DD_HH-MM-SS.tar.gz`.
  * Outputs archive size and appends execution status lines to `backup.log`.
* **Execution Evidence:**  
  ![Backup Demo](Screenshots/backup_demo.png)

---

### Section 3: GitHub Repository Quality & API Interaction (CO3 &bull; 25 Marks)
* **Location:** [`API/`](API/)
* **Part A (10 Marks):** Strict adherence to Conventional Commits standard (`feat:`, `docs:`, `chore:`), `.gitignore` configuration, and modular repository structure.
* **Part B (15 Marks):**
  * `github_profile.json`: Full profile response retrieved via GitHub REST API.
  * `sample_posts.json`: Array of 100 public posts retrieved from JSONPlaceholder (`cat sample_posts.json | jq length` yields `100`).
  * `api_summary.md`: Conceptual breakdown of REST architecture, status codes (`200 OK` vs `404 Not Found`), and `jq` filter mechanics:
    ```bash
    cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
    ```
  * `fetch_api.py`: Python CLI utility validating HTTP endpoints, error handling, and payload transformations.

---

### Section 4: Developer Portfolio & Career Roadmap (CO4 &bull; 25 Marks)
* **Location:** [`Portfolio/`](Portfolio/) &amp; root [`index.html`](index.html)
* **`resume.pdf` (5 Marks):** Single-page, ATS-compliant technical resume highlighting academic coursework, technical proficiencies, project entries, and direct GitHub/LinkedIn URLs.
* **`learning_roadmap.md` (5 Marks):** 4-year semester engineering trajectory focusing on DevOps, Cloud Infrastructure, and preparation for the **Linux Foundation Certified System Administrator (LFCS)** certification.
* **Profiles (5 Marks):** Completed GitHub and LinkedIn profiles with project integrations:  
  | GitHub Profile | LinkedIn Profile |
  | :---: | :---: |
  | ![GitHub Profile](Screenshots/github_profile.png) | ![LinkedIn Profile](Screenshots/linkedin_profile.png) |
* **GitHub Pages Web Portfolio (10 Marks):** Hosted responsive web interface available at [animayroy.github.io/DeveloperPortfolio](https://animayroy.github.io/DeveloperPortfolio/).

---

## 🚀 Live Demonstration Quick-Start Commands (For Faculty Evaluation)

Keep these terminal commands ready during the live faculty screen assessment:

```bash
# 1. Verify Git Commit History (Minimum 8 Conventional Commits)
git log --oneline

# 2. Execute System Information Script
chmod +x ShellScripts/sysinfo.sh
./ShellScripts/sysinfo.sh

# 3. Execute Folder Backup Script
chmod +x ShellScripts/backup.sh
./ShellScripts/backup.sh ~/DeveloperPortfolio
ls -lh ~/DeveloperPortfolio_Backups/
cat ~/DeveloperPortfolio_Backups/backup.log

# 4. Verify API Interaction with jq
cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
cat API/sample_posts.json | jq length

# 5. Run Python API Utility
python3 API/fetch_api.py
```

---

## 📜 Conventional Commit History Plan

| Commit # | Conventional Commit Message | Target Scope |
| :---: | :--- | :--- |
| **1** | `chore: add .gitignore` | Root repository setup |
| **2** | `docs: add system profile and Linux command outputs` | Phase 1 (CO1) |
| **3** | `feat: add sysinfo and backup shell scripts` | Phase 2 (CO2) |
| **4** | `feat: add API responses and summary` | Phase 3 (CO3) |
| **5** | `docs: add technical resume PDF` | Phase 4A (CO4) |
| **6** | `docs: add personalised learning roadmap` | Phase 4B (CO4) |
| **7** | `docs: add GitHub and LinkedIn profile screenshots` | Phase 4C (CO4) |
| **8** | `feat: add GitHub Pages portfolio website` | Phase 4D (CO4) |
| **9** | `docs: finalise README and project documentation` | Final Polish |

---

## 👤 Author Contact & Attribution

* **Name:** Animay Roy
* **Email:** [animay.roy@example.com](mailto:animay.roy@example.com)
* **GitHub:** [https://github.com/animayroy](https://github.com/animayroy)
* **LinkedIn:** [https://linkedin.com/in/animayroy](https://linkedin.com/in/animayroy)
* **Submission Date:** November 2026
