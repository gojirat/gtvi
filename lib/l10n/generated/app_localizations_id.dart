// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appName => 'VI6: Cheat & Peta GTA 6';

  @override
  String get tabHome => 'Beranda';

  @override
  String get tabMap => 'Peta';

  @override
  String get tabCheats => 'Cheat';

  @override
  String get tabSaved => 'Tersimpan';

  @override
  String get tabProfile => 'Profil';

  @override
  String get leonidaGuide => 'PANDUAN LEONIDA';

  @override
  String get searchPlaceholder => 'Cari kendaraan, senjata, cheat, lokasi…';

  @override
  String get exploreLeonida => 'Jelajahi Leonida';

  @override
  String get exploreLeonidaSub =>
      'Ketuk wilayah mana saja untuk langsung ke peta';

  @override
  String get openMap => 'Buka Peta';

  @override
  String get catalogue => 'Katalog';

  @override
  String get catalogueSub => '14 kategori • Panduan lengkap Leonida';

  @override
  String get collected => 'Terkumpul';

  @override
  String get saved => 'Tersimpan';

  @override
  String get myPins => 'Pin Saya';

  @override
  String get chapter => 'Bab';

  @override
  String get cheatCodes => 'KODE CHEAT';

  @override
  String get searchCheatsHint => 'Cari cheat (kebal, polisi, mobil…)';

  @override
  String get trophyFootnote =>
      'Cheat tidak tersimpan dan menonaktifkan trofi selama sesi.';

  @override
  String get howCheatsWork => 'CARA KERJA CHEAT';

  @override
  String get copySequence => 'Salin kode';

  @override
  String get details => 'Detail';

  @override
  String get myStuff => 'KOLEKSI SAYA';

  @override
  String get collection => 'Koleksi';

  @override
  String get profileAndSettings => 'PROFIL & PENGATURAN';

  @override
  String get gameSetup => 'Pengaturan Game';

  @override
  String get consoleController => 'Konsol / Kontroler';

  @override
  String get editionOwned => 'Edisi Game';

  @override
  String get protagonistPref => 'Protagonis';

  @override
  String get storyProgress => 'Progres Cerita';

  @override
  String get alwaysRevealSpoilers => 'Selalu tampilkan spoiler';

  @override
  String get language => 'Bahasa';

  @override
  String get systemDefault => 'Default Sistem';

  @override
  String get communitySpawns => 'Lokasi Komunitas';

  @override
  String get submitSpawn => 'Kirim Lokasi Spawn';

  @override
  String get mySubmissions => 'Kiriman Saya';

  @override
  String get appAndData => 'Aplikasi & Data';

  @override
  String get replayTour => 'Ulangi Tur Sambutan';

  @override
  String get resetLocalData => 'Reset Data Lokal';

  @override
  String get skipIntro => 'Lewati';

  @override
  String get continueLabel => 'LANJUT';

  @override
  String get startExploring => 'MULAI JELAJAH';

  @override
  String get onboardingHeroTitle => 'SEMUA DI LEONIDA';

  @override
  String get onboardingHeroBody =>
      'Lokasi spawn, item koleksi, cheat, mobil & senjata dalam satu aplikasi. Buka fitur ekstra gratis via video.';

  @override
  String get onboardingMapTitle => 'PETA, FILTER & PIN PRIBADI';

  @override
  String get onboardingMapBody =>
      'Zoom peta Leonida dari Mount Kalaga hingga Leonida Keys dan pasang pin warna-warni.';

  @override
  String get onboardingCollectTitle => 'LACAK 100% PROGRES';

  @override
  String get onboardingCollectBody =>
      'Simpan cheat, mobil, satwa liar, buat kartu koleksi & aktifkan pelindung spoiler.';

  @override
  String get pickYourConsole => 'PILIH KONSOL';

  @override
  String get yourEdition => 'EDISI KAMU';

  @override
  String get rewardedUnlocksTitle => 'BUKA FITUR GRATIS';

  @override
  String get rewardedUnlocksSub =>
      'Tanpa bayar — tonton 3 video singkat opsional untuk buka permanen';

  @override
  String watchVideoProgress(int watched, int required) {
    return 'Tonton video ($watched/$required)';
  }

  @override
  String get unlockedPermanently => 'Terbuka Permanen';

  @override
  String get freeLimitReachedTitle => 'Batas Gratis Tercapai';

  @override
  String freeLimitReachedBody(int limit, int remaining) {
    return 'Batas gratis ($limit) tercapai. Tonton $remaining video singkat opsional untuk buka permanen gratis.';
  }

  @override
  String get adPolicyNotice =>
      '100% opsional: progres langsung tersimpan tiap video (0/3 → 3/3) dan tidak kedaluwarsa.';

  @override
  String get adRoutingLabel => 'Rute Jaringan Iklan';

  @override
  String get perkUnlimitedSavesTitle => 'Simpan & Koleksi Tanpa Batas';

  @override
  String get perkUnlimitedSavesDesc =>
      'Simpan kendaraan, senjata, lokasi & cheat tanpa batas (gratis: 5)';

  @override
  String get perkUnlimitedPinsTitle => 'Pin Peta Pribadi Tanpa Batas';

  @override
  String get perkUnlimitedPinsDesc =>
      'Pasang pin warna-warni tanpa batas di peta Leonida (gratis: 3)';

  @override
  String get perkShareCardsTitle => 'Desain Kartu Foil';

  @override
  String get perkShareCardsDesc =>
      'Buka tema Ocean Neon & Sunset Gold untuk kartu bagikan';

  @override
  String get perkMapFiltersTitle => 'Filter Peta Pro & Kirim Lokasi';

  @override
  String get perkMapFiltersDesc =>
      'Sembunyikan yang ditemukan, filter lanjutan & kirim spawn baru';

  @override
  String get loadingAd => 'Memuat iklan video…';

  @override
  String get adUnavailable =>
      'Video belum tersedia saat ini. Coba lagi sebentar.';

  @override
  String videoProgressSaved(int watched, int required) {
    return 'Progres tersimpan! $watched/$required video ditonton.';
  }

  @override
  String get perkUnlockedToast => 'Fitur terbuka permanen!';

  @override
  String get mapFilters => 'FILTER PETA';

  @override
  String get showAll => 'Tampilkan Semua';

  @override
  String get hideAll => 'Sembunyikan Semua';

  @override
  String get longPressToPin => 'Tekan lama untuk pin';

  @override
  String get shareCard => 'KARTU BAGIKAN';

  @override
  String get copyAndShare => 'SALIN & BAGIKAN';

  @override
  String get spoilerShield => 'PELINDUNG SPOILER';

  @override
  String get tapToReveal => 'Ketuk untuk melihat';

  @override
  String get gotIt => 'MENGERTI';

  @override
  String get cancel => 'Batal';

  @override
  String get save => 'SIMPAN';

  @override
  String get rateTitle => 'Suka dengan VI6?';

  @override
  String get rateBody =>
      'Ulasan bintang 5 kamu membantu pemain Leonida lainnya!';

  @override
  String get rateNow => 'Beri Bintang 5';

  @override
  String get rateLater => 'Nanti Saja';

  @override
  String get rateMenuLabel => 'Beri Nilai VI6';
}
