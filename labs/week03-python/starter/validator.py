"""Network inventory validator — Week 3 starter."""
import argparse
import csv
import ipaddress
import logging
import sys
from pathlib import Path

logger = logging.getLogger(__name__)


def check_ip(value: str) -> str | None:
    """Return an error message for an invalid IP, or None if valid."""
    # TODO: استخدم ipaddress.ip_address وامسك ValueError بس
    raise NotImplementedError


def validate(rows: list[dict]) -> list[str]:
    errors, seen = [], set()
    for n, row in enumerate(rows, start=2):  # السطر 1 هو الـ header
        ip = row["ip"].strip()
        msg = check_ip(ip)
        if msg:
            errors.append(f"line {n}: {msg}")
        elif ip in seen:
            errors.append(f"line {n}: duplicate {ip}")
        seen.add(ip)
    return errors


def parse_args(argv=None):
    p = argparse.ArgumentParser(description="Validate a network inventory CSV")
    p.add_argument("csv_path", type=Path)
    return p.parse_args(argv)


def main(argv=None) -> int:
    logging.basicConfig(level=logging.INFO, format="%(levelname)s %(message)s")
    args = parse_args(argv)
    with args.csv_path.open(newline="") as f:
        rows = list(csv.DictReader(f))
    errors = validate(rows)
    for e in errors:
        logger.warning(e)
    logger.info("rows=%d errors=%d", len(rows), len(errors))
    return 1 if errors else 0


if __name__ == "__main__":
    sys.exit(main())
