from pathlib import Path

from packageutils.discovery import discover_available_modules
from packageutils.luau_generation import generate_package_luau_config_source


def main():
    cwd = Path.cwd()
    src_directory = cwd / "src"

    if not src_directory.exists():
        print("idk where the src directory is")
        return

    modules = discover_available_modules(src_directory)

    with open(src_directory / ".config.luau", "w", encoding="utf8") as f:
        f.write(generate_package_luau_config_source(modules))


main()
