"""Tests for template customization."""

from __future__ import annotations

import importlib.util
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "scripts"))

# Load customize module by path
_customize_path = ROOT / "scripts" / "customize.py"
_spec = importlib.util.spec_from_file_location("customize", _customize_path)
assert _spec and _spec.loader
customize = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(customize)


def test_merge_requirements_deduplicates_by_package_name():
    base = ["pytest>=8.0", "ruff>=0.8"]
    extra = ["pytest-cov>=4.0", "pytest>=9.0"]
    merged = customize.merge_requirements(base, extra)
    names = [customize.package_name(r) for r in merged]
    assert names.count("pytest") == 1
    assert "pytest-cov" in names
    assert merged[0] == "pytest>=8.0"


def test_normalize_requirement_strips_comments():
    assert customize.normalize_requirement("httpx>=0.27  # client") == "httpx>=0.27"


def test_replace_marker_updates_section():
    content = (
        "before\n<!-- template:test:start -->\nold\n"
        "<!-- template:test:end -->\nafter"
    )
    result = customize.replace_marker(content, "test", "new body")
    assert "new body" in result
    assert "old" not in result
    assert "before" in result and "after" in result


def test_build_skills_section_empty():
    section = customize.build_skills_section([])
    assert "未启用" in section


def test_build_skills_section_with_names():
    section = customize.build_skills_section(["project-conventions"])
    assert "project-conventions" in section
    assert ".cursor/skills/" in section
