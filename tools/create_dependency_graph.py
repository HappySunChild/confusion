import pathlib
from collections import Counter

from packageutils import ConfusionModule, discover_available_modules
from pyvis.network import Network

net = Network(directed=True, notebook=False)

mods = [
    mod for mod in discover_available_modules(pathlib.Path("../src")).values()
]
mod_weights: Counter[str] = Counter(
    module_id for mod in mods for module_id in (mod.id, *mod.dependencies)
)


def get_color(module: ConfusionModule) -> str:
    return f"#{abs(hash(module.id)) % 16777215:x}"


net.add_nodes(
    [mod.id for mod in mods],
    label=[mod.name for mod in mods],
    color=[get_color(mod) for mod in mods],
    mass=[mod_weights[mod.id] * 5 for mod in mods],
    value=[mod_weights[mod.id] * 10 for mod in mods],
)

for mod in mods:
    color = abs(hash(mod.id)) % 16777215

    for other_mod in mod.dependencies:
        net.add_edge(other_mod, mod.id, color=color)


net.save_graph("out/graph.html")
