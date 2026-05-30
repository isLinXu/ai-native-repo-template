"""Example entry point for local development."""

from app.greet import greet


def main() -> None:
    print(greet("AI-native world"))


if __name__ == "__main__":
    main()
