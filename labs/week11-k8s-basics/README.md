# Week 11: Kubernetes basics (minikube)

## الأهداف
- cluster و nodes و pods و deployments و services و configmaps و secrets.
- scale و rolling update و rollback.
- تقرا `kubectl describe` و `kubectl logs` و events وقت المشاكل.

## ليه؟
Kubernetes بيشغّل containers على أكتر من جهاز، وبيرجّعها لو وقعت، وبيوزّع عليها الـ traffic. بتكتب الحالة اللي عايزها (desired state)، وهو بيوصل لها.

## الخطوات
```bash
lab open 11 && cd "$LAB_ROOT/work/week11"
cp "$LAB_ROOT"/labs/week11-k8s-basics/starter/* .
minikube start --driver=docker          # أول مرة بياخد دقايق
kubectl get nodes
```
1. **حمّل الـ image بتاعتك جوه minikube** (من غير registry):
   ```bash
   docker image inspect netinv-api:0.1 >/dev/null 2>&1 || docker build -t netinv-api:0.1 "$LAB_ROOT/labs/week06-docker/starter"
   minikube image load netinv-api:0.1
   ```
2. **Deployment و Service:**
   ```bash
   kubectl apply -f configmap.yaml -f deployment.yaml -f service.yaml
   kubectl get deploy,rs,pods,svc -o wide
   kubectl rollout status deploy/netinv-api
   kubectl port-forward svc/netinv-api 8080:80 &      # Ctrl+C أو kill %1 بعدين
   curl -s localhost:8080/health
   ```
3. **Self-healing:** امسح pod، واتفرج على Kubernetes وهو بيعمل واحد بداله:
   ```bash
   kubectl delete pod -l app=netinv-api --wait=false; kubectl get pods -w     # Ctrl+C
   ```
4. **Scale:** `kubectl scale deploy/netinv-api --replicas=3`
5. **Secret** (قيمة وهمية):
   ```bash
   kubectl create secret generic netinv-db --from-literal=password=dummy123
   kubectl get secret netinv-db -o jsonpath='{.data.password}' | base64 -d; echo
   ```
   الـ Secret متخزن base64، ودي **مش encryption**.
6. **Rolling update و rollback:**
   ```bash
   kubectl set image deploy/netinv-api api=netinv-api:does-not-exist
   kubectl get pods            # ErrImagePull / ImagePullBackOff
   kubectl rollout undo deploy/netinv-api
   kubectl rollout status deploy/netinv-api
   ```
7. `lab check 11`

## Ticket: Pod في CrashLoopBackOff
<details><summary>إزاي تشخّص بالترتيب</summary>1) <code>kubectl describe pod &lt;name&gt;</code> وبص على Events و Last State. 2) <code>kubectl logs &lt;name&gt; --previous</code> عشان تشوف الـ logs بتاعة المحاولة اللي وقعت. 3) غالباً config ناقص، أو port غلط، أو الـ app بتعمل crash. صلّح وطبّق تاني.</details>

## التنضيف
`minikube stop` (الـ cluster بيفضل محفوظ) أو `minikube delete` (بيتمسح).

## المصادر
- [Learn Kubernetes Basics](https://kubernetes.io/docs/tutorials/kubernetes-basics/) · [minikube start](https://minikube.sigs.k8s.io/docs/start/) · [Deployments](https://kubernetes.io/docs/concepts/workloads/controllers/deployment/) · [Service](https://kubernetes.io/docs/concepts/services-networking/service/) · [Secrets](https://kubernetes.io/docs/concepts/configuration/secret/)
