import enum
from pathlib import Path

from pydantic import BaseModel, Field

TYPES_LUAU_FILE_NAME = "types.luau"


class Runtime(enum.Enum):
    Luau = "luau"
    Roblox = "roblox"


class ModuleTypeExport(BaseModel):
    internal_name: str


class ModuleMemberExport(BaseModel):
    source: str
    type: str


class ModuleExternalProviders(BaseModel):
    logger_source: str | None = None
    scheduler_source: str | None = None
    debugger_source: str | None = None


class ModuleSideEffect(BaseModel):
    source: str
    priority: int = 0


class ConfusionModule(BaseModel):
    source_dir: Path

    id: str
    name: str = Field(default_factory=lambda d: d["id"])
    description: str = "N/A"
    runtime: Runtime = Runtime.Luau

    external_providers: ModuleExternalProviders | None = None
    dependencies: set[str]

    supplies_types: bool = Field(
        default_factory=lambda d: (
            d["source_dir"] / TYPES_LUAU_FILE_NAME
        ).exists()
    )

    export_types: dict[str, ModuleTypeExport]
    export_members: dict[str, ModuleMemberExport]
    side_effects: list[ModuleSideEffect] = Field(default_factory=lambda _: [])

    def require(self, source_path: str) -> str:
        return f'require("@self/{self.id}/{source_path.removesuffix(".luau")}")'


class ConfusionPackage(BaseModel):
    name: str
    description: str
    author: str
    repository: str
    modules: dict[str, ConfusionModule]
