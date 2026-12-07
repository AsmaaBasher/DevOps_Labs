# Week 9: Terraform (Infrastructure as Code)

## الأهداف
- providers و resources و variables و outputs.
- `init` و `fmt` و `validate` و `plan` و `apply` و `destroy`.
- الـ state: يعني إيه، وليه مايتحطش في Git.

## ليه؟
الـ infrastructure بتتكتب كود، فتتراجع في PR وتتعمل تاني بنفس الشكل. والـ `plan` هو الـ dry-run قبل أي تغيير.

## الخطوات (من غير cloud ولا فلوس)
بنستخدم providers محلية: `local` بيكتب ملفات، و `random` بيولّد قيم. نفس دورة الشغل اللي هتعملها على AWS بالظبط.
```bash
lab open 09 && cd "$LAB_ROOT/work/week09"
cp "$LAB_ROOT"/labs/week09-terraform/starter/* .
terraform init            # بينزّل الـ providers ويعمل .terraform.lock.hcl
terraform fmt -check      # التنسيق
terraform validate
terraform plan            # هيعمل إيه؟ اقرا كل سطر فيه +
terraform apply           # اكتب yes
cat out/site-cairo.txt
terraform state list
terraform output
```
1. غيّر `sites` في `terraform.tfvars` (ضيف `giza`)، واعمل `plan`. المفروض الـ plan يقول `1 to add`.
2. `terraform apply`، وبعدين `terraform destroy`.
3. اعمل `apply` تاني (الـ check محتاج الملفات موجودة).
4. `lab check 09`

## Missions
1. ضيف output بعدد المواقع.
   <details><summary>Hint</summary><code>length(var.sites)</code></details>
2. امسح `out/site-cairo.txt` بإيدك، وبعدين `terraform plan`. Terraform اكتشف إيه؟ (اسمها drift)

## Ticket: حد عمل commit لـ terraform.tfstate
<details><summary>ليه ده خطر، وإيه الحل؟</summary>الـ state ممكن يبقى فيه قيم حساسة بالـ plain text. شيله من Git (<code>git rm --cached</code>)، وضيفه لـ <code>.gitignore</code>، واعمل rotate لأي secret كان فيه. وفي الفرق بنستخدم remote backend زي S3 مع locking.</details>

## المصادر
- [Terraform tutorials](https://developer.hashicorp.com/terraform/tutorials) · [Terraform CLI commands](https://developer.hashicorp.com/terraform/cli/commands) · [State](https://developer.hashicorp.com/terraform/language/state)
