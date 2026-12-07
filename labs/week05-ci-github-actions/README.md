# Week 5: CI بـ GitHub Actions

## الأهداف
- workflow بيشغّل lint و tests على كل push و pull request.
- تقرا logs الـ workflow وتصلّح الفشل.
- تربط الـ CI بـ branch protection.

## ليه؟
الـ CI بيمنع إن كود بايظ يدخل `main`. وبيعتمد على الـ exit codes اللي اتعلمتها في Week 3 و 4.

## الخطوات
الـ workflows لازم تبقى في `.github/workflows/` في **أول الـ repo**، مش جوه `labs`.
```bash
cd "$LAB_ROOT"
mkdir -p .github/workflows
cp labs/week05-ci-github-actions/starter/ci.yml .github/workflows/ci.yml
mkdir -p app && cp work/week03/validator.py work/week03/test_validator.py work/week03/inventory.csv app/ 2>/dev/null || cp labs/week03-python/starter/* app/
```
1. اقرا `ci.yml` وافهم كل سطر (الشرح جوه الملف).
2. ```bash
   git add .github/workflows/ci.yml app && git commit -m "ci: add lint and test workflow" && git push
   ```
3. افتح تبويب **Actions** في الـ repo، أو اكتب:
   ```bash
   gh run list --limit 3
   gh run watch          # تابع آخر run
   ```
4. **اكسر الـ CI عن قصد:** غيّر test لقيمة غلط واعمل push، وشوف الـ run بيفشل، وبعدين صلّحه.
5. (الـ repo public) فعّل branch protection على `main` وخلّي الـ status check بتاع `test` مطلوب.
6. `lab check 05`

## Missions
1. ضيف job تاني اسمه `shellcheck` بيعمل lint لـ `bin/lab`.
   <details><summary>Hint</summary><code>shellcheck</code> موجود على <code>ubuntu-latest</code> runners؟ لو مش متأكد، سطّبه بـ <code>sudo apt-get install -y shellcheck</code> في step.</details>
2. خلّي الـ workflow يشتغل على `pull_request` كمان.

## Ticket: الـ workflow مابيشتغلش خالص
عملت push وتبويب Actions فاضي.
<details><summary>الـ root cause الأرجح</summary>الملف مش في <code>.github/workflows/</code> في أول الـ repo، أو امتداده مش <code>.yml</code>/<code>.yaml</code>، أو فيه YAML غلط. اعمل <code>yamllint .github/workflows/ci.yml</code>.</details>

## المصادر
- [GitHub Actions: Building and testing Python](https://docs.github.com/en/actions/tutorials/build-and-test-code/python) · [Workflow syntax](https://docs.github.com/en/actions/reference/workflows-and-actions/workflow-syntax) · [About protected branches](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-protected-branches/about-protected-branches)
