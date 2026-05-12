// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Digital Forest Monitoring';

  @override
  String get btnLogin => 'Login';

  @override
  String get btnRegister => 'Register';

  @override
  String get btnShare => 'Share';

  @override
  String get btnCancel => 'Cancel';

  @override
  String get btnSave => 'Save';

  @override
  String get labelEmail => 'Email';

  @override
  String get labelPassword => 'Password';

  @override
  String get labelAlias => 'Alias / Name';

  @override
  String get labelDescription => 'Description';

  @override
  String get labelWatchpoint => 'Watchpoint';

  @override
  String get labelNdviStatus => 'NDVI Status';

  @override
  String get statusHealthy => 'Healthy';

  @override
  String get statusDeclining => 'Declining';

  @override
  String get statusCritical => 'Critical';

  @override
  String get feedEmpty => 'No posts yet. Be the first to share a finding!';

  @override
  String get loadingNdvi => 'Loading NDVI analysis...';

  @override
  String get errorGeneric => 'An error occurred. Please try again.';

  @override
  String get disclaimerKonsesi =>
      'Concession boundary data is for reference only and may not reflect current legal boundaries.';

  @override
  String get a11yMapPin => 'Map pin for watchpoint';

  @override
  String get a11yNdviSlider => 'NDVI time range slider';

  @override
  String get a11yFeedCard => 'Community finding post card';

  @override
  String get a11yShareButton => 'Share this finding to the community feed';
}
