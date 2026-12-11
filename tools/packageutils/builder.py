import logging
import os
import shutil
from pathlib import Path

from .discovery import MODULE_CONFIG_FILE_NAME
from .generator import generate_package_init_source
from .models import ConfusionModule, ConfusionPackage
from .validation import validate_modules

LOGGER = logging.getLogger(__name__)


def build_package(
    selection: dict[str, ConfusionModule],
    dst_path: Path,
    package_name: str = "confusion",
    author: str = "HappySunChild (Eli)",
    repository: str = "https://github.com/HappySunChild/confusion",
    *,
    overwrite: bool = False,
) -> None:
    validate_modules(selection)

    target_path = dst_path / "confusion"

    if target_path.exists() or target_path.is_symlink():
        if not overwrite:
            raise FileExistsError(
                f"Package destination already exists: '{target_path}'"
            )

        if target_path.is_symlink() or not target_path.is_dir():
            raise NotADirectoryError(
                f"Package destination is not a regular directory: '{target_path}'"
            )

        LOGGER.warning("Removing existing package directory '%s'", target_path)
        shutil.rmtree(target_path)

    LOGGER.debug("Creating package directory '%s'", target_path)

    target_path.mkdir(parents=True, exist_ok=True)

    with open(target_path / "init.luau", "w") as f:
        LOGGER.debug("Generating package `init.luau` source and file")
        f.write(
            generate_package_init_source(
                selection, package_name, author, repository
            )
        )

    LOGGER.debug("Copying over specified modules begin...")
    for mod in selection.values():
        module_target_path = target_path / mod.id

        LOGGER.debug(
            "Copying module directory '%s' ('%s' -> '%s')",
            mod.id,
            mod.source_dir,
            module_target_path,
        )
        shutil.copytree(mod.source_dir, module_target_path, dirs_exist_ok=True)
        os.remove(module_target_path / MODULE_CONFIG_FILE_NAME)

    LOGGER.debug("Adding notices to mirrored package modules begin...")
    for file_path in target_path.rglob("*.luau"):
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


def build_package_from_package(
    package: ConfusionPackage, dst_path: Path
) -> None:
    build_package(
        package.modules,
        dst_path,
        package.name,
        package.author,
        package.repository,
    )
