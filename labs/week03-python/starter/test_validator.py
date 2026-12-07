from validator import check_ip, validate


def test_valid_ip():
    assert check_ip("192.0.2.10") is None


def test_invalid_ip():
    assert check_ip("300.1.1.1") is not None


def test_duplicate_detected():
    rows = [{"ip": "192.0.2.1"}, {"ip": "192.0.2.1"}]
    assert any("duplicate" in e for e in validate(rows))
