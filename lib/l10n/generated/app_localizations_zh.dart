// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appName => 'VI6: GTA 6 秘籍与地图';

  @override
  String get tabHome => '首页';

  @override
  String get tabMap => '地图';

  @override
  String get tabCheats => '秘籍';

  @override
  String get tabSaved => '收藏';

  @override
  String get tabProfile => '我的';

  @override
  String get leonidaGuide => '莱奥尼达攻略';

  @override
  String get searchPlaceholder => '搜索载具、武器、秘籍、地点…';

  @override
  String get exploreLeonida => '探索莱奥尼达';

  @override
  String get exploreLeonidaSub => '点击任意地区直接跳转交互地图';

  @override
  String get openMap => '打开地图';

  @override
  String get catalogue => '图鉴目录';

  @override
  String get catalogueSub => '14大分类 • 莱奥尼达全攻略';

  @override
  String get collected => '已收集';

  @override
  String get saved => '已收藏';

  @override
  String get myPins => '我的标记';

  @override
  String get chapter => '章节';

  @override
  String get cheatCodes => '秘籍代码';

  @override
  String get searchCheatsHint => '搜索秘籍（无敌、通缉、刷车…）';

  @override
  String get trophyFootnote => '秘籍不会保存，且会在本次会话中禁用奖杯。';

  @override
  String get howCheatsWork => '秘籍使用说明';

  @override
  String get copySequence => '复制按键';

  @override
  String get details => '详情';

  @override
  String get myStuff => '我的内容';

  @override
  String get collection => '图鉴进度';

  @override
  String get profileAndSettings => '个人与设置';

  @override
  String get gameSetup => '游戏设置';

  @override
  String get consoleController => '主机手柄';

  @override
  String get editionOwned => '游戏版本';

  @override
  String get protagonistPref => '主角偏好';

  @override
  String get storyProgress => '剧情进度';

  @override
  String get alwaysRevealSpoilers => '始终显示剧透';

  @override
  String get language => '语言';

  @override
  String get systemDefault => '跟随系统';

  @override
  String get communitySpawns => '社区刷新点';

  @override
  String get submitSpawn => '提交地图刷新点';

  @override
  String get mySubmissions => '我的提交';

  @override
  String get appAndData => '应用与数据';

  @override
  String get replayTour => '重看引导';

  @override
  String get resetLocalData => '重置本地数据';

  @override
  String get skipIntro => '跳过';

  @override
  String get continueLabel => '继续';

  @override
  String get startExploring => '开始探索';

  @override
  String get onboardingHeroTitle => '莱奥尼达全览';

  @override
  String get onboardingHeroBody => '刷新点、收集品、秘籍、载具与武器一站掌握。观看短视频即可免费永久解锁进阶功能。';

  @override
  String get onboardingMapTitle => '地图、筛选与自定义标记';

  @override
  String get onboardingMapBody => '自由缩放莱奥尼达全境并随时添加彩色标记。';

  @override
  String get onboardingCollectTitle => '追踪 100% 完成度';

  @override
  String get onboardingCollectBody => '收藏秘籍、载具与野生动物，生成分享卡并开启防剧透。';

  @override
  String get pickYourConsole => '选择主机';

  @override
  String get yourEdition => '你的版本';

  @override
  String get rewardedUnlocksTitle => '免费功能解锁';

  @override
  String get rewardedUnlocksSub => '无需内购 — 观看 3 个可选短视频即可永久解锁';

  @override
  String watchVideoProgress(int watched, int required) {
    return '观看视频 ($watched/$required)';
  }

  @override
  String get unlockedPermanently => '已永久解锁';

  @override
  String get freeLimitReachedTitle => '已达免费上限';

  @override
  String freeLimitReachedBody(int limit, int remaining) {
    return '已达免费上限（$limit个）。再看 $remaining 个可选视频即可永久免费解锁。';
  }

  @override
  String get adPolicyNotice => '100% 自愿：每次观看立即保存进度（0/3 → 3/3），永不过期。';

  @override
  String get adRoutingLabel => '广告网络路由';

  @override
  String get perkUnlimitedSavesTitle => '无限收藏与图鉴追踪';

  @override
  String get perkUnlimitedSavesDesc => '无限收藏载具、武器、刷新点与秘籍（免费：5）';

  @override
  String get perkUnlimitedPinsTitle => '无限个人地图标记';

  @override
  String get perkUnlimitedPinsDesc => '在莱奥尼达地图放置无限彩色标记（免费：3）';

  @override
  String get perkShareCardsTitle => '全息分享卡主题';

  @override
  String get perkShareCardsDesc => '解锁 Ocean Neon 与 Sunset Gold 主题';

  @override
  String get perkMapFiltersTitle => '高级地图筛选与投稿';

  @override
  String get perkMapFiltersDesc => '隐藏已发现点位、高级筛选并添加新点位';

  @override
  String get loadingAd => '正在加载视频…';

  @override
  String get adUnavailable => '暂无可用视频，请检查网络后重试。';

  @override
  String videoProgressSaved(int watched, int required) {
    return '进度已保存！已观看 $watched/$required。';
  }

  @override
  String get perkUnlockedToast => '功能已永久解锁！';

  @override
  String get mapFilters => '地图筛选';

  @override
  String get showAll => '全部显示';

  @override
  String get hideAll => '全部隐藏';

  @override
  String get longPressToPin => '长按添加标记';

  @override
  String get shareCard => '分享卡';

  @override
  String get copyAndShare => '复制并分享';

  @override
  String get spoilerShield => '防剧透保护';

  @override
  String get tapToReveal => '点击查看内容';

  @override
  String get gotIt => '知道了';

  @override
  String get cancel => '取消';

  @override
  String get save => '保存';

  @override
  String get rateTitle => '喜欢 VI6 吗？';

  @override
  String get rateBody => '您的五星好评能帮助更多莱奥尼达玩家发现免费秘籍与地图！';

  @override
  String get rateNow => '五星好评';

  @override
  String get rateLater => '稍后再说';

  @override
  String get rateMenuLabel => '评价 VI6';
}
