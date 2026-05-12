// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appTitle => 'Pemantauan Hutan Digital';

  @override
  String get btnLogin => 'Masuk';

  @override
  String get btnRegister => 'Daftar';

  @override
  String get btnShare => 'Bagikan';

  @override
  String get btnCancel => 'Batal';

  @override
  String get btnSave => 'Simpan';

  @override
  String get labelEmail => 'Email';

  @override
  String get labelPassword => 'Kata Sandi';

  @override
  String get labelAlias => 'Alias / Nama';

  @override
  String get labelDescription => 'Deskripsi';

  @override
  String get labelWatchpoint => 'Titik Pantau';

  @override
  String get labelNdviStatus => 'Status NDVI';

  @override
  String get statusHealthy => 'Sehat';

  @override
  String get statusDeclining => 'Menurun';

  @override
  String get statusCritical => 'Kritis';

  @override
  String get feedEmpty =>
      'Belum ada postingan. Jadilah yang pertama berbagi temuan!';

  @override
  String get loadingNdvi => 'Memuat analisis NDVI...';

  @override
  String get errorGeneric => 'Terjadi kesalahan. Silakan coba lagi.';

  @override
  String get disclaimerKonsesi =>
      'Data batas konsesi bersifat referensi dan mungkin tidak mencerminkan batas hukum terkini.';

  @override
  String get a11yMapPin => 'Pin peta untuk titik pantau';

  @override
  String get a11yNdviSlider => 'Slider rentang waktu NDVI';

  @override
  String get a11yFeedCard => 'Kartu postingan temuan komunitas';

  @override
  String get a11yShareButton => 'Bagikan temuan ini ke feed komunitas';
}
