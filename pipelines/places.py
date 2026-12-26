"""CDC の PLACES（地域ごとの健康の推計値）を data.cdc.gov の API から取得する。

1 つのデータセットが約 300 万行あり、まとめて取ると途中で切れることがあるので、
地域の種類と指標ごとに分けて取る。件数の一覧も取り、dbt のテストで取りこぼしを確かめる。
"""

import csv
import io
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
from urllib.parse import urlencode

from shared.fetch import download, fetch, write_atomic

USER_AGENT = "dataset-cdc"
# PLACES 2025 年公表分のデータセット ID。次の年の公表分は ID が変わる
DATASETS = {
    "county": "swc5-untb",
    "place": "eav7-hnsx",
    "tract": "cwsq-ngmh",
    "zip_code_area": "qnzd-25i4",
}
COLUMNS = (
    "year,locationid,locationname,totalpopulation,totalpop18plus,category,measureid,measure,"
    "short_question_text,data_value_unit,datavaluetypeid,data_value,low_confidence_limit,"
    "high_confidence_limit,data_value_footnote"
)
# API の既定は 1,000 行。1 指標の行数（最大で約 6 万）より大きくする
LIMIT = 1_000_000


def url(dataset_id: str, **query: str | int) -> str:
    params = urlencode({f"${key}": value for key, value in query.items()})
    return f"https://data.cdc.gov/resource/{dataset_id}.csv?{params}"


def columns(area_level: str) -> str:
    return COLUMNS + ",countyname" if area_level == "tract" else COLUMNS


def fetch_counts(out: Path, area_level: str) -> list[tuple[str, str]]:
    """指標ごとの行数を書き、(地域の種類, 指標) の一覧を返す。"""
    query = url(
        DATASETS[area_level],
        select="measureid,count(*) as row_count",
        group="measureid",
        order="measureid",
        limit=LIMIT,
    )
    body = fetch(query, user_agent=USER_AGENT)
    write_atomic(out / "counts" / f"{area_level}.csv", body)
    return [(area_level, row["measureid"]) for row in csv.DictReader(io.StringIO(body.decode()))]


def fetch_measure(out: Path, area_level: str, measure_id: str) -> None:
    query = url(
        DATASETS[area_level],
        select=columns(area_level),
        where=f"measureid='{measure_id}'",
        limit=LIMIT,
    )
    download(query, out / "estimates" / area_level / f"{measure_id}.csv", user_agent=USER_AGENT, timeout=300)


def fetch_all(out: Path) -> None:
    for directory in ["counts", *(f"estimates/{level}" for level in DATASETS)]:
        (out / directory).mkdir(parents=True, exist_ok=True)
    targets = [target for level in DATASETS for target in fetch_counts(out, level)]
    with ThreadPoolExecutor(8) as executor:
        list(executor.map(lambda target: fetch_measure(out, *target), targets))
