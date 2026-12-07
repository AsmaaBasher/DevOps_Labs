# Week 4: Bash scripting و Linux أعمق

## الأهداف
- سكريبت Bash مظبوط: variables و quoting و exit codes و `set -euo pipefail` و functions و arguments و `trap`.
- permissions (`chmod` و `chown` و `umask`) و processes (`ps` و signals).
- **على الـ VM:** systemd service و timer، و `journalctl`، و disks (`lsblk` و `df` و `du` و loop device).

## الجزء الأول: في الـ codespace
```bash
lab open 04 && cd "$LAB_ROOT/work/week04"
cp "$LAB_ROOT"/labs/week04-bash-linux/starter/* . && chmod +x healthcheck.sh
```
1. اقرا `healthcheck.sh`. السكريبت بياخد ملف hosts، ويعمل ping لكل host، ويطبع ملخص، ويخرج بـ 1 لو أي host واقع.
2. فيه 3 `TODO`. كمّلهم.
3. اعمل `shellcheck healthcheck.sh` لحد ما مايطلعش أي تحذير.
4. جرّب:
   ```bash
   ./healthcheck.sh hosts.txt; echo "exit=$?"
   ./healthcheck.sh; echo "exit=$?"            # من غير argument: المفروض usage و exit=2
   ```
5. **permissions و processes:**
   ```bash
   umask; touch perm-test && ls -l perm-test
   chmod 640 perm-test && stat -c '%a %n' perm-test
   sleep 300 & echo "pid=$!"; ps -o pid,stat,cmd -p $!
   kill -TERM %1; jobs
   ```
6. `lab check 04`

## الجزء التاني: على الـ VM (Ubuntu Server 26.04.1)
systemd مش شغال جوه الـ codespace container، فالجزء ده على الـ VM. خد Snapshot الأول.
1. انقل `healthcheck.sh` و `hosts.txt` لـ `/opt/healthcheck/` (بـ `scp` أو git).
2. اعمل `/etc/systemd/system/healthcheck.service`:
   ```ini
   [Unit]
   Description=Network health check

   [Service]
   Type=oneshot
   ExecStart=/opt/healthcheck/healthcheck.sh /opt/healthcheck/hosts.txt
   ```
3. و `/etc/systemd/system/healthcheck.timer`:
   ```ini
   [Unit]
   Description=Run healthcheck every 5 minutes

   [Timer]
   OnBootSec=1min
   OnUnitActiveSec=5min

   [Install]
   WantedBy=timers.target
   ```
4. ```bash
   sudo systemctl daemon-reload
   sudo systemctl start healthcheck.service && systemctl status healthcheck.service
   sudo systemctl enable --now healthcheck.timer && systemctl list-timers healthcheck.timer
   journalctl -u healthcheck.service --since "10 min ago"
   ```
5. **disks بـ loop device (من غير ما تلمس الـ disk الحقيقي):**
   ```bash
   truncate -s 200M ~/disk.img
   LOOP=$(sudo losetup --find --show ~/disk.img); echo "$LOOP"
   sudo mkfs.ext4 "$LOOP" && sudo mkdir -p /mnt/lab && sudo mount "$LOOP" /mnt/lab
   lsblk; df -h /mnt/lab
   # التنضيف:
   sudo umount /mnt/lab && sudo losetup -d "$LOOP" && rm ~/disk.img
   ```

## Ticket: سكريبت شغال بإيدك وبيفشل من systemd
`systemctl status healthcheck` بيقول إن الـ service فشل أول ما بدأ، والسكريبت شغال عادي لما تشغّله بإيدك. ابدأ بـ `systemctl status` و `journalctl -u healthcheck`.
<details><summary>الـ root causes الأشهر</summary>systemd مش قادر يشغّل الملف: مش executable (ناقص <code>chmod +x</code>)، أو الـ path اللي في <code>ExecStart</code> غلط، أو أول سطر (shebang) ناقص. وكمان systemd مابيقراش <code>~/.bashrc</code>، فاكتب paths كاملة.</details>

## المصادر
- [Bash Reference Manual](https://www.gnu.org/software/bash/manual/bash.html) · [ShellCheck](https://www.shellcheck.net/) · [systemd.service(5)](https://www.freedesktop.org/software/systemd/man/latest/systemd.service.html) · [systemd.timer(5)](https://www.freedesktop.org/software/systemd/man/latest/systemd.timer.html) · [journalctl(1)](https://www.freedesktop.org/software/systemd/man/latest/journalctl.html) · [losetup(8)](https://man7.org/linux/man-pages/man8/losetup.8.html)
