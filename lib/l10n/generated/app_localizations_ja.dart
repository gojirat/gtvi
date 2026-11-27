// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appName => 'VI6: GTA 6 チート＆マップ';

  @override
  String get tabHome => 'ホーム';

  @override
  String get tabMap => 'マップ';

  @override
  String get tabCheats => 'チート';

  @override
  String get tabSaved => '保存済み';

  @override
  String get tabProfile => '設定';

  @override
  String get leonidaGuide => 'レオニダ攻略ガイド';

  @override
  String get searchPlaceholder => '車、武器、チート、スポットを検索…';

  @override
  String get exploreLeonida => 'レオニダを探索';

  @override
  String get exploreLeonidaSub => 'エリアをタップしてインタラクティブマップへ';

  @override
  String get openMap => 'マップを開く';

  @override
  String get catalogue => 'カタログ';

  @override
  String get catalogueSub => '14カテゴリー・完全ガイド';

  @override
  String get collected => '収集済み';

  @override
  String get saved => '保存';

  @override
  String get myPins => 'マイピン';

  @override
  String get chapter => 'チャプター';

  @override
  String get cheatCodes => 'チートコード';

  @override
  String get searchCheatsHint => 'チート検索（無敵、手配度、車…）';

  @override
  String get trophyFootnote => 'チートは保存されず、そのセッション中はトロフィーが無効になります。';

  @override
  String get howCheatsWork => 'チートの仕組み';

  @override
  String get copySequence => 'コードをコピー';

  @override
  String get details => '詳細';

  @override
  String get myStuff => 'マイリスト';

  @override
  String get collection => 'コレクション';

  @override
  String get profileAndSettings => 'プロフィール・設定';

  @override
  String get gameSetup => 'ゲーム設定';

  @override
  String get consoleController => 'コンソール';

  @override
  String get editionOwned => 'エディション';

  @override
  String get protagonistPref => '主人公';

  @override
  String get storyProgress => 'ストーリー進行度';

  @override
  String get alwaysRevealSpoilers => 'ネタバレを常に表示';

  @override
  String get language => '言語';

  @override
  String get systemDefault => 'システム標準';

  @override
  String get communitySpawns => 'コミュニティ情報';

  @override
  String get submitSpawn => 'スポットを投稿';

  @override
  String get mySubmissions => '投稿一覧';

  @override
  String get appAndData => 'アプリ・データ';

  @override
  String get replayTour => 'チュートリアルを再再生';

  @override
  String get resetLocalData => 'ローカルデータをリセット';

  @override
  String get skipIntro => 'スキップ';

  @override
  String get continueLabel => '次へ';

  @override
  String get startExploring => '探索を始める';

  @override
  String get onboardingHeroTitle => 'レオニダのすべてを網羅';

  @override
  String get onboardingHeroBody => '出現場所、収集要素、チート、車・武器をひとつに。動画視聴で追加機能を無料解放。';

  @override
  String get onboardingMapTitle => 'マップ・フィルター・自作ピン';

  @override
  String get onboardingMapBody => 'マウント・カラガからレオニダ・キーズまで自由に拡大しピンを配置。';

  @override
  String get onboardingCollectTitle => '100%達成を管理';

  @override
  String get onboardingCollectBody => 'チートや車、野生動物を記録し、ネタバレ防止機能も搭載。';

  @override
  String get pickYourConsole => 'コンソールを選択';

  @override
  String get yourEdition => '所有エディション';

  @override
  String get rewardedUnlocksTitle => '無料アンロック機能';

  @override
  String get rewardedUnlocksSub => '課金不要 — 任意の短い動画を3回視聴で永久解放';

  @override
  String watchVideoProgress(int watched, int required) {
    return '動画を見る ($watched/$required)';
  }

  @override
  String get unlockedPermanently => '永久解放済み';

  @override
  String get freeLimitReachedTitle => '無料上限に達しました';

  @override
  String freeLimitReachedBody(int limit, int remaining) {
    return '無料枠（$limit件）に達しました。あと$remaining回動画を視聴すると永久無料解放されます。';
  }

  @override
  String get adPolicyNotice => '100%任意：動画ごとに進捗が即保存され（0/3→3/3）、期限切れしません。';

  @override
  String get adRoutingLabel => '広告ルーティング';

  @override
  String get perkUnlimitedSavesTitle => '無制限ブックマーク＆収集';

  @override
  String get perkUnlimitedSavesDesc => '車・武器・チートを無制限保存（無料枠：5）';

  @override
  String get perkUnlimitedPinsTitle => '無制限マイマップピン';

  @override
  String get perkUnlimitedPinsDesc => 'レオニダ全域に色分けピンを無制限配置（無料枠：3）';

  @override
  String get perkShareCardsTitle => 'ホログラムシェアカード';

  @override
  String get perkShareCardsDesc => 'Ocean Neon＆Sunset Goldデザインを解放';

  @override
  String get perkMapFiltersTitle => '高度フィルター＆スポット投稿';

  @override
  String get perkMapFiltersDesc => '発見済みを非表示・カスタムスポット追加';

  @override
  String get loadingAd => '動画広告を読み込み中…';

  @override
  String get adUnavailable => '現在利用できる動画がありません。後ほどお試しください。';

  @override
  String videoProgressSaved(int watched, int required) {
    return '進捗を保存しました！（$watched/$required）';
  }

  @override
  String get perkUnlockedToast => '機能が永久に解放されました！';

  @override
  String get mapFilters => 'マップフィルター';

  @override
  String get showAll => 'すべて表示';

  @override
  String get hideAll => 'すべて非表示';

  @override
  String get longPressToPin => '長押しでピン追加';

  @override
  String get shareCard => 'シェアカード';

  @override
  String get copyAndShare => 'コピー＆シェア';

  @override
  String get spoilerShield => 'ネタバレ防止';

  @override
  String get tapToReveal => 'タップして表示';

  @override
  String get gotIt => '了解';

  @override
  String get cancel => 'キャンセル';

  @override
  String get save => '保存';

  @override
  String get rateTitle => 'VI6はいかがですか？';

  @override
  String get rateBody => '★5レビューでレオニダの仲間たちに無料ガイドを広めましょう！';

  @override
  String get rateNow => '★5で評価する';

  @override
  String get rateLater => 'あとで';

  @override
  String get rateMenuLabel => 'VI6を評価';
}
