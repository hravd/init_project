"""Locked FastAPI stub — prototype teams must not expand domain routes here."""

from __future__ import annotations

from fastapi import FastAPI

app = FastAPI(
    title="Init Project API Stub",
    version="0.1.0",
    description="Locked health-only stub. Domain APIs are added after UI handoff.",
)


@app.get("/health")
def health() -> dict[str, str]:
    return {"status": "ok", "phase": "prototype-stub"}
