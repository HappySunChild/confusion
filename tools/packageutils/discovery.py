import logging
import tomllib as toml
from pathlib import Path

from .models import ConfusionModule

MODULE_CONFIG_FILE_NAME = "module.toml"
TYPES_LUAU_FILE_NAME = "types.luau"

logger = logging.getLogger(__name__)


def discover_available_modules(modules_dir: Path) -> dict[str, ConfusionModule]:
    """
    Scans the given directory for available modules and returns a
    dictionary of module ids to parsed Confusion module objects.

    """
    collected_modules: dict[str, ConfusionModule] = {}

    for module_dir in modules_dir.iterdir():
        if not module_dir.is_dir():
            continue

        module_config_path = module_dir / MODULE_CONFIG_FILE_NAME
        if not module_config_path.is_file():
            continue

        module_id = module_dir.name

        with open(module_config_path, "rb") as f:
            collected_modules[module_id] = ConfusionModule(
                id=module_id,
                source_dir=module_dir,
                supplies_types=(module_dir / TYPES_LUAU_FILE_NAME).is_file(),
                **toml.load(f),
            )
    logger.info(
        "Module discovery results for directory '%s': [%s]",
        modules_dir,
        ", ".join(id for id in collected_modules),
    )

    return collected_modules
