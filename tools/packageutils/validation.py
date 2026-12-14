import logging

from .models import ConfusionModule

logger = logging.getLogger(__name__)


class ModulesValidationException(Exception):
    pass


class MissingModuleDirectoryException(ModulesValidationException):
    pass


class MissingRequiredModulesException(ModulesValidationException):
    pass


def validate_modules(modules: dict[str, ConfusionModule]) -> None:
    logger.debug("Validating module selection...")

    missing_modules: set[str] = set()

    for module_id, module in modules.items():
        if module_id != module.id:
            raise ModulesValidationException("Non-matching module ids")

        if not module.source_dir.exists():
            raise MissingModuleDirectoryException(module.source_dir)

        # this warning may be removed in the future at some point, if i feel like allowing types to be exported from other files
        if not module.supplies_types and len(module.exports.types) > 0:
            raise ModulesValidationException(
                "Module exports types without a `types.luau`"
            )

        for required_module_id in module.dependencies:
            if required_module_id not in modules:
                missing_modules.add(required_module_id)

        for name, export_member in module.exports.members.items():
            export_source_path = module.source_dir / export_member.source.path
            if not export_source_path.is_file():
                raise ModulesValidationException(
                    f"Module '{module_id}' export member '{name}' points to an invalid/missing source file: '{export_source_path}'"
                )

        for side_effect in module.exports.side_effects:
            side_effect_source_path = module.source_dir / side_effect.path
            if not side_effect_source_path.is_file():
                raise ModulesValidationException(
                    f"Module '{module_id}' side effect '{side_effect.path}' points to an invalid/missing source file: '{side_effect_source_path}'"
                )

    if len(missing_modules) > 0:
        raise MissingRequiredModulesException(missing_modules)
