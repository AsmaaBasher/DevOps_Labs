# Week 15: مشروع الـ portfolio (من الأول للآخر)

## الهدف
repo واحد public يوري كل اللي اتعلمته على تطبيق واحد: **netinv-api**.

## المطلوب (Definition of Done)
| الجزء | المكان في الـ repo | اتعلمته في |
|---|---|---|
| تطبيق + tests | `app/` | Week 3 |
| Dockerfile صغير و non-root | `app/Dockerfile` | Week 6 |
| `compose.yaml` للتشغيل المحلي | `compose.yaml` | Week 7 |
| CI: lint و test على كل PR | `.github/workflows/ci.yml` | Week 5 |
| CD: build و push لـ ghcr.io | `.github/workflows/cd.yml` | Week 13 |
| Kubernetes manifests أو Helm chart | `deploy/` | Week 11–12 |
| Terraform (حتى لو local) | `infra/` | Week 9 |
| Ansible playbook | `ansible/` | Week 10 |
| Monitoring | `monitoring/` | Week 14 |
| README فيه diagram وتشغيل في 5 أوامر | `README.md` | كل الأسابيع |

## الخطوات
1. اعمل repo جديد public اسمه `netinv-platform`، وابني فيه الهيكل اللي فوق، وانقل الشغل من `work/`.
2. اكتب README فيه: المشكلة، والـ architecture (diagram بـ Mermaid)، وإزاي تشغّله، وإزاي الـ CI/CD شغال، و"إيه اللي هحسّنه بعدين".
3. **كل حاجة بـ PRs:** branch، وبعدين PR، وبعدين الـ CI أخضر، وبعدين merge. ده بيبان في الـ history، والـ interviewers بيبصوا عليه.
4. انسخ `README-template.md` وابدأ منه.
5. `lab check 15` (اكتب مسار الـ repo المحلي في `work/week15/REPO_PATH`).

## المصادر
- [About READMEs](https://docs.github.com/en/repositories/managing-your-repositorys-settings-and-features/customizing-your-repository/about-readmes) · [Creating Mermaid diagrams](https://docs.github.com/en/get-started/writing-on-github/working-with-advanced-formatting/creating-diagrams)
