# Elixir / OTP の監督カウンター

5つのタスクが一つの GenServer に加算を依頼します。合計値を読み、Supervisor を通じて子を停止・再起動し、新しい子の初期値を確認します。

## 起動

Nix の flakes を有効にした環境で、このディレクトリから実行します。初回はツールや依存パッケージをダウンロードします。

```sh
nix develop
task setup
task run
```

端末に `total=15`、続いて `after_restart=0` と表示されて終了します。`task shell` で `Tally.Counter.add(Tally.Counter, 4)` と `Tally.Counter.value(Tally.Counter)` を順に試せます。

## 動作確認

```sh
nix develop -c task test
```

上のコマンドは `task setup` の後で実行します。[GenServer と Supervisor](lib/tally.ex) · [実行例](demo.exs) · [並行テスト](test/tally_test.exs) · [GenServer 公式](https://hexdocs.pm/elixir/GenServer.html)
