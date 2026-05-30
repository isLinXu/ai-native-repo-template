"""Tests for greet module."""

import pytest

from app.greet import greet


def test_greet_returns_personalized_message():
    assert greet("Alice") == "Hello, Alice!"


def test_greet_strips_whitespace():
    assert greet("  Bob  ") == "Hello, Bob!"


def test_greet_rejects_empty_name():
    with pytest.raises(ValueError, match="non-empty"):
        greet("")


def test_greet_rejects_whitespace_only():
    with pytest.raises(ValueError, match="non-empty"):
        greet("   ")
