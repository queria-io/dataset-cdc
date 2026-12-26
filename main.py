"""米国疾病予防管理センター（CDC）のデータパイプライン。

1. places: 地域ごとの健康の推計値（PLACES）を取得して data/ に書く
2. dbt: dbt ビルド
"""

import logging
from pathlib import Path

from dbt.cli.main import dbtRunner

from pipelines import places

logging.basicConfig(level=logging.INFO, format="%(message)s")


def dbt_build():
    dbt = dbtRunner()
    for command in (["deps"], ["build"], ["docs", "generate"]):
        if not dbt.invoke(command).success:
            raise SystemExit(f"dbt {' '.join(command)} failed")


def fetch():
    places.fetch_all(Path("data"))


def main():
    fetch()
    dbt_build()


if __name__ == "__main__":
    main()
