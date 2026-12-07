# Week 0: تجهيز المعمل (Codespaces)

## الأهداف
- تفتح المعمل على GitHub Codespaces، وتعرف إيه اللي متسطب فيه.
- تفهم الفرق بين المعمل ده والـ VM بتاعتك (Ubuntu Server 26.04.1).
- تعرف توقف الـ codespace عشان ماتصرفش ساعاتك.

## ليه؟
Codespaces بيديك Linux حقيقي في المتصفح، فيه Docker و Kubernetes (minikube) و Terraform و Ansible. كل أمر هنا بيتنفذ بجد، ومفيش outputs متحضّرة.

## المعمل ده مش زي الـ VM بالظبط
| | الـ VM بتاعتك | Codespaces |
|---|---|---|
| النظام | Ubuntu Server 26.04.1 LTS | Ubuntu 24.04 جوه container |
| `sudo` | sudo-rs | sudo العادي |
| systemd و journald | شغالين | مش شغالين جوه الـ container |
| الـ disks | تقدر تجرّب | لأ |
| Docker و Kubernetes | لازم تسطبهم | جاهزين |

عشان كده Week 4 (systemd و journald و disks) بيتعمل على الـ VM، والباقي على أي واحد فيهم.

## الخطوات
1. افتح terminal في الـ codespace: **Terminal → New Terminal**.
2. شوف الأدوات:
   ```bash
   lab doctor
   ```
   المفروض تشوف ✔ جنب كل أداة، و `Docker daemon شغال`. لو Docker لسه مش شغال، استنى دقيقة وجرّب تاني.
3. شوف الأسابيع:
   ```bash
   lab list
   ```
4. جهّز مكان شغل الأسبوع ده:
   ```bash
   lab open 00
   cd "$LAB_ROOT/work/week00"
   ```
5. اعمل ملف بسيط يثبت إنك بدأت:
   ```bash
   echo "started: $(date +%F)" > started.txt
   ```
6. شغّل الـ check:
   ```bash
   lab check 00
   ```

## إزاي توقف الـ codespace
- من VS Code: Command Palette (<kbd>Ctrl</kbd>+<kbd>Shift</kbd>+<kbd>P</kbd>)، وبعدين **Codespaces: Stop Current Codespace**.
- أو من https://github.com/codespaces، وبعدين **…** جنب الـ codespace، وبعدين **Stop codespace**.
- ساعات الاستخدام بتتحسب وهو شغال بس. ولو سبته، بيتوقف لوحده بعد فترة من غير نشاط (افتراضياً 30 دقيقة)، وتقدر تقلّلها من الـ settings بتاعتك.

## المصادر
- GitHub Docs: [What are GitHub Codespaces?](https://docs.github.com/en/codespaces/about-codespaces/what-are-codespaces)
- GitHub Docs: [Understanding the codespace lifecycle](https://docs.github.com/codespaces/about-codespaces/understanding-the-codespace-lifecycle)
- GitHub Docs: [Setting your timeout period](https://docs.github.com/en/codespaces/setting-your-user-preferences/setting-your-timeout-period-for-github-codespaces)
