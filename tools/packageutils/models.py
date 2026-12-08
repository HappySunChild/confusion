import enum
from pathlib import Path

from pydantic import BaseModel, Field


class Runtime(enum.Enum):
    Luau = "luau"
    Roblox = "roblox"


class ModuleTypeExport(BaseModel):
    internal_name: str


class ModuleMemberExport(BaseModel):
    source: str
    type: str


class ModuleSideEffect(BaseModel):
    source: str
    priority: int = 0


class ModuleExports(BaseModel):
    types: dict[str, ModuleTypeExport] = Field(default_factory=dict)
    members: dict[str, ModuleMemberExport] = Field(default_factory=dict)
    side_effects: list[ModuleSideEffect] = Field(default_factory=list)


class ModuleExternalProviders(BaseModel):
    logger_source: str | None = None
    scheduler_source: str | None = None
    debugger_source: str | None = None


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

    def require(self, source_path: str) -> str:
        return f'require("@self/{self.id}/{source_path.removesuffix(".luau")}")'


class ConfusionPackage(BaseModel):
    name: str
    description: str
    author: str
    repository: str
    modules: dict[str, ConfusionModule]
