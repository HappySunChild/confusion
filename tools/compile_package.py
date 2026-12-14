import argparse
import logging
import sys
import tomllib
from pathlib import Path

from packageutils import (
    ModulesValidationException,
    build_package,
    discover_available_modules,
    luau_generation,
    validate_modules,
)

parser = argparse.ArgumentParser(description="Confusion's automatic packager")
parser.add_argument(
    "package_config_path", help="the path to the package configuration file"
)
parser.add_argument(
    "output_dir",
    help="the directory to put the final compiled package within",
)
parser.add_argument(
    "--confusion_source_dir",
    default=str(Path(__file__).parent.parent / "src"),
    help="the directory to collect modules from, defaults to '../../src' relative to this python file",
)
parser.add_argument(
    "-v",
    "--verbose",
    default=False,
    action=argparse.BooleanOptionalAction,
)
parser.add_argument(
    "-f", "--overwrite", default=True, action=argparse.BooleanOptionalAction
)
parser.add_argument(
    "-dc", "--dry-check", default=False, action=argparse.BooleanOptionalAction
)
parser.add_argument(
    "--print-source", default=False, action=argparse.BooleanOptionalAction
)

args = parser.parse_args()

package_config_path = Path(args.package_config_path).resolve()
output_dir = Path(args.output_dir).resolve()

LOGGER = logging.getLogger(__name__)

logging.basicConfig(
    level=logging.DEBUG if args.verbose else logging.INFO,
    format="[%(levelname)s] %(message)s",
)

with open(package_config_path, "rb") as f:
    data = tomllib.load(f)

package_name: str = data["name"]
package_author: str = data["author"]
package_repository: str = data["repository"]
package_modules: list[str] = data["modules"]

all_modules = discover_available_modules(Path(args.confusion_source_dir))
specified_modules = dict(
    sorted(
        (mod_id, mod)
        for (mod_id, mod) in all_modules.items()
        if mod_id in package_modules
    )
)

if args.print_source:
    source = luau_generation.generate_package_init_source(
        specified_modules, package_name, package_author, package_repository
    )
    print(source, flush=True)

if args.dry_check:
    try:
        validate_modules(specified_modules)
        LOGGER.info("Check succeeded!")
    except ModulesValidationException as e:
        LOGGER.error("Check failed: %s", e)

    sys.exit()

build_package(
    specified_modules,
    output_dir,
    package_name,
    package_author,
    package_repository,
    overwrite=args.overwrite,
)

LOGGER.info("Package built successfully!")
