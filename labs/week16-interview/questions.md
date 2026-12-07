# DevOps interview questions

اكتب إجابتك على نفس السطر بعد `إجابتي:`، وبعدين افتح الإجابة النموذجية. الـ check بيعدّ السطور اللي لسه فاضية.

## Linux
1. إزاي تلاقي الـ process اللي ماسك port 8080؟
   - إجابتي:
   <details><summary>نموذجية</summary><code>ss -tlnp | grep 8080</code> (محتاج sudo عشان يعرض processes مستخدمين تانيين)، أو <code>lsof -i :8080</code>.</details>
2. `df` بيقول الـ disk مليان و `du` مش لاقي الملفات. ليه؟
   - إجابتي:
   <details><summary>نموذجية</summary>غالباً ملف اتمسح بس فيه process لسه فاتحه، فالمساحة ماترجعتش. <code>lsof +L1</code> بيوريك الملفات دي، والحل restart للـ process. أو الـ inodes خلصت، و <code>df -i</code> بيوضح ده.</details>
3. إيه الفرق بين `SIGTERM` و `SIGKILL`؟
   - إجابتي:
   <details><summary>نموذجية</summary>TERM بيطلب من الـ process تقفل بنظام، وتقدر تمسكه وتنضّف. KILL الـ kernel بينهي بيه الـ process فوراً، ومايتمسكش ولا فيه تنضيف.</details>

## Networking
4. إيه اللي بيحصل من ساعة ما تكتب URL لحد ما الصفحة تفتح؟
   - إجابتي:
   <details><summary>نموذجية</summary>DNS resolution، وبعدين TCP handshake، وبعدين TLS handshake، وبعدين HTTP request، وممكن load balancer أو reverse proxy، وبعدين الـ app، وبعدين الـ response. اربط كل خطوة بأداة تشخيص: <code>dig</code> و <code>curl -v</code> و <code>openssl s_client</code>.</details>
5. Connection refused مقابل timeout؟
   - إجابتي:
   <details><summary>نموذجية</summary>refused يعني RST: الجهاز وصلناله ومفيش حد سامع على البورت. timeout يعني مفيش رد: routing، أو firewall بيعمل drop، أو IP غلط.</details>

## Git و CI/CD
6. merge مقابل rebase؟
   - إجابتي:
   <details><summary>نموذجية</summary>merge بيحافظ على التاريخ. rebase بيعمل تاريخ خطي، لكن ماينفعش يتعمل على commits مشتركة.</details>
7. إزاي تحمي `main`؟
   - إجابتي:
   <details><summary>نموذجية</summary>branch protection: PR إجباري، و reviews، و status checks لازم تنجح، ومنع الـ force push.</details>

## Docker و Kubernetes
8. image مقابل container؟
   - إجابتي:
   <details><summary>نموذجية</summary>الـ image template، read-only layers. والـ container instance شغالة منها، وفوقها layer قابلة للكتابة.</details>
9. Pod في CrashLoopBackOff. هتعمل إيه بالترتيب؟
   - إجابتي:
   <details><summary>نموذجية</summary><code>describe</code> (events و exit code)، وبعدين <code>logs --previous</code>، وبعدين تراجع الـ config والـ env والـ probes والـ resources.</details>
10. Deployment مقابل Service مقابل Ingress؟
   - إجابتي:
   <details><summary>نموذجية</summary>الـ Deployment بيدير عدد الـ pods والـ updates. الـ Service بيدي IP و DNS ثابتين ويوزّع على الـ pods. والـ Ingress بيعمل L7 routing من برة بالـ host والـ path. والأحدث منه Gateway API، وده البديل اللي Kubernetes بيوصي بيه بعد ما Ingress NGINX اتعمله retire في 2026.</details>

## IaC و Config management
11. Terraform مقابل Ansible؟
   - إجابتي:
   <details><summary>نموذجية</summary>Terraform بيعمل الـ infrastructure (provisioning) بـ state و plan. Ansible بيظبط الأنظمة اللي موجودة (configuration). وكتير بيستخدموا الاتنين مع بعض.</details>
12. يعني إيه idempotent؟
   - إجابتي:
   <details><summary>نموذجية</summary>تشغيل نفس الحاجة مرتين بيوصل لنفس النتيجة من غير تغيير زيادة. في Ansible المرة التانية بتطلع <code>changed=0</code>.</details>

## Monitoring
13. metrics مقابل logs؟
   - إجابتي:
   <details><summary>نموذجية</summary>الـ metrics أرقام متجمعة عبر الوقت، رخيصة وتنفع للـ alerts. الـ logs أحداث بالتفاصيل، وتنفع للتحقيق. والاتنين محتاجين بعض.</details>

## Behavioral (STAR)
14. احكي عن مشكلة شبكة حليتها تحت ضغط.
   - إجابتي (Situation، Task، Action، Result):
