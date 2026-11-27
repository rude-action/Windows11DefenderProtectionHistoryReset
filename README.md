# Win11 Protection History Cleanup

Windows 11 の Microsoft Defender「保護履歴」（Protection History）を、次回再起動時に自動的にクリアするバッチスクリプトです。

## 何をするか

`junkdump.bat` を管理者として実行すると、以下を削除するスケジュールタスク `DefenderHistoryCleanup` を作成します。

- `C:\ProgramData\Microsoft\Windows Defender\Quarantine` （検疫フォルダ）
- `C:\ProgramData\Microsoft\Windows Defender\Scans\History\Service` （保護履歴）
- `C:\ProgramData\Microsoft\Windows Defender\Scans\mpenginedb.db*` （履歴用 DB）

タスクは SYSTEM 権限で、次回起動時（ONSTART）に 1 回実行されます。実行後に再起動を促すプロンプトが表示され、`Y` を選ぶと即時再起動します。

## 使い方

1. `junkdump.bat` を右クリック → **「管理者として実行」**
2. タスク作成後、再起動するか尋ねられるので `Y` / `N` を入力
3. 再起動後に Windows セキュリティの「保護履歴」がクリアされます

## 注意事項

- **管理者権限が必要です。** 権限がない場合はエラーを表示して終了します。
- 検疫されたファイルは完全に削除されるため、誤検知を復元したい場合は**実行前に**「保護履歴」から復元してください。
- 履歴クリア後、既存の検出記録は表示されなくなります（Defender の保護機能そのものには影響しません）。

## タスクの削除（元に戻す場合）

```cmd
schtasks /delete /tn "DefenderHistoryCleanup" /f
```
