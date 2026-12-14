import json
from pathlib import Path

import toml

target_dir = Path("./src").resolve()

for path in target_dir.iterdir():
    if not path.is_dir():
        continue

    json_config_path = path / "module.json"

    if not json_config_path.is_file():
        continue

    with open(json_config_path, "r") as json_f:
        loaded = json.load(json_f)

    del loaded["$schema"]

    with open(path / "module.toml", "w") as toml_f:
        toml.dump(loaded, toml_f)
