import type { CapacitorConfig } from '@capacitor/cli';

// appId: com.tokyokoka.mikata — Firebase iOS アプリ登録と一致（GoogleService-Info.plist の BUNDLE_ID）。
// Apple App ID の登録はこれから（登録後に確定）。
const config: CapacitorConfig = {
  appId: 'com.tokyokoka.mikata',
  appName: '東京工科生のミカタ',
  webDir: 'www',
  // 起動時のチラつき対策: WebView 背景は大学テーマ色 #4652A1（上智の色は使わない）。
  backgroundColor: '#4652A1',
  plugins: {
    // Splash hold（上智 round47 形式）: launchShowDuration は省略する
    // （0 にするとプラグインの hold 自体が無効になる事故の型）。
    SplashScreen: {
      launchAutoHide: false,
      backgroundColor: '#4652A1',
      showSpinner: false,
    },
    // プラグインは資格情報の取得だけを担い、サインインは Firebase JS SDK で完了させる。
    FirebaseAuthentication: {
      skipNativeAuth: true,
      providers: ['google.com', 'apple.com'],
    },
    // CapacitorHttp のグローバルパッチは絶対に有効化しない
    // （Firebase Auth の signInWithCredential が壊れた事故の型）。
    // プラグイン API の直接呼び出しは設定なしで可能。
  },
};

export default config;
