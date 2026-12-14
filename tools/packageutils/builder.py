import logging
import os
import shutil
import tempfile
from pathlib import Path

from .discovery import MODULE_CONFIG_FILE_NAME
from .luau_generation import (
    generate_package_init_source,
    generate_package_luau_config_source,
)
from .models import ConfusionModule
from .validation import validate_modules

LOGGER = logging.getLogger(__name__)


def build_package(
    selection: dict[str, ConfusionModule],
    output_dir: Path,
    package_name: str = "confusion",
    author: str = "HappySunChild (Eli)",
    repository: str = "https://github.com/HappySunChild/confusion",
    *,
    overwrite: bool = False,
    include_mirror_warning: bool = True,
    replace_require_aliases: bool = False,
) -> None:
    validate_modules(selection)

    destination_path = output_dir / "confusion"

    if destination_path.exists() or destination_path.is_symlink():
        if not overwrite:
            raise FileExistsError(
                f"Package destination already exists: '{destination_path}'"
            )

        if destination_path.is_symlink() or not destination_path.is_dir():
            raise NotADirectoryError(
                f"Package destination is not a regular directory: '{destination_path}'"
            )

    LOGGER.info("Creating temporary directory")
    with tempfile.TemporaryDirectory(dir=output_dir) as t:
        temp_path = Path(t)

        LOGGER.debug("Generating package `init.luau` file")

        with open(temp_path / "init.luau", "w") as f:
            f.write(
                generate_package_init_source(
                    selection, package_name, author, repository
                )
            )

        LOGGER.debug("Copying over specified modules begin...")
        for mod in selection.values():
            module_target_path = temp_path / mod.id

            LOGGER.debug(
                "Copying module directory '%s' ('%s' -> '%s')",
                mod.id,
                mod.source_dir,
                module_target_path,
            )
            shutil.copytree(
                mod.source_dir, module_target_path, dirs_exist_ok=True
            )
            os.remove(module_target_path / MODULE_CONFIG_FILE_NAME)

        if include_mirror_warning:
            LOGGER.debug("Adding notices to mirrored package modules begin...")
            for file_path in temp_path.rglob("*.luau"):
                if not file_path.is_file():
                    continue

                temp_file_path = file_path.parent / f"{file_path.name}_temp"

                LOGGER.debug("Adding notice to '%s'", file_path)

                with (
                    open(temp_file_path, "w", encoding="utf8") as temp_file,
                    open(file_path, "r", encoding="utf8") as original_file,
                ):
                    temp_file.write(
                        "-- NOTICE: THIS FILE IS MIRRORED/TEMPORARY! DO NOT MODIFY THIS FILE IF YOU WANT YOUR CHANGES TO SAVE!\n"
                        * 16
                        + "\n"
                    )

                    temp_file.writelines(original_file)
                os.replace(temp_file_path, file_path)

        if replace_require_aliases:
            pass  # TODO
        else:
            LOGGER.debug("Generating package `.config.luau` file")

            with open(temp_path / ".config.luau", "w") as f:
                f.write(generate_package_luau_config_source(selection))

        backup_path = destination_path.with_name(destination_path.name + ".old")

        if backup_path.exists():
            LOGGER.debug("Removing old backup directory")
            shutil.rmtree(backup_path)

        if destination_path.exists():
            LOGGER.debug(
                "Moving existing directory to new temporary backup directory"
            )
            destination_path.rename(backup_path)

        LOGGER.debug("Renaming temporary directory...")
        temp_path.rename(destination_path)

        if backup_path.exists():
            LOGGER.warning("Removing backup directory")
            shutil.rmtree(backup_path)
