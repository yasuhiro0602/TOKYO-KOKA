# 東京工科生のミカタ 初回パッケージ — 状態（2026-12-31・最終版）

**現行パッケージ: `tokyo-koka-native-first-20261231-v2.zip`（これが最終・現行）**
**旧パッケージ `tokyo-koka-native-first-20261231.zip`（仮パッケージ）は使用禁止（do-not-use）。**

## 最終化で確定したこと（全て実物確認済み・机上）
- Apple: App ID com.tokyokoka.mikata（Sign In with Apple primary）作成済み
- プロファイル "Tokyo Koka Mikata App Store" 発行済み（Team 58RP7QNSTN、App Store用）
  - pbxproj の PROVISIONING_PROFILE_SPECIFIER と workflow の PROFILE_NAME は
    この確定名で一致（仮置き表記は残っていない）
  - プロファイル内の証明書と secrets-kit の distribution.p12 内の証明書は
    フィンガープリント一致を確認済み
- ASC アプリ「東京工科生のミカタ」作成済み（App ID 6854558581、SKU tokyo-koka-mikata）
  - version.json の storeUrl に https://apps.apple.com/app/id6854558581 を設定済み
    （stage2/version.json と同梱 version.json の両方）
- Secrets キット（tokyo-koka-secrets-kit.zip）: register-secrets.ps1 は
  Tokyo_Koka_Mikata_App_Store.mobileprovision を読み
  BUILD_PROVISION_PROFILE_BASE64 を登録する流れで、プロファイル込みで完走する形
- 監査: audit_native_vs_sophia hard 0 維持 / audit_residue は最終形で再実行し
  全件分類済み（コメント類＋学事暦の正当日付のみ、表示・機能残留0）

## 組み立て済み（机上検証済み）
- アイコン: 本番 icon-512 を 1024×1024 に拡大のみで原版化し @capacitor/assets で
  AppIcon セット生成（構図・ロゴ変更なし）。スプラッシュ: 本番 splash.jpg を
  2732×2732 化して Splash.imageset 生成（注記の焼き込みなし、目視確認済み）
- sync-www.sh: repo 配置形（ルート集約）と作業コピー形の両対応。
  どちらの形でも完走し www ⇔ ios/App/App/public の全ファイル MD5 一致を実測
- 週目表示・学事暦（公式学年暦反映、休みの週を数えない、科目回数キャップ）は机上検証のみ

## まだ終わっていないこと（残作業）
- Firebase: APIキーHTTPリファラ追加（capacitor://localhost 等＋本番ドメイン）、
  Auth 承認ドメイン追加、firestore.rules 公開、
  Apple プロバイダへの Team/Key/.p8 保存（所有者作業）
- Web 本番デプロイ（本番の正本特定が先。第2段階レポート §2 参照）
- **ログイン（Google/Apple）は実機未検証**。ジオフェンス半径・自動出席も実機未検証
