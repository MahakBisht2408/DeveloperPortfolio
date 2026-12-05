# DeveloperPortfolio — CSE103 Capstone Project

**Beginner Developer Ecosystem Portfolio** built by **Mahak Bisht** (Roll No: `2601010222`), B.Tech Computer Science & Engineering (Batch 2026–2030), K.R. Mangalam University, Gurugram.

- **GitHub Profile:** https://github.com/MahakBisht2408
- **Capstone Repository:** https://github.com/MahakBisht2408/DeveloperPortfolio
- **Live GitHub Pages Site:** https://mahakbisht2408.github.io/DeveloperPortfolio/
- **LinkedIn Profile:** https://www.linkedin.com/in/mahak-bisht-842229398

---

## Repository Structure

```text
DeveloperPortfolio/
├── Linux/
│   ├── system_profile.md        # Q1 (CO1): MacBook Air M4 specs & binary conversions
│   └── commands_output.txt      # Q1 (CO1): Captured ls, ps, df, and vm_stat outputs
├── ShellScripts/
│   ├── sysinfo.sh               # Q2 (CO2): Cross-platform macOS/Linux system report script
│   ├── sysinfo_output.txt       # Q2 (CO2): Saved execution output of sysinfo.sh
│   └── backup.sh                # Q2 (CO2): Timestamped .tar.gz archive & backup.log script
├── API/
│   ├── github_profile.json      # Q3 (CO3): Live GitHub API JSON for MahakBisht2408
│   ├── sample_posts.json        # Q3 (CO3): JSONPlaceholder posts dataset
│   ├── fetch_api.py             # Q3 (CO3): Python REST API fetcher script
│   └── api_summary.md           # Q3 (CO3): HTTP status code verification & jq analysis
├── Portfolio/
│   ├── Resume_Mahak_Bisht.pdf   # Q4 (CO4): One-page ATS-friendly technical resume
│   └── Learning_Roadmap.md      # Q4 (CO4): 6-semester CS career & specialization roadmap
├── Screenshots/
│   ├── backup_demo.png          # Terminal proof of backup.sh usage & execution
│   ├── github_profile.png       # GitHub profile with pinned repositories
│   └── linkedin_profile.png     # LinkedIn profile verification screenshot
├── index.html                   # Q4 (CO4): Live portfolio site hosted on GitHub Pages
└── README.md                    # Complete project documentation
```

---

## Section-by-Section Summary (Q1 – Q4)

### Question 1: Linux Commands & System Documentation (`Linux/` — CO1)
- Documented actual Apple MacBook Air (`Apple M4`, `10` CPU cores, `16 GB` RAM, `ARM64`, `245.1 GB` SSD, `macOS 15.6` / `Darwin 24.6.0`) specifications in [`Linux/system_profile.md`](Linux/system_profile.md).
- Worked through binary conversions (`75₁₀ = 1001011₂` via repeated division by 2 and `110101₂ = 53₁₀` via positional weights) and why digital computers rely on binary voltage states.
- Captured real outputs of `ls -la ~`, `ps aux | head -10`, `df -h`, and `vm_stat` in [`Linux/commands_output.txt`](Linux/commands_output.txt).

### Question 2: Shell Scripting & Automation (`ShellScripts/` — CO2)
- [`ShellScripts/sysinfo.sh`](ShellScripts/sysinfo.sh): Cross-platform Bash script reporting student metadata, date, CPU model/cores, total & estimated used memory, and top 3 CPU-consuming processes, with live output stored in [`ShellScripts/sysinfo_output.txt`](ShellScripts/sysinfo_output.txt).
- [`ShellScripts/backup.sh`](ShellScripts/backup.sh): Validates arguments (`Usage: ./backup.sh <folder>`), archives the target directory into `~/DeveloperPortfolio_Backups/backup_YYYY-MM-DD_HH-MM-SS.tar.gz`, prints archive size, and appends `SUCCESS` logs to `~/DeveloperPortfolio_Backups/backup.log`.

```bash
chmod +x ShellScripts/sysinfo.sh ShellScripts/backup.sh
./ShellScripts/sysinfo.sh > ShellScripts/sysinfo_output.txt
./ShellScripts/backup.sh /path/to/DeveloperPortfolio
```

### Question 3: GitHub Repository & API Interaction (`API/` — CO3)
- Configured `.gitignore` (`__pycache__/`, `*.pyc`, `.env`, `.DS_Store`) and maintained modular Conventional Commits (`feat:`, `docs:`, `chore:`) on `main`.
- [`API/fetch_api.py`](API/fetch_api.py) fetches live JSON from `https://api.github.com/users/MahakBisht2408` and `https://jsonplaceholder.typicode.com/posts`, writing [`API/github_profile.json`](API/github_profile.json) and [`API/sample_posts.json`](API/sample_posts.json).
- Verified HTTP status codes (`200 OK` on valid endpoints, `404 Not Found` on a nonexistent user) and `jq` extraction in [`API/api_summary.md`](API/api_summary.md):

```bash
python3 API/fetch_api.py
cat API/github_profile.json | jq '{name: .name, repos: .public_repos, followers: .followers, joined: .created_at}'
```

### Question 4: Developer Portfolio, Career Roadmap & GitHub Pages (`Portfolio/`, `index.html` — CO4)
- **ATS Resume:** [`Portfolio/Resume_Mahak_Bisht.pdf`](Portfolio/Resume_Mahak_Bisht.pdf) — one-page technical resume incorporating coursework, skills, projects (`DeveloperPortfolio`, `cse103-lab-LAB3`, `Web-dev-assignment-4`, `Web-dev-assignment-1`, `Web-Dev-Assignment-3`), and *BusBuddy* Figma prototype.
- **Learning Roadmap:** [`Portfolio/Learning_Roadmap.md`](Portfolio/Learning_Roadmap.md) — structured 6-semester plan covering Semester 1 foundations, Semester 2 core CS, Semester 3+ specialization (Track A — Software / Full-Stack Development), and internships.
- **Portfolio Site:** [`index.html`](index.html) published live on GitHub Pages at https://mahakbisht2408.github.io/DeveloperPortfolio/.
- **Professional Developer Profiles (Question 4.1 Verified):**
  - **GitHub Profile (`https://github.com/MahakBisht2408`):** 7/7 quality checklist verified (profile photo, university & bio, location `Gurugram,Haryana,India`, public profile README with About Me / Technical Skills / Featured Projects, and `cse103-lab-LAB3` linked).
  - **LinkedIn Profile (`https://www.linkedin.com/in/mahak-bisht-842229398`):** Verified with profile photo, headline (`B.Tech CSE Student | Python | Linux | Git | Aspiring Developer | KR Mangalam University`), About summary, Education (`K.R. Mangalam University — Bachelor of Technology, Computer Science, Aug 2026 – Present`), Featured Project (`CSE103 Lab — LAB 3: Git Collaboration & API Automation`), and Skills (`Python, Linux, Git, GitHub, Shell Scripting, and Problem Solving`).

---

## Verification Screenshots

### Backup Automation Terminal Proof (`backup.sh`)
![Backup Automation Demo](Screenshots/backup_demo.png)

### GitHub Profile
![GitHub Profile](Screenshots/github_profile.png)

### LinkedIn Profile
![LinkedIn Profile](Screenshots/linkedin_profile.png)
