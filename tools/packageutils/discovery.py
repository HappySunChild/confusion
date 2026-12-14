import logging
import tomllib as toml
from pathlib import Path

from pydantic import ValidationError

from .models import ConfusionModule

MODULE_CONFIG_FILE_NAME = "module.toml"
TYPES_LUAU_FILE_NAME = "types.luau"

LOGGER = logging.getLogger(__name__)


def try_load_module(module_path: Path) -> ConfusionModule | None:
    if not module_path.is_dir():
        return None

    module_config_path = module_path / MODULE_CONFIG_FILE_NAME
    if not module_config_path.is_file():
        return None

    module_id = module_path.name

    try:
        with open(module_config_path, "rb") as f:
            parsed_module = ConfusionModule(
                id=module_id,
                source_dir=module_path,
                supplies_types=(module_path / TYPES_LUAU_FILE_NAME).is_file(),
                **toml.load(f),
            )

            return parsed_module
    except ValidationError as e:
        LOGGER.error("Unable to parse module '%s':\n%s\n", module_id, e)

        return None
    except toml.TOMLDecodeError as e:
        LOGGER.error(
            "Unable to parse module '%s' configuration file!\n%s\n",
            module_id,
            e,
        )

        return None


def discover_available_modules(modules_dir: Path) -> dict[str, ConfusionModule]:
    """
    Scans the given directory for available modules and returns a
    dictionary of module ids to parsed Confusion module objects.

    """
    collected_modules: dict[str, ConfusionModule] = {}

    for module_dir in modules_dir.iterdir():
        parsed_module = try_load_module(module_dir)

        if parsed_module is None:
            continue

        collected_modules[parsed_module.id] = parsed_module

    LOGGER.info(
        "Module discovery results for directory '%s': [%s]",
        modules_dir,
        ", ".join(id for id in collected_modules),
    )

    return collected_modules
