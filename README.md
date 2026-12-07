# DevOps Lab: معمل الـ 16 أسبوع

معمل حقيقي على **GitHub Codespaces**، ومعاه **صفحة محاكي** على GitHub Pages للتدريب على كتابة الأوامر من الموبايل.

| | Codespaces (المعمل الحقيقي) | صفحة المحاكي (GitHub Pages) |
|---|---|---|
| بينفّذ أوامر بجد؟ | ✅ Linux و Docker و Kubernetes و Terraform و Ansible | ❌ محاكي: filesystem وهمي، و Docker و kubectl بيتشرحوا بس |
| محتاج إيه؟ | متصفح على كمبيوتر (ومن الموبايل يفتح بس الكتابة متعبة) | أي متصفح، حتى الآيفون |
| التكلفة | من ساعات Codespaces المجانية | مجاني |

---

## 1) ارفع المعمل على GitHub
**من الـ VM أو أي جهاز عليه git** (ده تطبيق على Week 2):
```bash
unzip devops-lab.zip && cd devops-lab
git init -b main
git add . && git commit -m "chore: initial DevOps lab"
gh repo create devops-lab --public --source=. --push
# أو: اعمل repo فاضي على github.com، وبعدين:
# git remote add origin git@github.com:USER/devops-lab.git && git push -u origin main
```
خليه **public** عشان صفحة المحاكي تشتغل على GitHub Pages المجاني. ومفيش أي secrets في الـ repo.

## 2) افتح المعمل الحقيقي (Codespaces)
1. في صفحة الـ repo: **Code ← Codespaces ← Create codespace on main**.
2. أول مرة بياخد دقايق لحد ما يبني البيئة (`.devcontainer/`).
3. افتح terminal جديد واكتب:
   ```bash
   lab doctor     # الأدوات متسطبة؟
   lab list       # الأسابيع
   lab open 00    # ابدأ
   ```
4. **لما تخلص، اعمل Stop للـ codespace.** الساعات بتتحسب وهو شغال بس، وبيتوقف لوحده بعد فترة من غير نشاط (افتراضياً 30 دقيقة).

## 3) شغّل صفحة المحاكي (GitHub Pages)
**Settings ← Pages ← Build and deployment ← Source: Deploy from a branch ← main ← /docs ← Save**.
بعد دقيقة أو اتنين، الصفحة هتبقى على `https://USER.github.io/devops-lab/`. وتقدر كمان تفتح `docs/index.html` من غير نت.

## الأسابيع
| # | الموضوع | فين؟ |
|---|---|---|
| 00 | تجهيز المعمل | Codespaces |
| 01 | Linux و SSH | Codespaces أو VM |
| 02 | Git و GitHub | Codespaces أو VM |
| 03 | Python للـ automation | Codespaces أو VM |
| 04 | Bash و Linux أعمق (systemd و journald و disks) | Bash: Codespaces · systemd و disks: **VM بس** |
| 05 | CI بـ GitHub Actions | Codespaces و GitHub |
| 06 | Docker | Codespaces |
| 07 | Docker Compose و registries | Codespaces |
| 08 | AWS | **AWS CloudShell** (حساب AWS حقيقي) |
| 09 | Terraform | Codespaces |
| 10 | Ansible | Codespaces |
| 11 | Kubernetes basics | Codespaces (minikube) |
| 12 | K8s networking و Ingress و Gateway API و Helm | Codespaces (minikube) |
| 13 | CI/CD كامل لـ ghcr.io و Kubernetes | Codespaces و GitHub |
| 14 | Observability: Prometheus و Grafana | Codespaces |
| 15 | مشروع الـ portfolio | repo جديد |
| 16 | CV و interview | أي مكان |

كل أسبوع فيه `README.md` (أهداف وخطوات و missions و ticket ومصادر رسمية)، و `check.sh` بيتأكد من شغلك الحقيقي: `lab check NN`.

## فروق لازم تعرفها
- **المعمل Ubuntu 24.04 جوه container، والـ VM بتاعتك Ubuntu Server 26.04.1.** على الـ VM، `sudo` بقى sudo-rs، و`ls` و`cat` بقوا rust-coreutils. الاستخدام اليومي واحد.
- **systemd مش شغال جوه الـ container**، عشان كده جزء systemd و journald و disks في Week 4 بيتعمل على الـ VM.
- **أمان:** مفيش passwords أو tokens أو keys في الـ repo. للـ AWS استخدم CloudShell أو Codespaces secrets. والـ passwords اللي في الأمثلة وهمية.

## المصادر
- [GitHub Codespaces](https://docs.github.com/en/codespaces/about-codespaces/what-are-codespaces) · [Codespace lifecycle](https://docs.github.com/codespaces/about-codespaces/understanding-the-codespace-lifecycle) · [Dev Container features](https://containers.dev/features) · [Configuring a publishing source for GitHub Pages](https://docs.github.com/en/pages/getting-started-with-github-pages/configuring-a-publishing-source-for-your-github-pages-site)
