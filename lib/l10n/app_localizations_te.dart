// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Telugu (`te`).
class AppLocalizationsTe extends AppLocalizations {
  AppLocalizationsTe([String locale = 'te']) : super(locale);

  @override
  String get appName => 'ఎక్సైజ్ గార్డ్';

  @override
  String welcome(Object name) {
    return 'సుస్వాగతం $name!';
  }

  @override
  String welcomeBack(Object name) {
    return 'మళ్ళీ స్వాగతం $name!';
  }

  @override
  String get emailOrMobile => 'ఈమెయిల్ లేదా మొబైల్ నంబర్';

  @override
  String get password => 'పాస్‌వర్డ్';

  @override
  String get login => 'లాగిన్';

  @override
  String get newUser => 'కొత్త వినియోగదారుడా? / రిజిస్టర్';

  @override
  String get fullName => 'పూర్తి పేరు';

  @override
  String get mobileNumber => 'మొబైల్ నంబర్';

  @override
  String get email => 'ఈమెయిల్ (ఐచ్ఛికం)';

  @override
  String get createAccount => 'ఖాతాను సృష్టించండి';

  @override
  String get viewReport => 'నివేదికను చూడండి';

  @override
  String get liveMaps => 'లైవ్ మ్యాప్స్';

  @override
  String get scan => 'స్కాన్';

  @override
  String get history => 'చరిత్ర';

  @override
  String get aboutEG => 'ఈజీ గురించి';

  @override
  String get capture => 'క్యాప్చర్';

  @override
  String get settings => 'సెట్టింగ్‌లు';

  @override
  String get editProfile => 'ప్రొఫైల్‌ను సవరించండి';

  @override
  String get updatePhoto => 'ఫోటోను అప్‌డేట్ చేయండి';

  @override
  String get removePhoto => 'ఫోటోను తొలగించండి';

  @override
  String get saveChanges => 'మార్పులను సేవ్ చేయండి';

  @override
  String get appLanguage => 'యాప్ భాష';

  @override
  String get english => 'ఇంగ్లీష్';

  @override
  String get telugu => 'తెలుగు';

  @override
  String get officialHelpLines => 'అధికారిక హెల్ప్ లైన్లు & పరిచయాలు';

  @override
  String get lawReports => 'ఏపీ ఎక్సైజ్ లా రిపోర్ట్స్';
}
