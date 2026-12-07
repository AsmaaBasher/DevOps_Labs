# Week 1: Linux و SSH

> الشرح الكامل لكل درس في الـ PDF وصفحة الـ HTML (Weeks 0–3). هنا التطبيق العملي على المعمل.

## الأهداف
- تتحرك في الـ filesystem، وتعمل ملفات وتنقلها وتمسحها.
- تقرا الـ logs وتفلترها بـ `grep` والـ pipes.
- تسطّب packages، وتظبط الـ PATH، وتعمل SSH key.

## الخطوات
```bash
lab open 01 && cd "$LAB_ROOT/work/week01"
```
1. **filesystem:**
   ```bash
   mkdir -p configs && touch configs/r1.cfg configs/r2.cfg
   cp -r configs configs.bak && ls -la
   ```
2. **logs:** اعمل `app.log` وفلتره:
   ```bash
   printf '%s\n' "INFO app started" "WARN disk 81% used" "ERROR db connection refused" "INFO request ok" "error retry 1 failed" > app.log
   grep -in error app.log            # المفروض السطر 3 و 5
   grep -ic error app.log > errors.count   # المفروض الملف فيه 2
   ```
3. **apt:**
   ```bash
   sudo apt-get update && sudo apt-get install -y tree
   tree .
   ```
4. **PATH:** اعمل أمر بتاعك:
   ```bash
   mkdir -p ~/bin
   printf '#!/bin/bash\necho hello from my tool\n' > ~/bin/hello && chmod +x ~/bin/hello
   echo 'export PATH="$HOME/bin:$PATH"' >> ~/.bashrc && source ~/.bashrc
   hello
   ```
5. **SSH key:**
   ```bash
   ssh-keygen -t ed25519 -C "lab-key" -f ~/.ssh/id_ed25519 -N ""
   ls -l ~/.ssh
   ```
   `-N ""` معناها من غير passphrase، ودي للمعمل بس. على جهازك الحقيقي حط passphrase.
6. **rsync:**
   ```bash
   rsync -av --dry-run configs/ backup/
   rsync -av configs/ backup/
   ```
7. `lab check 01`

## Missions
1. اطبع آخر سطرين في `app.log` اللي مافيهمش `INFO`.
   <details><summary>Hint 1</summary>محتاج أمرين متوصلين بـ pipe.</details>
   <details><summary>Hint 2</summary><code>grep -v</code> وبعدها <code>tail</code>.</details>
   <details><summary>الحل (بعد ما تحاول)</summary><code>grep -v INFO app.log | tail -n 2</code></details>
2. اعرف أكبر 3 ملفات في `/usr/bin`.
   <details><summary>Hint 1</summary><code>ls</code> عندها option للترتيب بالحجم.</details>
   <details><summary>Hint 2</summary><code>-S</code> للترتيب بالحجم، و <code>head</code>.</details>
   <details><summary>الحل</summary><code>ls -lS /usr/bin | head -n 4</code> (أول سطر هو total)</details>

## ملاحظة عن الفرق مع الـ VM
في الـ codespace، `ls` و `cat` نسخة GNU، لكن على الـ VM (26.04) بقوا rust-coreutils. الاستخدام اليومي واحد.

## المصادر
- [hier(7)](https://man7.org/linux/man-pages/man7/hier.7.html) · [grep(1)](https://man7.org/linux/man-pages/man1/grep.1.html) · [ssh-keygen(1)](https://man.openbsd.org/ssh-keygen) · [rsync(1)](https://download.samba.org/pub/rsync/rsync.1)
