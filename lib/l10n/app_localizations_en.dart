// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Excise Guard';

  @override
  String welcome(Object name) {
    return 'Welcome $name!';
  }

  @override
  String welcomeBack(Object name) {
    return 'Welcome back $name!';
  }

  @override
  String get emailOrMobile => 'Email or Mobile Number';

  @override
  String get password => 'Password';

  @override
  String get login => 'Login';

  @override
  String get newUser => 'New user? / Register';

  @override
  String get fullName => 'Full Name';

  @override
  String get mobileNumber => 'Mobile Number';

  @override
  String get email => 'Email (Optional)';

  @override
  String get createAccount => 'Create Account';

  @override
  String get viewReport => 'View Report';

  @override
  String get liveMaps => 'Live Maps';

  @override
  String get scan => 'Scan';

  @override
  String get history => 'History';

  @override
  String get aboutEG => 'About EG';

  @override
  String get capture => 'Capture';

  @override
  String get settings => 'Settings';

  @override
  String get editProfile => 'Edit Profile';

  @override
  String get updatePhoto => 'Update Photo';

  @override
  String get removePhoto => 'Remove Photo';

  @override
  String get saveChanges => 'Save Changes';

  @override
  String get appLanguage => 'App Language';

  @override
  String get english => 'English';

  @override
  String get telugu => 'Telugu';

  @override
  String get officialHelpLines => 'Official Help Lines & Contacts';

  @override
  String get lawReports => 'AP Excise Law Reports';
}
