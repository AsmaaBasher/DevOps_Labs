#!/usr/bin/env bash
source "$(dirname "$0")/../../bin/lab-lib.sh"
W="$WORK/week09"
check "main.tf موجود" test -f "$W/main.tf"
check "terraform init اتعمل (.terraform.lock.hcl)" test -f "$W/.terraform.lock.hcl"
check "terraform fmt نضيف" bash -c "cd '$W' && terraform fmt -check"
check "terraform validate" bash -c "cd '$W' && terraform validate"
check "فيه 3 مواقع على الأقل في tfvars" bash -c "test \$(grep -o '\"[a-z]*\"' '$W/terraform.tfvars' | wc -l) -ge 3"
check "out/site-giza.txt موجود (apply اتعمل)" test -f "$W/out/site-giza.txt"
check "الـ state مش متعمله track في Git" bash -c "! git -C '$LAB_ROOT' ls-files --error-unmatch '$W/terraform.tfstate' >/dev/null 2>&1"
summary
