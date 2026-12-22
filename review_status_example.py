"""Small review example for a documentation workflow."""


def normalize_status(value: str) -> str:
    return value.strip().lower()


def status_label(name: str, state: str) -> str:
    return f"{name}: {normalize_status(state)}"
