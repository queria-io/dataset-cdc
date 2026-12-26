# ビルドと更新

データセットの概要は [README.md](README.md) にあります。ここにはこのリポジトリでデータセットをビルド・更新する手順を書きます。

```bash
git clone https://github.com/queria-io/dataset-shared.git shared  # 更新は git -C shared pull
uv sync
uv run python -c "import main; main.fetch()"
uv run dbt build --profiles-dir ci   # 公開しないビルド
scripts/build.sh                     # ビルドして Queria に公開する
```

取得するファイルは合わせて約 1.1 GB です。

## 次の年の公表分に替える

PLACES は年に 1 回公表され、公表ごとにデータセットの ID が変わります。`pipelines/places.py` の `DATASETS`、`prevalence_by_area` の出典 URL、説明に書いた年・指標の数・値の無い州を直します。
