# Week 13: CI/CD كامل: build و test و push و deploy

## الأهداف
- pipeline بيعمل test، وبعدين يبني الـ image، وبعدين يرفعها على GitHub Container Registry (ghcr.io).
- tag مربوط بالـ commit (مش `latest` بس).
- deploy للـ image الجديدة على Kubernetes، والرجوع لو حاجة باظت.

## الخطوات
1. انسخ الـ workflow لأول الـ repo:
   ```bash
   cd "$LAB_ROOT"
   mkdir -p .github/workflows app-docker
   cp labs/week06-docker/starter/{app.py,Dockerfile} app-docker/
   cp labs/week13-cicd/starter/cd.yml .github/workflows/cd.yml
   git add .github/workflows/cd.yml app-docker && git commit -m "ci: build and push image to ghcr" && git push
   ```
2. تابع: `gh run watch`
3. الـ image هتظهر في **Packages** في الـ profile بتاعك. علشان minikube ينزّلها من غير login، خلّي الـ package **Public** من الـ package settings، أو استخدم `imagePullSecret`.
4. **Deploy:**
   ```bash
   IMG="ghcr.io/$(gh api user -q .login | tr 'A-Z' 'a-z')/$(basename "$LAB_ROOT" | tr 'A-Z' 'a-z')-api:sha-$(git rev-parse --short=7 HEAD)"
   echo "$IMG"
   kubectl set image deploy/netinv-api api="$IMG"
   kubectl rollout status deploy/netinv-api
   kubectl get deploy netinv-api -o jsonpath='{.spec.template.spec.containers[0].image}'; echo
   ```
   لو شكل الـ tag مختلف، خد الاسم الصح من صفحة الـ package.
5. `lab check 13`

## ليه التصميم ده؟
- الـ `test` job لازم ينجح قبل الـ `build` (`needs: test`). مفيش image من كود فشل.
- الـ actions الخاصة بـ Docker متثبتة على commit SHA زي مثال GitHub docs، فمحدش يقدر يغيّر الكود اللي بتشغّله تحت نفس الاسم.
- `permissions` أقل حاجة ممكنة: `packages: write` للـ push بس.

## Missions
1. ضيف step بيعمل scan للـ image قبل الـ push. ابحث في docs بتاعة Trivy أو Docker Scout، واختار واحد، ووثّق ليه اخترته.
2. خلّي الـ deploy أوتوماتيك على environment اسمه `staging`. هتحتاج cluster يوصله الـ runner، فاكتب خطة بس من غير تنفيذ.

## المصادر
- [Publishing Docker images with GitHub Actions](https://docs.github.com/en/packages/managing-github-packages-using-github-actions-workflows/publishing-and-installing-a-package-with-github-actions) · [Working with the Container registry](https://docs.github.com/en/packages/working-with-a-github-packages-registry/working-with-the-container-registry) · [kubectl rollout](https://kubernetes.io/docs/reference/kubectl/generated/kubectl_rollout/)
