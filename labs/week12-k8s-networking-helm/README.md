# Week 12: Kubernetes networking و Ingress و Gateway API و Helm

> **مهم (2026):** مشروع **Ingress NGINX**، وهو الـ controller اللي بيستخدمه minikube addon، اتعمل له retire. الصيانة وقفت في مارس 2026، ومفيش security patches بعدها. والبديل اللي Kubernetes بيوصي بيه هو **Gateway API**. إحنا بنستخدم Ingress هنا في lab محلي بس عشان تفهم الفكرة (L7 routing)، لأن المفهوم لسه موجود في Kubernetes وفي clusters كتير. ماتستخدموش في production جديد.

## الأهداف
- أنواع الـ Services: ClusterIP و NodePort و LoadBalancer، والـ DNS جوه الـ cluster.
- Ingress: routing بالـ host والـ path.
- Helm: تحوّل الـ manifests لـ chart بـ values.

## الخطوات
```bash
lab open 12 && cd "$LAB_ROOT/work/week12"
cp "$LAB_ROOT"/labs/week12-k8s-networking-helm/starter/* .
```
1. **DNS جوه الـ cluster** (محتاج deployment الـ Week 11 شغال):
   ```bash
   kubectl run dns-test --rm -it --image=busybox:1.36 --restart=Never -- nslookup netinv-api.default.svc.cluster.local
   ```
2. **Ingress:**
   ```bash
   minikube addons enable ingress
   kubectl get pods -n ingress-nginx          # استنى لحد ما الـ controller يبقى Running
   kubectl apply -f ingress.yaml
   kubectl get ingress
   curl -s --resolve "netinv.local:80:$(minikube ip)" http://netinv.local/health
   ```
   `--resolve` بيعمل نفس شغل `/etc/hosts` لطلب واحد، من غير ما تعدّل حاجة في النظام.
3. **Helm:**
   ```bash
   helm create netinv-chart
   ls netinv-chart netinv-chart/templates
   ```
   عدّل `netinv-chart/values.yaml`:
   - `image.repository: netinv-api`
   - `image.tag: "0.1"`
   - `image.pullPolicy: IfNotPresent`
   - `service.port: 80`

   وفي `templates/deployment.yaml`، خلّي `containerPort` يبقى `8080`، وشيل الـ probes أو غيّر الـ path بتاعها لـ `/health`.
   ```bash
   helm lint netinv-chart
   helm template netinv netinv-chart | less      # شوف الـ YAML النهائي
   helm install netinv netinv-chart
   helm list
   helm upgrade netinv netinv-chart --set replicaCount=2
   helm history netinv
   ```
4. **Gateway API (المفهوم الجديد):** بيقسم الشغل لـ `GatewayClass` و `Gateway` (الـ listener، وده دور الـ platform team) و `HTTPRoute` (الـ routes، وده دور فريق الـ app). اقرا صفحة Gateway API في docs بتاعة Kubernetes، وقارنها بالـ Ingress اللي عملته. تجربته محتاجة controller بيدعمه، زي Envoy Gateway أو Traefik أو NGINX Gateway Fabric. وده Mission 1.
5. `lab check 12`

## Missions
1. اختار implementation واحدة من قايمة Gateway API implementations، وسطّبها على minikube من الـ quickstart الرسمي بتاعها، واعمل `Gateway` و `HTTPRoute` لـ `netinv-api`.
   <details><summary>Hint</summary>الـ <code>HTTPRoute</code> بيشاور على الـ <code>Gateway</code> بـ <code>parentRefs</code>، وعلى الـ Service بـ <code>backendRefs</code>.</details>

## ربط بالشبكات
الـ Service هو VIP زي اللي على load balancer، و kube-proxy بيوزّع عليه. والـ Ingress هو L7 reverse proxy بيختار backend على حسب الـ Host header والـ path. وجوه الـ cluster، `CoreDNS` هو اللي بيحل الأسماء.

## Ticket: الـ Ingress بيرجع 404
<details><summary>اتأكد من إيه</summary>1) الـ Host header اللي بتبعته مطابق لـ <code>host</code> في الـ Ingress؟ 2) اسم الـ Service والـ port صح في <code>backend</code>؟ 3) <code>kubectl get endpoints netinv-api</code>: فيه pods ورا الـ Service؟ 4) <code>ingressClassName</code> مطابق للـ controller؟</details>

## المصادر
- [Service](https://kubernetes.io/docs/concepts/services-networking/service/) · [Ingress](https://kubernetes.io/docs/concepts/services-networking/ingress/) · [DNS for Services and Pods](https://kubernetes.io/docs/concepts/services-networking/dns-pod-service/) · [Gateway API](https://kubernetes.io/docs/concepts/services-networking/gateway/) · [Gateway API implementations](https://gateway-api.sigs.k8s.io/implementations/) · [Ingress NGINX retirement](https://kubernetes.io/blog/2025/11/11/ingress-nginx-retirement/) · [Helm Quickstart](https://helm.sh/docs/intro/quickstart/) · [helm create](https://helm.sh/docs/helm/helm_create/)
