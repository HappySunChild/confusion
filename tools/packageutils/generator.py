from collections.abc import Iterable

from .discovery import TYPES_LUAU_FILE_NAME
from .models import ConfusionModule


def _join_sections(*sections: list[str]) -> str:
    return f"\n\n{'-' * 60}\n\n".join(
        "\n".join(section).strip() for section in sections if section
    )


def _determine_provider_module(
    selection: dict[str, ConfusionModule],
) -> ConfusionModule | None:
    # TODO: something more sophisticated
    for mod in selection.values():
        if mod.external.providers is not None:
            return mod


def _append_module_section(
    target: list[str],
    label: str,
    lines: Iterable[str],
) -> None:
    ls = tuple(lines)

    if len(ls) == 0:
        return

    target.extend((f"-- {label}", *ls, ""))


def _generate_external_provisions_header(
    selection: dict[str, ConfusionModule],
) -> tuple[list[str], list[str]]:
    provider_mod = _determine_provider_module(selection)

    if not provider_mod or not provider_mod.external.providers:
        return [], []

    core_external_mod = selection["core_external"]
    providers = provider_mod.external.providers

    scheduler_src = providers.scheduler_source
    logger_src = providers.logger_source
    debugger_src = providers.debugger_source

    return [
        f"{core_external_mod.require('ExternalScheduler')}.set_scheduler({provider_mod.require(scheduler_src)})"
        if scheduler_src
        else "-- no external scheduler",
        f"{core_external_mod.require('ExternalLogger')}.set_logger({provider_mod.require(logger_src)})"
        if logger_src
        else "-- no external logger",
        f"{core_external_mod.require('ExternalDebugger')}.set_debugger({provider_mod.require(debugger_src)})"
        if debugger_src
        else "-- no external debugger",
    ], [
        f"module: {provider_mod.id}",
        f"has scheduler: {'yes' if scheduler_src else 'no'}",
        f"has logger: {'yes' if logger_src else 'no'}",
        f"has debugger: {'yes' if debugger_src else 'no'}",
    ]


def _generate_package_header(
    name: str,
    author: str,
    repository: str,
    subsections: dict[str, Iterable[str]],
) -> list[str]:
    return [
        "--[=[",
        "This package was generated using Confusion's automated packager!",
        f"package: {name}",
        f"author: {author}",
        f"repository: {repository}",
        "",
        *(
            line
            for name, lines in subsections.items()
            for line in (f" {name.upper()} ".center(50, "="), "", *lines, "")
        ),
        "--]=]",
    ]


def _generate_type_exports(selection: dict[str, ConfusionModule]) -> list[str]:
    type_exports: list[str] = []

    for module in selection.values():
        if (
            module.supplies_types and module.exports.types
        ) or module.exports.members:
            _append_module_section(
                type_exports,
                module.name,
                (
                    f"const {module.id} = {module.require(TYPES_LUAU_FILE_NAME)}",
                    *(
                        f"export type {export_name} = {module.id}.{item.internal_name}"
                        for export_name, item in module.exports.types.items()
                    ),
                ),
            )

    return type_exports


def _generate_confusion_type(
    selection: dict[str, ConfusionModule],
) -> list[str]:
    type_members: list[str] = []

    for module in selection.values():
        _append_module_section(
            type_members,
            module.name,
            (
                f"{export_name}: {item.type},"
                for export_name, item in module.exports.members.items()
            ),
        )

    return [
        "export type Confusion = {",
        *(f"\t{line}" for line in type_members),
        "}",
    ]


def _generate_runtime_exports(
    selection: dict[str, ConfusionModule],
) -> list[str]:
    runtime_members: list[str] = []

    for module in selection.values():
        _append_module_section(
            runtime_members,
            module.name,
            (
                (f"{export_name} = {module.require(item.source)},")
                for export_name, item in module.exports.members.items()
            ),
        )

    return [
        "return {",
        *(f"\t{line}" for line in runtime_members),
        "} :: Confusion",
    ]


def _generate_side_effects(selection: dict[str, ConfusionModule]) -> list[str]:
    side_effects: list[str] = []

    for module in selection.values():
        _append_module_section(
            side_effects,
            module.name,
            (
                module.require(side_effect.source)
                for side_effect in sorted(
                    module.exports.side_effects,
                    key=lambda x: x.priority,
                    reverse=True,
                )
            ),
        )

    return side_effects


def generate_package_init_source(
    selection: dict[str, ConfusionModule],
    name: str,
    author: str,
    repository: str,
) -> str:
    module_header_subsection: list[str] = [
        f"total module count: {len(selection)}",
        "included modules:",
        *(
            f"\t{mod.name:20} {f'({mod.id})':20} - {mod.description}"
            for mod in selection.values()
        ),
    ]

    external_provisions, external_subsection = (
        _generate_external_provisions_header(selection)
    )

    package_header = _generate_package_header(
        name,
        author,
        repository,
        {
            "MODULE STATISTICS": module_header_subsection,
            "EXTERNAL STATISTICS": external_subsection,
        },
    )

    side_effects = _generate_side_effects(selection)
    type_exports = _generate_type_exports(selection)
    confusion_type = _generate_confusion_type(selection)
    runtime_exports = _generate_runtime_exports(selection)

    return _join_sections(
        package_header,
        type_exports,
        confusion_type,
        side_effects,
        external_provisions,
        runtime_exports,
    )
