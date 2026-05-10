# GitHub Setup Guide

## Purpose

This guide gives Joel a complete GitHub-ready project plan for turning his RTX 3080 troubleshooting process into a professional technical case study. The project is designed for Game QA, technical support, player support, hardware diagnostics, and entry-level IT/QA portfolio use.

## Tools to Use

1. VS Code - primary editor for Markdown files and repository review.
2. Git for Windows - version control and Git Bash support.
3. GitHub account - public portfolio hosting.
4. PowerShell - runs the setup script and Git commands.
5. Optional GitHub Desktop - easier visual Git workflow if command line feels difficult.

## Project Name

rtx-3080-event-153-root-cause-analysis

## What the Project Proves

This project proves that Joel can document technical problems, isolate variables, test hypotheses, read system logs, compare control hardware, communicate with vendors, and produce a professional root cause analysis.

## Final Repository Structure

rtx-3080-event-153-root-cause-analysis/
|-- README.md
|-- setup-repository.ps1
|-- docs/
|   |-- executive-summary.md
|   |-- system-environment.md
|   |-- symptom-profile.md
|   |-- diagnostic-timeline.md
|   |-- test-matrix.md
|   |-- root-cause-analysis.md
|   |-- vendor-correspondence-summary.md
|   |-- lessons-learned.md
|   `-- resume-linkedin-material.md
|-- evidence/
|   |-- event-viewer/README.md
|   |-- gpu-z/README.md
|   |-- occt/README.md
|   |-- memtest86/README.md
|   `-- screenshots/README.md
|-- templates/
|   |-- hardware-troubleshooting-template.md
|   `-- qa-incident-report-template.md
`-- .gitignore

## How to Use the ZIP Package

1. Download and extract the ZIP package.
2. Open the extracted folder in VS Code.
3. Review README.md first.
4. Review every file inside docs/.
5. Add only redacted screenshots or evidence to evidence/.
6. Do not upload raw unredacted logs with personal data.
7. Publish the repository to GitHub.

## PowerShell Setup Method

If starting from scratch instead of using the prebuilt folder, run setup-repository.ps1 in PowerShell. The script creates the complete folder structure and writes the Markdown files.

## PowerShell Commands

Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
.\setup-repository.ps1

# After reviewing files in VS Code:
git init
git add .
git commit -m "Add RTX 3080 root cause analysis case study"
git branch -M main

# Create a new empty GitHub repo first, then run:
git remote add origin https://github.com/YOUR-GITHUB-USERNAME/rtx-3080-event-153-root-cause-analysis.git
git push -u origin main

## VS Code Workflow

1. Install VS Code.
2. Open VS Code.
3. Select File > Open Folder.
4. Choose rtx-3080-event-153-root-cause-analysis.
5. Open README.md.
6. Use Ctrl+Shift+V to preview Markdown.
7. Review each docs file.
8. Save any edits.
9. Use the Source Control tab or PowerShell to commit changes.

## Evidence Rules

Only upload redacted evidence. Remove full names, email addresses, serial numbers, case numbers, IP addresses, Windows usernames, file paths, home directory paths, and any unrelated personal data. Raw .evtx, .nfo, .dmp, and .log files are ignored by .gitignore by default.

## Recommended Evidence to Add

1. Redacted screenshot of Event ID 153.
2. Redacted GPU-Z clock screenshot.
3. Redacted OCCT result screenshot.
4. Redacted MemTest86 pass screenshot.
5. Redacted NVIDIA final response screenshot.
6. Optional summary image showing GTX 960 stability test.

## GitHub Publishing Steps

1. Go to GitHub.com.
2. Create a new repository named rtx-3080-event-153-root-cause-analysis.
3. Do not add a GitHub README because the local project already has one.
4. Copy the remote URL.
5. Run the git remote add origin command.
6. Run git push -u origin main.
7. Open the GitHub repository page and confirm README.md displays correctly.

## Portfolio Placement

This repository should be linked from his main Game QA portfolio. It can be listed as a technical case study under Troubleshooting, Hardware Diagnostics, Root Cause Analysis, or Game QA Support Projects.

## Resume Bullet

Conducted a multi-week root cause analysis of persistent NVIDIA RTX 3080 nvlddmkm Event ID 153 crashes using driver regression testing, BIOS and chipset updates, stress testing, GPU telemetry, and hardware substitution, culminating in vendor-confirmed hardware degradation.

## Final Checklist

1. Repository opens correctly in VS Code.
2. README.md has no typos.
3. docs/ contains all nine case-study files.
4. evidence/ contains only redacted screenshots or summary files.
5. .gitignore is present.
6. Git commit is complete.
7. GitHub repository is public.
8. README renders properly on GitHub.
9. Portfolio link is ready to send to employers.