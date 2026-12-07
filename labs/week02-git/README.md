# Week 2: Git و GitHub

## الأهداف
- staging و commits، والـ branches، وحل الـ conflicts.
- `.gitignore`، وإزاي تتعامل مع secret اتعمله commit.
- PR workflow و tags.

## الخطوات
الـ codespace متوصل بـ GitHub بالفعل. اعمل repo تدريب منفصل جوه `work`:
```bash
lab open 02 && cd "$LAB_ROOT/work/week02"
git init -b main netinv && cd netinv
git config user.name  >/dev/null || git config --global user.name "Your Name"
echo "# netinv" > README.md && git add README.md && git commit -m "docs: add README"
```
1. **branch و merge:**
   ```bash
   git switch -c feature/site
   echo "vlan: 10" > site.yaml && git add site.yaml && git commit -m "feat: add site config"
   git switch main && git merge feature/site
   ```
2. **conflict عن قصد:**
   ```bash
   git switch -c feature/vlan20 && sed -i 's/10/20/' site.yaml && git commit -am "feat: vlan 20"
   git switch main && sed -i 's/10/30/' site.yaml && git commit -am "feat: vlan 30"
   git merge feature/vlan20        # CONFLICT
   ```
   عدّل `site.yaml` لسطر واحد، وامسح العلامات، وبعدين `git add site.yaml && git commit --no-edit`.
3. **gitignore و secret:**
   ```bash
   printf '%s\n' .env .venv/ __pycache__/ > .gitignore
   echo "LAB_PASS=changeme" > .env.example
   git add .gitignore .env.example && git commit -m "chore: gitignore and env example"
   ```
4. **tag:**
   ```bash
   git tag -a v0.1.0 -m "first version"
   ```
5. **PR حقيقي (اختياري):** اعمل repo فاضي اسمه `netinv` على GitHub، وبعدين:
   ```bash
   gh repo create netinv --private --source=. --push    # أو اعمل remote و push بإيدك
   git switch -c feat/usage && echo "Usage: ..." >> README.md && git commit -am "docs: usage"
   git push -u origin feat/usage && gh pr create --fill
   ```
6. `lab check 02`

## Ticket: git push اترفض
```text
 ! [rejected]        main -> main (fetch first)
hint: Updates were rejected because the remote contains work that you do not have locally.
```
(مثال، والنص ممكن يختلف حسب نسخة Git.)
<details><summary>الـ root cause والحل</summary>الـ remote فيه commits مش عندك. اعمل <code>git fetch</code>، وبعدين <code>git pull</code> (merge أو rebase لشغلك اللي لسه ماترفعش)، وبعدين test، وبعدين push. وماتستخدمش <code>--force</code> على branch مشترك.</details>

## المصادر
- [Pro Git](https://git-scm.com/book/en/v2) · [gitignore](https://git-scm.com/docs/gitignore) · [About pull requests](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/about-pull-requests) · [Removing sensitive data](https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/removing-sensitive-data-from-a-repository)
