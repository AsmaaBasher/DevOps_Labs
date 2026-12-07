# Week 3: Python للـ automation

## الأهداف
- venv و `requirements.txt`.
- validator لـ inventory بـ `ipaddress` و `argparse` و exit codes صح.
- tests بـ pytest.

## الخطوات
```bash
lab open 03 && cd "$LAB_ROOT/work/week03"
cp "$LAB_ROOT"/labs/week03-python/starter/* .
python3 -m venv .venv && source .venv/bin/activate
python -m pip install pytest pyyaml && python -m pip freeze > requirements.txt
```
1. افتح `validator.py`. فيه دالة `check_ip` ناقصة، وعليها `TODO`. كمّلها.
2. شغّل:
   ```bash
   python validator.py inventory.csv; echo "exit=$?"
   ```
   المفروض `exit=1`، لأن الملف فيه IP غلط ومكرر.
3. شغّل الـ tests:
   ```bash
   python -m pytest -q
   ```
4. `lab check 03`

## Missions
1. خلي الـ validator يرجّع `2` لو الملف مش موجود.
   <details><summary>Hint</summary>امسك <code>FileNotFoundError</code> في <code>main</code>.</details>
2. ضيف test بيتأكد إن <code>parse_args([])</code> بيخرج بـ 2.
   <details><summary>Hint</summary><code>pytest.raises(SystemExit)</code> و <code>exc.value.code</code>.</details>

## المصادر
- [venv](https://docs.python.org/3/library/venv.html) · [ipaddress](https://docs.python.org/3/library/ipaddress.html) · [argparse](https://docs.python.org/3/library/argparse.html) · [pytest](https://docs.pytest.org/en/stable/getting-started.html)
