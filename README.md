# Beginner Developer Ecosystem Portfolio (`DeveloperPortfolio`)

**Name:** Mahak Bisht  
**Roll Number:** 2601010222  
**University:** K.R. Mangalam University (School of Engineering and Technology)  
**Course:** CS Fundamentals & Career Pathways Lab (CSE103)  
**GitHub Profile:** [https://github.com/MahakBisht2408](https://github.com/MahakBisht2408)  
**Repository:** [https://github.com/MahakBisht2408/DeveloperPortfolio](https://github.com/MahakBisht2408/DeveloperPortfolio)  
**Live GitHub Pages Site:** [https://mahakbisht2408.github.io/DeveloperPortfolio](https://mahakbisht2408.github.io/DeveloperPortfolio)  
**LinkedIn Profile:** [https://www.linkedin.com/in/mahak-bisht-842229398/](https://www.linkedin.com/in/mahak-bisht-842229398/)  

---

## Project Structure

```text
DeveloperPortfolio/
├── Linux/                      # Q1 (CO1): System profile, binary conversion & terminal outputs
│   ├── system_profile.md
│   └── commands_output.txt
├── ShellScripts/               # Q2 (CO2): Executable Bash automation scripts & logs
│   ├── sysinfo.sh
│   ├── sysinfo_output.txt
│   ├── backup.sh
│   └── backup_output.txt
├── API/                        # Q3 (CO3): REST API responses, Python client & jq summary
│   ├── fetch_api.py
│   ├── github_profile.json
│   ├── sample_posts.json
│   ├── response.json
│   ├── api_output.txt
│   └── api_summary.md
├── Portfolio/                  # Q4 (CO4): Technical resume, roadmap, progress tracker & LinkedIn
│   ├── resume.pdf
│   ├── resume.md
│   ├── learning_roadmap.md
│   ├── PROGRESS.md
│   └── linkedin_profile.png
├── Screenshots/                # Supporting screenshots for all sections (CO1–CO4)
│   ├── q1_linux_terminal.png
│   ├── backup_demo.png
│   ├── q2_shellscripts_terminal.png
│   ├── q3_api_terminal.png
│   ├── github_profile.png
│   ├── github_repo.png
│   ├── github_pages_live.png
│   └── linkedin_profile.png
├── index.html                  # Q4 (CO4) Part D: GitHub Pages Portfolio Website
├── .gitignore
└── README.md
```

---

## Course Outcome (CO1–CO4) Mapping & Deliverables

### Question 1 — Linux Commands & System Documentation (`Linux/`, CO1)
- [`Linux/system_profile.md`](Linux/system_profile.md): Hardware & OS specification table captured on macOS (`Apple M4`, 10 cores, 16 GB RAM, 245.1 GB APFS SSD, `macOS 15.6 / Darwin 24.6.0`), plus step-by-step manual binary conversions (`75₁₀ → 1001011₂` and `110101₂ → 53₁₀`).
- [`Linux/commands_output.txt`](Linux/commands_output.txt): Authentic terminal outputs for `uname -a`, `sw_vers`, `whoami`, `pwd`, `ls -la ~`, `ps aux | head -10`, `df -h`, `vm_stat`, `sysctl`, and `diskutil info /`.

### Question 2 — Shell Scripting & Automation (`ShellScripts/`, CO2)
- [`ShellScripts/sysinfo.sh`](ShellScripts/sysinfo.sh): Executable Bash script printing student header, CPU model/cores, total/used RAM via `awk`, and top 3 CPU-consuming processes, with output saved to [`ShellScripts/sysinfo_output.txt`](ShellScripts/sysinfo_output.txt).
- [`ShellScripts/backup.sh`](ShellScripts/backup.sh): Executable Bash script validating folder arguments, compressing the target directory into `~/DeveloperPortfolio_Backups/backup_YYYY-MM-DD_HH-MM-SS.tar.gz`, reporting archive size, and logging every run to `~/DeveloperPortfolio_Backups/backup.log`.

### Question 3 — GitHub Repository & API Interaction (`API/`, CO3)
- **Git & Repository Hygiene:** Public repository with `.gitignore` (covering `__pycache__/`, `pycache/`, `*.pyc`, `.env`, `.DS_Store`) and modular Conventional Commits (`chore:`, `feat:`, `test:`, `data:`, `docs:`).
- [`API/github_profile.json`](API/github_profile.json) & [`API/sample_posts.json`](API/sample_posts.json): Live REST responses fetched via `curl` and parsed with `jq`.
- [`API/fetch_api.py`](API/fetch_api.py): Zero-dependency Python 3 script using `urllib.request` and `json` to query both APIs, print a console summary, and write [`API/response.json`](API/response.json).
- [`API/api_summary.md`](API/api_summary.md): Explanation of REST APIs, observed HTTP `200` and `404` status codes, and `jq` filter breakdown.

### Question 4 — Developer Portfolio & Career Roadmap (`Portfolio/` & `index.html`, CO4)
- [`Portfolio/resume.pdf`](Portfolio/resume.pdf): One-page technical resume PDF integrating `my_resume_v1.pdf` (`cse103-lab-LAB3`, `Web-dev-assignment-1/3/4`) alongside `DeveloperPortfolio`, GitHub, and LinkedIn links.
- [`Portfolio/learning_roadmap.md`](Portfolio/learning_roadmap.md): Personalised 6-semester roadmap (Semesters 1–6, Track A: Software / Full-Stack Development, and the *Bus Buddy* Figma campus shuttle project).
- [`Portfolio/PROGRESS.md`](Portfolio/PROGRESS.md): Coding platform tracker linking HackerRank (`h2601010222`), LeetCode (`mahakbisht2408`), and freeCodeCamp (`Responsive Web Design`).
- [`index.html`](index.html): Responsive portfolio website deployed via GitHub Pages at [https://mahakbisht2408.github.io/DeveloperPortfolio](https://mahakbisht2408.github.io/DeveloperPortfolio).

---

## How to Run the Scripts

```bash
# Make scripts executable (already set in Git)
chmod +x ShellScripts/sysinfo.sh ShellScripts/backup.sh

# Q2A: Generate System Information Report
./ShellScripts/sysinfo.sh

# Q2B: Create Timestamped Backup Archive
./ShellScripts/backup.sh /Users/mahakbisht/.gemini/antigravity/scratch/DeveloperPortfolio

# Q3: Fetch Live GitHub & JSONPlaceholder API Data
python3 API/fetch_api.py

# Q3: Inspect GitHub profile fields with jq
cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
```

---

## Verification Screenshots

### Q1 — Linux / macOS System Diagnostics
![Q1 Linux Terminal Output](Screenshots/q1_linux_terminal.png)

### Q2 — Shell Script Backup Demo (`backup.sh`)
![Q2 Backup Script Demo](Screenshots/backup_demo.png)

### Q2 — Combined Shell Scripts Execution (`sysinfo.sh` & `backup.sh`)
![Q2 Shell Scripts Terminal Output](Screenshots/q2_shellscripts_terminal.png)

### Q3 — REST API (`curl`, `jq`, `fetch_api.py`) & Git Commit History
![Q3 API Terminal Output](Screenshots/q3_api_terminal.png)

### Q4 — GitHub Profile (with Pinned `DeveloperPortfolio`)
![GitHub Profile Screenshot](Screenshots/github_profile.png)

### Q4 — LinkedIn Profile
![LinkedIn Profile Screenshot](Screenshots/linkedin_profile.png)

### Q4 — Live GitHub Repository & GitHub Pages Site
![GitHub Repository Screenshot](Screenshots/github_repo.png)

![GitHub Pages Live Portfolio](Screenshots/github_pages_live.png)
