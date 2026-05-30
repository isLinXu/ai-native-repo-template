"""Greeting module — example business logic for the AI-native template."""


def greet(name: str) -> str:
    """Return a personalized greeting.

    Args:
        name: Non-empty string with the recipient's name.

    Returns:
        A greeting message.

    Raises:
        ValueError: If name is empty or whitespace-only.
    """
    if not name or not name.strip():
        raise ValueError("name must be a non-empty string")
    return f"Hello, {name.strip()}!"
