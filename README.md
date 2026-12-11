# linux-lab

「Linux 入門 〜コマンド・権限・SSH・ログ、現場で最初に必要な基本を手を動かして学ぶ〜」の練習の環境です（GitHub Codespaces）。

## 開き方
このリポジトリの「Code」→「Codespaces」→「Create codespace on main」。「フォルダーを信頼して続行」を押すと、ターミナルが開きます。

## 中身
| 機械 | 役目 |
|---|---|
| `pc` | 練習用の Linux（AlmaLinux 10）。ターミナルはここで開きます |
| `web01` | 社内サーバー（AlmaLinux 10）。第6章から `ssh` で入ります |

- ユーザーはどちらも `student`、パスワードは `linuxlab` です（練習用。`sudo` でも聞かれます）。
- 教材は、どちらの機械もホームの `materials` に入っています（元は、このリポジトリの [materials](materials/)）。
- 使い終わったら Codespace を止めてください（無料枠の時間を使い切らないため）。
