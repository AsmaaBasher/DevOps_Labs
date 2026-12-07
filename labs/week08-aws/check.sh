#!/usr/bin/env bash
source "$(dirname "$0")/../../bin/lab-lib.sh"
check "aws CLI متسطب" have aws
if aws sts get-caller-identity >/dev/null 2>&1; then
  ok "AWS credentials شغالة"
  left=$(aws s3 ls 2>/dev/null | grep -c 'netinv-lab-' || true)
  if [ "$left" = 0 ]; then ok "مفيش buckets متسابة من الـ lab"; else bad "فيه $left bucket باسم netinv-lab-*. امسحهم"; fi
  sg=$(aws ec2 describe-security-groups --filters Name=group-name,Values=netinv-lab-sg --query 'length(SecurityGroups)' --output text 2>/dev/null)
  if [ "${sg:-0}" = 0 ]; then ok "مفيش security group متساب"; else bad "netinv-lab-sg لسه موجود. امسحه"; fi
else
  skip "مفيش AWS credentials هنا. لو اشتغلت من CloudShell، الـ check ده مالوش لازمة، وراجع التنضيف بإيدك"
fi
summary
