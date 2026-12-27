# packages

このディレクトリには、[sqlite.org の Download ページ](https://www.sqlite.org/download.html) から取得した sqlite の amalgamation アーカイブ (zip) を配置します。

- ファイル名の例: `sqlite-amalgamation-3460100.zip` (`SQLITE_VERSION_NUMBER` 形式の 7 桁をファイル名に含めること)
- 常に 1 個のみを配置する運用とします。バージョン更新時は、古いアーカイブを削除し、新しいアーカイブに置き換えてください。
- `make` 実行時、`app/sqlite/bin_internal/extract_package.py` がここに配置された zip を自動検出し、`prod/include/`, `prod/libsrc/sqlite3/`, `prod/src/cmd/sqlite3/` へ展開します。
- 万一複数のアーカイブが存在する場合はエラーにはせず、ファイル名のバージョン番号が最も新しいものを自動的に採用し、未採用のアーカイブを削除するよう警告を表示します。
- ダウンロード URL は年別ディレクトリを含むため (例: `https://www.sqlite.org/2024/sqlite-amalgamation-3460100.zip`)、バージョンごとに `download.html` から実際の URL を確認してください。

## 配置しているアーカイブ

- 取得元: <https://www.sqlite.org/2026/sqlite-amalgamation-3550000.zip>
- バージョン: 3.55.0
- SHA-256: `c3408626159420e3096ff78825648787eb92e3e1250ecbae1ea096cfeb1fd782`
- ライセンス: パブリック ドメイン

```sh
sha256sum app/sqlite/packages/sqlite-amalgamation-3550000.zip
```

配布元が公開するハッシュは SHA3-256 です。`openssl dgst -sha3-256 <ファイル>` の結果を、[Download ページ](https://www.sqlite.org/download.html) の値と比べます。  
バージョンを更新するときは、この節のバージョンとハッシュ、ワークスペースの部品の一覧 (`app/c-modernization-kit/external-components.toml`) も同じ内容に更新します。

取得方法や配置手順の詳細は [../README.md](../README.md) を参照してください。
