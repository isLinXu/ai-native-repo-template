"""Integration-style tests for customize.py (tmpdir)."""

from __future__ import annotations

import importlib.util
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "scripts"))

_customize_path = ROOT / "scripts" / "customize.py"
_spec = importlib.util.spec_from_file_location("customize", _customize_path)
assert _spec and _spec.loader
customize = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(customize)


def test_write_requirements_txt(tmp_path, monkeypatch):
    monkeypatch.setattr(customize, "ROOT", tmp_path)
    customize.write_requirements_txt(["pydantic>=2.0", "httpx>=0.27"])
    content = (tmp_path / "requirements.txt").read_text(encoding="utf-8")
    assert "pydantic>=2.0" in content
    assert "httpx>=0.27" in content


def test_install_skills_from_template(tmp_path, monkeypatch):
    monkeypatch.setattr(customize, "ROOT", tmp_path)
    monkeypatch.setattr(customize, "TEMPLATE_DIR", tmp_path / "template")

    skill_src = tmp_path / "template" / "skills" / "demo-skill"
    skill_src.mkdir(parents=True)
    (skill_src / "SKILL.md").write_text(
        "---\nname: demo\n---\n# Demo",
        encoding="utf-8",
    )

    installed = customize.install_skills(["demo-skill"])
    assert installed == ["demo-skill"]
    assert (tmp_path / ".cursor" / "skills" / "demo-skill" / "SKILL.md").is_file()


def test_install_agent_rules_from_template(tmp_path, monkeypatch):
    monkeypatch.setattr(customize, "ROOT", tmp_path)
    monkeypatch.setattr(customize, "TEMPLATE_DIR", tmp_path / "template")

    rules_dir = tmp_path / "template" / "agents" / "rules"
    rules_dir.mkdir(parents=True)
    (rules_dir / "demo-rule.mdc").write_text(
        "---\ndescription: demo\n---\n# Rule",
        encoding="utf-8",
    )

    installed = customize.install_agent_rules(["demo-rule"])
    assert installed == ["demo-rule"]
    assert (tmp_path / ".cursor" / "rules" / "demo-rule.mdc").is_file()
