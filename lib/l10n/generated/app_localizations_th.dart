// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class AppLocalizationsTh extends AppLocalizations {
  AppLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get appName => 'VI6: สูตร & แผนที่ GTA 6';

  @override
  String get tabHome => 'หน้าหลัก';

  @override
  String get tabMap => 'แผนที่';

  @override
  String get tabCheats => 'สูตรโกง';

  @override
  String get tabSaved => 'บันทึก';

  @override
  String get tabProfile => 'โปรไฟล์';

  @override
  String get leonidaGuide => 'คู่มือลีโอนิดา';

  @override
  String get searchPlaceholder => 'ค้นหารถ ปืน สูตร จุดเกิด พื้นที่…';

  @override
  String get exploreLeonida => 'สำรวจลีโอนิดา';

  @override
  String get exploreLeonidaSub => 'แตะพื้นที่เพื่อเปิดบนแผนที่แบบโต้ตอบ';

  @override
  String get openMap => 'เปิดแผนที่';

  @override
  String get catalogue => 'หมวดหมู่';

  @override
  String get catalogueSub => '14 หมวดหมู่ • คู่มือครบจบในแอปเดียว';

  @override
  String get collected => 'สะสมแล้ว';

  @override
  String get saved => 'บันทึกแล้ว';

  @override
  String get myPins => 'หมุดของฉัน';

  @override
  String get chapter => 'บทที่';

  @override
  String get cheatCodes => 'สูตรโกงเกม';

  @override
  String get searchCheatsHint => 'ค้นหาสูตร (อมตะ ตำรวจ รถ…)';

  @override
  String get trophyFootnote =>
      'สูตรโกงจะไม่ถูกบันทึกและปิดถ้วยรางวัลในเซสชันนี้';

  @override
  String get howCheatsWork => 'วิธีใช้สูตรโกง';

  @override
  String get copySequence => 'คัดลอกสูตร';

  @override
  String get details => 'รายละเอียด';

  @override
  String get myStuff => 'คลังของฉัน';

  @override
  String get collection => 'คอลเลกชัน';

  @override
  String get profileAndSettings => 'โปรไฟล์และตั้งค่า';

  @override
  String get gameSetup => 'ตั้งค่าเกม';

  @override
  String get consoleController => 'คอนโซล / จอย';

  @override
  String get editionOwned => 'เวอร์ชันเกม';

  @override
  String get protagonistPref => 'ตัวละครหลัก';

  @override
  String get storyProgress => 'ความคืบหน้าเนื้อเรื่อง';

  @override
  String get alwaysRevealSpoilers => 'แสดงสปอยล์เสมอ';

  @override
  String get language => 'ภาษา';

  @override
  String get systemDefault => 'ตามระบบ';

  @override
  String get communitySpawns => 'จุดเกิดจากชุมชน';

  @override
  String get submitSpawn => 'เพิ่มจุดเกิดบนแผนที่';

  @override
  String get mySubmissions => 'จุดที่ฉันส่ง';

  @override
  String get appAndData => 'แอปและข้อมูล';

  @override
  String get replayTour => 'ดูแนะนำแอปอีกครั้ง';

  @override
  String get resetLocalData => 'รีเซ็ตข้อมูลในเครื่อง';

  @override
  String get skipIntro => 'ข้าม';

  @override
  String get continueLabel => 'ดำเนินการต่อ';

  @override
  String get startExploring => 'เริ่มสำรวจ';

  @override
  String get onboardingHeroTitle => 'ครบทุกอย่างในลีโอนิดา';

  @override
  String get onboardingHeroBody =>
      'จุดเกิด ของสะสม สูตร รถ และอาวุธในแอปเดียว ปลดล็อกฟีเจอร์เพิ่มฟรีด้วยการดูวิดีโอ';

  @override
  String get onboardingMapTitle => 'แผนที่ ตัวกรอง และหมุดส่วนตัว';

  @override
  String get onboardingMapBody =>
      'ซูมแผนที่ลีโอนิดาและปักหมุดสีส่วนตัวได้ทุกจุด';

  @override
  String get onboardingCollectTitle => 'ติดตามครบ 100%';

  @override
  String get onboardingCollectBody =>
      'บันทึกสูตร รถ สัตว์ป่า สร้างการ์ดแชร์ และกันสปอยล์';

  @override
  String get pickYourConsole => 'เลือกคอนโซล';

  @override
  String get yourEdition => 'เวอร์ชันของคุณ';

  @override
  String get rewardedUnlocksTitle => 'ปลดล็อกฟรีด้วยวิดีโอ';

  @override
  String get rewardedUnlocksSub =>
      'ไม่ต้องซื้อ — ดูวิดีโอสั้น 3 ครั้งเพื่อปลดล็อกถาวร';

  @override
  String watchVideoProgress(int watched, int required) {
    return 'ดูวิดีโอ ($watched/$required)';
  }

  @override
  String get unlockedPermanently => 'ปลดล็อกถาวรแล้ว';

  @override
  String get freeLimitReachedTitle => 'ครบโควต้าฟรีแล้ว';

  @override
  String freeLimitReachedBody(int limit, int remaining) {
    return 'ถึงขีดจำกัดฟรี ($limit) แล้ว ดูวิดีโอสั้นอีก $remaining ครั้งเพื่อปลดล็อกถาวรฟรี';
  }

  @override
  String get adPolicyNotice =>
      'เลือกได้ 100%: บันทึกความคืบหน้าทันทีหลังดูแต่ละวิดีโอ (0/3 → 3/3)';

  @override
  String get adRoutingLabel => 'เส้นทางเครือข่ายโฆษณา';

  @override
  String get perkUnlimitedSavesTitle => 'บันทึกและสะสมไม่จำกัด';

  @override
  String get perkUnlimitedSavesDesc =>
      'บันทึกรถ ปืน จุดเกิด และสูตรไม่จำกัด (ฟรี: 5)';

  @override
  String get perkUnlimitedPinsTitle => 'ปักหมุดแผนที่ไม่จำกัด';

  @override
  String get perkUnlimitedPinsDesc =>
      'ปักหมุดส่วนตัวไม่จำกัดทั่วลีโอนิดา (ฟรี: 3)';

  @override
  String get perkShareCardsTitle => 'การ์ดแชร์แบบโฮโลแกรม';

  @override
  String get perkShareCardsDesc => 'ปลดล็อกธีม Ocean Neon และ Sunset Gold';

  @override
  String get perkMapFiltersTitle => 'ตัวกรองขั้นสูง & ส่งจุดเกิด';

  @override
  String get perkMapFiltersDesc =>
      'ซ่อนจุดที่เจอแล้ว กรองละเอียด และเพิ่มจุดใหม่';

  @override
  String get loadingAd => 'กำลังโหลดวิดีโอ…';

  @override
  String get adUnavailable => 'ยังไม่มีวิดีโอในขณะนี้ กรุณาลองใหม่';

  @override
  String videoProgressSaved(int watched, int required) {
    return 'บันทึกแล้ว! ดูไปแล้ว $watched/$required วิดีโอ';
  }

  @override
  String get perkUnlockedToast => 'ปลดล็อกฟีเจอร์ถาวรแล้ว!';

  @override
  String get mapFilters => 'ตัวกรองแผนที่';

  @override
  String get showAll => 'แสดงทั้งหมด';

  @override
  String get hideAll => 'ซ่อนทั้งหมด';

  @override
  String get longPressToPin => 'กดค้างเพื่อปักหมุด';

  @override
  String get shareCard => 'การ์ดแชร์';

  @override
  String get copyAndShare => 'คัดลอกและแชร์';

  @override
  String get spoilerShield => 'กันสปอยล์';

  @override
  String get tapToReveal => 'แตะเพื่อเปิดดู';

  @override
  String get gotIt => 'เข้าใจแล้ว';

  @override
  String get cancel => 'ยกเลิก';

  @override
  String get save => 'บันทึก';

  @override
  String get rateTitle => 'ชอบแอป VI6 ไหม?';

  @override
  String get rateBody =>
      'รีวิว 5 ดาวของคุณช่วยให้ผู้เล่นลีโอนิดาคนอื่นค้นพบคู่มือฟรี!';

  @override
  String get rateNow => 'ให้คะแนน 5 ดาว';

  @override
  String get rateLater => 'ไว้ทีหลัง';

  @override
  String get rateMenuLabel => 'ให้คะแนน VI6';
}
