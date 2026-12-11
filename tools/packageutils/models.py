import enum
from pathlib import Path

from pydantic import BaseModel, Field


class Runtime(enum.Enum):
    Luau = "luau"
    Roblox = "roblox"


class ModuleValueSource(BaseModel):
    path: str
    index: str | None = None


class ModuleType(BaseModel):
    reference: str | None = None
    literal: str | None = None


class ModuleValueExport(BaseModel):
    source: ModuleValueSource
    type: ModuleType


class ModuleSideEffect(BaseModel):
    path: str
    priority: int = 0


class ModuleExports(BaseModel):
    types: dict[str, ModuleType] = Field(default_factory=dict)
    members: dict[str, ModuleValueExport] = Field(default_factory=dict)
    side_effects: list[ModuleSideEffect] = Field(default_factory=list)


class ModuleExternalProviders(BaseModel):
    logger_source: ModuleValueSource | None = None
    scheduler_source: ModuleValueSource | None = None
    debugger_source: ModuleValueSource | None = None


class ModuleExternals(BaseModel):
    providers: ModuleExternalProviders | None = None
    consumers: set[str] = Field(default_factory=set)


class ConfusionModule(BaseModel):
    source_dir: Path

    id: str
    name: str = Field(default_factory=lambda d: d["id"])
    description: str = "N/A"
    runtime: Runtime = Runtime.Luau
    dependencies: set[str] = Field(default_factory=set)

    exports: ModuleExports = Field(default_factory=ModuleExports)
    external: ModuleExternals = Field(default_factory=ModuleExternals)

    supplies_types: bool


class ConfusionPackage(BaseModel):
    name: str
    description: str
    author: str
    repository: str
    modules: dict[str, ConfusionModule]
