# Week 8: أساسيات Cloud على AWS

> **محتاج حساب AWS حقيقي.** ومفيش أي key أو password يتكتب في الـ repo أو في الـ codespace.

## الأهداف
- IAM و regions و VPC و subnets و security groups و EC2 و S3.
- تستخدم AWS CLI، وتنضّف كل حاجة عملتها في آخر الـ lab.

## قبل أي حاجة: الحماية من الفلوس
1. فعّل MFA على حساب الـ root، وماتستخدمهوش في الشغل اليومي.
2. اعمل **Budget** بإيميل تنبيه **قبل** أي resource. فيه templates بسيطة في AWS Budgets.
3. استخدم Free Tier بس، وامسح كل حاجة في نفس اليوم.

## فين تشغّل الأوامر؟ (ترشيحي)
**AWS CloudShell** من الـ console نفسه: فيه AWS CLI جاهز، وصلاحياتك من غير ما تنسخ access keys في أي مكان. الأوامر اللي تحت بتشتغل هناك. ولو عايز تشغّلها من الـ codespace، استخدم Codespaces secrets، وماتكتبش الـ keys في ملفات.

## الخطوات
```bash
aws sts get-caller-identity                  # إنت مين
aws ec2 describe-regions --query 'Regions[].RegionName' --output table
aws ec2 describe-vpcs --query 'Vpcs[].{id:VpcId,cidr:CidrBlock,default:IsDefault}' --output table
aws ec2 describe-subnets --filters Name=default-for-az,Values=true \
  --query 'Subnets[].{az:AvailabilityZone,cidr:CidrBlock}' --output table
```
**S3 (اسم الـ bucket لازم يبقى unique على مستوى العالم):**
```bash
B="netinv-lab-$(date +%s)"
aws s3 mb "s3://$B"
echo hello > hello.txt && aws s3 cp hello.txt "s3://$B/"
aws s3 ls "s3://$B/"
```
**Security group (firewall على مستوى الـ instance):**
```bash
VPC=$(aws ec2 describe-vpcs --filters Name=is-default,Values=true --query 'Vpcs[0].VpcId' --output text)
SG=$(aws ec2 create-security-group --group-name netinv-lab-sg --description "lab" --vpc-id "$VPC" --query GroupId --output text)
MYIP=$(curl -s https://checkip.amazonaws.com)
aws ec2 authorize-security-group-ingress --group-id "$SG" --protocol tcp --port 22 --cidr "$MYIP/32"
aws ec2 describe-security-groups --group-ids "$SG"
```

## التنضيف (إجباري)
```bash
aws s3 rb "s3://$B" --force
aws ec2 delete-security-group --group-id "$SG"
```
لو عملت EC2 من الـ console: **Terminate** (مش Stop)، واتأكد إن مفيش EBS volumes أو Elastic IPs متسابة.

## ربط بالشبكات
VPC هو الـ VRF بتاعك في الـ cloud. الـ subnet مربوط بـ AZ واحدة. والـ route table و Internet Gateway هما الـ default route. والـ security group stateful زي reflexive ACL، أما الـ Network ACL فـ stateless.

## Missions
1. ارسم على ورقة: VPC، و 2 subnets (public و private)، و IGW، و NAT gateway. وإيه الـ routes في كل route table؟
2. بـ `--query`، اطبع الـ CIDR بتاع كل subnet في الـ default VPC بس.

## المصادر
- [Creating a budget](https://docs.aws.amazon.com/cost-management/latest/userguide/budgets-create.html) · [AWS CloudShell](https://docs.aws.amazon.com/cloudshell/latest/userguide/welcome.html) · [What is Amazon VPC?](https://docs.aws.amazon.com/vpc/latest/userguide/what-is-amazon-vpc.html) · [Security groups](https://docs.aws.amazon.com/vpc/latest/userguide/vpc-security-groups.html) · [AWS CLI s3 commands](https://docs.aws.amazon.com/cli/latest/userguide/cli-services-s3-commands.html) · [Codespaces secrets](https://docs.github.com/en/codespaces/managing-your-codespaces/managing-your-account-specific-secrets-for-github-codespaces)
