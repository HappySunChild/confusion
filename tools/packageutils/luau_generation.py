from collections.abc import Iterable

from .discovery import TYPES_LUAU_FILE_NAME
from .models import ConfusionModule, ModuleType, ModuleValueSource


def _append_module_section(
    target: list[str],
    label: str,
    lines: Iterable[str],
) -> None:
    ls = tuple(lines)

    if len(ls) == 0:
        return

    target.extend(
        (
            f"-- {label}",
            *ls,
        )
    )


def _gen_require_expr_path(module: ConfusionModule, path: str) -> str:
    return f'require("@self/{module.id}/{path.removesuffix(".luau")}")'


def _gen_require_expr_vs(
    module: ConfusionModule, source: ModuleValueSource
) -> str:
    base_require = _gen_require_expr_path(module, source.path)

    if source.index is None:
        return base_require
    return base_require + f'["{source.index.replace('"', '\\"')}"]'


def _gen_module_type(module: ConfusionModule, type: ModuleType) -> str:
    if type.literal:
        return type.literal
    if type.reference:
        return f"{module.id}.{type.reference}"
    return "unknown"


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
        if module.supplies_types and (
            module.exports.types or module.exports.members
        ):
            _append_module_section(
                type_exports,
                module.name,
                (
                    f"const {module.id} = {_gen_require_expr_path(module, TYPES_LUAU_FILE_NAME)}",
                    *(
                        f"export type {export_name} = {_gen_module_type(module, type)}"
                        for export_name, type in module.exports.types.items()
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
                f"{export_name}: {_gen_module_type(module, member.type)},"
                for export_name, member in module.exports.members.items()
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
    runtime_members_lines: list[str] = []

    for module in selection.values():
        _append_module_section(
            runtime_members_lines,
            module.name,
            (
                (
                    f"{export_name} = {_gen_require_expr_vs(module, member.source)},"
                )
                for export_name, member in module.exports.members.items()
            ),
        )

    return [
        "return {",
        *(f"\t{line}" for line in runtime_members_lines),
        "} :: Confusion",
    ]


def _generate_side_effects(selection: dict[str, ConfusionModule]) -> list[str]:
    sorted_side_effects = sorted(
        (
            (module, side_effect)
            for module in selection.values()
            for side_effect in module.exports.side_effects
        ),
        key=lambda x: x[1].priority,
        reverse=True,
    )
    side_effect_lines: list[str] = [
        _gen_require_expr_path(module, side_effect.path)
        + f" -- {module.name} - {side_effect.priority}"
        for module, side_effect in sorted_side_effects
    ]

    return side_effect_lines


def _generate_module_subsection(
    selection: dict[str, ConfusionModule],
) -> list[str]:
    name_padding = max(len(module.name) for module in selection.values())
    id_padding = max(len(module.id) for module in selection.values()) + 2

    return [
        f"total module count: {len(selection)}",
        "included modules:",
        *(
            f"\t{mod.name:{name_padding}} {f'({mod.id})':{id_padding}} - {mod.description}"
            for mod in selection.values()
        ),
    ]


def generate_package_luau_config_source(
    selection: dict[str, ConfusionModule],
) -> str:
    aliases: dict[str, str] = {}

    for module in selection.values():
        aliases[module.id] = f"./{module.id}"

        if module.aliases:
            aliases.update(
                (alias, f"./{module.id}/{path}")
                for alias, path in module.aliases.items()
            )

    return "return {{\n\tluau = {{\n\t\taliases = {{\n\t\t\t{}\n\t\t}}\n\t}}\n}}".format(
        ",\n\t\t\t".join(f'{name} = "{path}"' for name, path in aliases.items())
    )


def generate_package_init_source(
    selection: dict[str, ConfusionModule],
    name: str,
    author: str,
    repository: str,
) -> str:
    package_header = _generate_package_header(
        name,
        author,
        repository,
        {
            "MODULE STATISTICS": _generate_module_subsection(selection),
        },
    )

    side_effects = _generate_side_effects(selection)
    type_exports = _generate_type_exports(selection)
    confusion_type = _generate_confusion_type(selection)
    runtime_exports = _generate_runtime_exports(selection)

    return f"\n\n{'-' * 60}\n\n".join(
        "\n".join(section).strip()
        for section in (
            package_header,
            type_exports,
            confusion_type,
            side_effects,
            runtime_exports,
        )
        if section
    )
