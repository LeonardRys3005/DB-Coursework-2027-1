# Delivery checklist (delete before the final PR if you prefer)

## Git steps
```bash
# 1. Fork gabrielhuav/DB-Coursework-2027-1 on GitHub, then:
git clone https://github.com/<your-user>/DB-Coursework-2027-1.git
cd DB-Coursework-2027-1
git remote add upstream https://github.com/gabrielhuav/DB-Coursework-2027-1.git
git fetch upstream && git checkout -b entrega-GRUPO-EQUIPO upstream/main

# 2. Copy this folder in, replace GRUPO/EQUIPO with your real names, fill every TODO
git add proyectos/GRUPO/EQUIPO .gitignore    # each member commits their own part
git commit -m "docs: add own project evidence"
git push -u origin entrega-GRUPO-EQUIPO

# 3. Open ONE Pull Request: your branch -> main of gabrielhuav/DB-Coursework-2027-1
```

## Before opening the PR
- [ ] `grep -rn TODO proyectos/GRUPO/EQUIPO` returns nothing
- [ ] No passwords, tokens, connection strings or personal data in files or screenshots
- [ ] Each screenshot has a caption saying what it proves
- [ ] Every code/SQL link points to a commit or tag, not to a moving branch
- [ ] Video is viewable by anyone with the link; timestamps are in the README
- [ ] PR title and description are in English; "Files changed" reviewed

## After
- [ ] Every member pasted the PR URL in their own Classroom submission
- [ ] PR shows Merged
- [ ] From `main`: both sheets, the three partial links and the videos open
