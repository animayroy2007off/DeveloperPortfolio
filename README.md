# DeveloperPortfolio &mdash; Beginner Developer Ecosystem Portfolio

* **Student Name:** Animay Roy
* **University:** K.R. Mangalam University, Gurugram
* **Program:** B.Tech (CSE) with Specialization in AI & ML (1st Year, Semester 1)
* **GitHub Profile:** [https://github.com/animayroy2007off](https://github.com/animayroy2007off)
* **LinkedIn Profile:** [https://www.linkedin.com/in/animay-roy-5b4034407](https://www.linkedin.com/in/animay-roy-5b4034407)
* **Live GitHub Pages Website:** [https://animayroy2007off.github.io/DeveloperPortfolio/](https://animayroy2007off.github.io/DeveloperPortfolio/)

---

## Project Overview

This public repository presents the **Beginner Developer Ecosystem Portfolio** capstone project (100 marks). It compiles practical lab work across four foundational modules: Linux system documentation, Bash automation scripting, Git/GitHub & REST API interaction, and a career portfolio with a GitHub Pages website.

---

## Repository Structure

```text
DeveloperPortfolio/
├── Linux/                      # Q1 — CO1 | System profile and Linux command outputs (25 Marks)
│   ├── system_profile.md
│   └── commands_output.txt
├── ShellScripts/               # Q2 — CO2 | Bash automation scripts (25 Marks)
│   ├── sysinfo.sh
│   ├── sysinfo_output.txt
│   └── backup.sh
├── API/                        # Q3 — CO3 | API response JSON and Python script (25 Marks)
│   ├── github_profile.json
│   ├── sample_posts.json
│   ├── api_summary.md
│   └── fetch_api.py
├── Portfolio/                  # Q4 — CO4 | Resume PDF & learning roadmap (25 Marks)
│   ├── resume.pdf
│   ├── resume.html
│   └── learning_roadmap.md
├── Screenshots/                # Supporting screenshots for all sections
│   ├── linux_terminal.png
│   ├── backup_demo.png
│   ├── github_profile.png
│   └── linkedin_profile.png
├── .gitignore
├── index.html                  # GitHub Pages portfolio website
└── README.md
```

---

## Capstone Sections

### 1. Linux Commands & System Documentation (`Linux/`)
* **`Linux/system_profile.md`**: Two-column hardware specification table (`lscpu`, `free -h`, `lsblk`, `uname -a`) and manual step-by-step binary conversions (`75` to `1001011`, `110101` to `53`) with transistor binary explanation.
* **`Linux/commands_output.txt`**: Captured outputs from `ls -la ~`, `ps aux | head -10`, `df -h`, and `free -h`.
* ![Linux Terminal](Screenshots/linux_terminal.png)

### 2. Shell Scripting & Automation (`ShellScripts/`)
* **`ShellScripts/sysinfo.sh`**: Prints student header with `date`, CPU model/cores, total/used memory via `free -h` and `awk`, top 3 CPU processes via `ps`, `sort`, `head`, and footer `Report generated successfully.`.
* **`ShellScripts/sysinfo_output.txt`**: Captured output from running `./ShellScripts/sysinfo.sh`.
* **`ShellScripts/backup.sh`**: Validates argument and directory existence, creates `~/DeveloperPortfolio_Backups/backup_YYYY-MM-DD_HH-MM-SS.tar.gz`, prints archive name/size, and logs to `~/DeveloperPortfolio_Backups/backup.log`.
* ![Backup Demo](Screenshots/backup_demo.png)

### 3. GitHub Repository Quality & API Interaction (`API/`)
* **Git History**: Conventional Commits (`chore:`, `docs:`, `feat:`) with `.gitignore` covering `__pycache__/`, `*.pyc`, `.env`, and `.DS_Store`.
* **`API/github_profile.json`**: Live GitHub API response fetched from `https://api.github.com/users/animayroy2007off`.
* **`API/sample_posts.json`**: 100 public posts fetched from `https://jsonplaceholder.typicode.com/posts`.
* **`API/api_summary.md`**: REST API overview, HTTP status codes (`200` and `404`), and breakdown of the `jq` filter `{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}`.
* **`API/fetch_api.py`**: Python script using `requests` to fetch and verify both endpoints.

### 4. Developer Portfolio & Career Roadmap (`Portfolio/` & `index.html`)
* **`Portfolio/resume.pdf`**: One-page technical resume with education, technical skills, LinkedIn/GitHub URLs, and `DeveloperPortfolio` project entry.
* **`Portfolio/learning_roadmap.md`**: Semester-wise roadmap covering Semester 1, Semester 2 (Data Structures, Databases, Web basics), Semester 3+ specialisation track, and target certification.
* **GitHub & LinkedIn Profiles**:
  | GitHub Profile | LinkedIn Profile |
  | :---: | :---: |
  | ![GitHub Profile](Screenshots/github_profile.png) | ![LinkedIn Profile](Screenshots/linkedin_profile.png) |
* **GitHub Pages Website (`index.html`)**: Live at [https://animayroy2007off.github.io/DeveloperPortfolio/](https://animayroy2007off.github.io/DeveloperPortfolio/).
