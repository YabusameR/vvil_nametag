# vvil_nametag

近くのプレイヤーの頭の上に、キャラクターの名前だけを出す FiveM リソースです。サーバー ID やアカウント名は出しません。

[English](#english)

## できること

- 近くの人の頭の上にキャラ名を出す（距離、壁越しに出すか、大きさを設定）
- /names で自分の画面だけオン・オフ（設定は保存）
- 入った・出たのお知らせをキャラ名でチャットに出す
- ほかのリソースから、名前の前に色付きのマークを付けられる（例: 会員ランク）
- 日本語の名前用に、フォントの名前を設定できる

## 必要なもの

- qbx_core / qb-core / es_extended のどれか（自動で見分けます）

## 入れ方

1. `vvil_nametag` フォルダを `resources` に入れます
2. `server.cfg` に `ensure vvil_nametag` を足します
3. `config.lua` で言語（`Config.Locale = 'ja'`）と設定を変えます

## コマンド

| コマンド | 内容 |
| --- | --- |
| `/names` | 頭の上の名前を出す・消す |

## メモ

名前の前のマークは、プレイヤーのステートバッグ `vvil_tier` に `{ mark = '◆', color = '#F2C230' }` を入れると出ます（名前は `Config.PrefixState` で変えられます）。GTA のフォントには日本語がないので、日本語の名前を出すにはフォントのリソースを入れて `Config.Font` に名前を書いてください。

## ライセンス

MIT

---

## English

A FiveM resource that shows only the character name above nearby players. No server id, no account name.

### Features

- Character names above nearby players (distance, line of sight and size are configurable)
- /names toggles them on your own screen (saved)
- Join/leave chat messages with the character name
- Other resources can add a colored mark before the name (for example a membership rank)
- A font setting for names the game font cannot draw (such as Japanese)

### Requirements

- qbx_core, qb-core or es_extended (detected automatically)

### Installation

1. Put the `vvil_nametag` folder in `resources`
2. Add `ensure vvil_nametag` to `server.cfg`
3. Set the language and options in `config.lua`

### Commands

| Command | What it does |
| --- | --- |
| `/names` | Toggle name tags |

### Notes

To show a mark before a name, set the player state bag `vvil_tier` to `{ mark = '◆', color = '#F2C230' }` (the bag name is `Config.PrefixState`). GTA's fonts have no Japanese; for Japanese names stream a font resource and set `Config.Font`.

### License

MIT
