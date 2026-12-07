# Week 10: Ansible

## الأهداف
- inventory و playbook و modules و variables و templates (Jinja2).
- **idempotency:** تشغّله مرتين، والمرة التانية `changed=0`.
- `--check` و `--diff` قبل أي تغيير حقيقي.

## ليه؟
Ansible بيطبّق نفس الحالة على 1 أو 500 جهاز، من غير agent، عن طريق SSH. وفيه modules للشبكات (Cisco و Juniper و Arista)، وده المكان اللي خلفيتك فيه بتفرق.

## الخطوات (على localhost)
```bash
lab open 10 && cd "$LAB_ROOT/work/week10"
cp -r "$LAB_ROOT"/labs/week10-ansible/starter/* .
ansible-inventory -i inventory.yml --graph
ansible -i inventory.yml all -m ping          # المفروض pong
ansible-playbook -i inventory.yml site.yml --check --diff    # preview
ansible-playbook -i inventory.yml site.yml                   # تنفيذ
ansible-playbook -i inventory.yml site.yml                   # تاني: المفروض changed=0
cat out/r1.cfg
```
1. غيّر الـ `ntp_server` في `group_vars/all.yml`، وشغّل بـ `--check --diff`، وبعدين نفّذ.
2. `lab check 10`

## الشبكات (على أجهزتك أو lab)
نفس الشكل على راوتر حقيقي: `ansible_network_os: cisco.ios.ios` و `ansible_connection: ansible.netcommon.network_cli`، والـ module `cisco.ios.ios_config`. محتاج الـ collection، وجهاز lab بـ credentials وهمية. ماتجرّبش على production.

## Missions
1. ضيف task بيعمل `out/motd.txt` بنص ثابت. شغّله مرتين، واتأكد إن المرة التانية `changed=0`.
2. خلّي الـ template يطبع الـ VLANs من list في الـ vars.
   <details><summary>Hint</summary><code>{% for v in vlans %}</code> جوه الـ template.</details>

## المصادر
- [How to build your inventory](https://docs.ansible.com/ansible/latest/inventory_guide/intro_inventory.html) · [Check mode and diff mode](https://docs.ansible.com/ansible/latest/playbook_guide/playbooks_checkmode.html) · [Templating (Jinja2)](https://docs.ansible.com/ansible/latest/playbook_guide/playbooks_templating.html) · [cisco.ios collection](https://docs.ansible.com/ansible/latest/collections/cisco/ios/index.html)
