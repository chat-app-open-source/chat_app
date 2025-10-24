///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import

import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:slang/generated.dart';
import 'strings.g.dart';

// Path: <root>
class TranslationsMy extends Translations {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsMy(
      {Map<String, Node>? overrides,
      PluralResolver? cardinalResolver,
      PluralResolver? ordinalResolver,
      TranslationMetadata<AppLocale, Translations>? meta})
      : assert(overrides == null,
            'Set "translation_overrides: true" in order to enable this feature.'),
        $meta = meta ??
            TranslationMetadata(
              locale: AppLocale.my,
              overrides: overrides ?? {},
              cardinalResolver: cardinalResolver,
              ordinalResolver: ordinalResolver,
            ),
        super(
            cardinalResolver: cardinalResolver,
            ordinalResolver: ordinalResolver) {
    super.$meta.setFlatMapFunction(
        $meta.getTranslation); // copy base translations to super.$meta
    $meta.setFlatMapFunction(_flatMapFunction);
  }

  /// Metadata for the translations of <my>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  /// Access flat map
  @override
  dynamic operator [](String key) =>
      $meta.getTranslation(key) ?? super.$meta.getTranslation(key);

  late final TranslationsMy _root = this; // ignore: unused_field

  @override
  TranslationsMy $copyWith(
          {TranslationMetadata<AppLocale, Translations>? meta}) =>
      TranslationsMy(meta: meta ?? this.$meta);

  // Translations
  @override
  String get appName => 'ချက်အက်ပ်';
  @override
  String welcome({required Object name}) => 'မင်္ဂလာပါ ${name}!';
  @override
  late final _TranslationsLoginMy login = _TranslationsLoginMy._(_root);
  @override
  late final _TranslationsSignupMy signup = _TranslationsSignupMy._(_root);
  @override
  late final _TranslationsSettingsMy settings =
      _TranslationsSettingsMy._(_root);
  @override
  late final _TranslationsValidationMy validation =
      _TranslationsValidationMy._(_root);
  @override
  late final _TranslationsCommonMy common = _TranslationsCommonMy._(_root);
}

// Path: login
class _TranslationsLoginMy extends TranslationsLoginEn {
  _TranslationsLoginMy._(TranslationsMy root)
      : this._root = root,
        super.internal(root);

  final TranslationsMy _root; // ignore: unused_field

  // Translations
  @override
  String get btnName => 'ဝင်မယ်';
  @override
  String get title => 'ပြန်လည်ကြိုဆိုပါတယ်';
  @override
  String get subtitle => 'ဆက်သွယ်ရန် ဝင်ပါ';
  @override
  String get email => 'အီးမေးလ်';
  @override
  String get password => 'စကားဝှက်';
  @override
  String get forgotPassword => 'စကားဝှက်မေ့သလား?';
  @override
  String get noAccount => 'အကောင့်မရှိဘူးလား?';
  @override
  String get signUp => 'အကောင့်ဖွင့်မယ်';
  @override
  String get continueWith => 'သို့မဟုတ်';
  @override
  String get fail => 'ဝင်ရောက်မှုမအောင်မြင်ပါ';
  @override
  String get success => 'ဝင်ရောက်ပြီးပါပြီ';
}

// Path: signup
class _TranslationsSignupMy extends TranslationsSignupEn {
  _TranslationsSignupMy._(TranslationsMy root)
      : this._root = root,
        super.internal(root);

  final TranslationsMy _root; // ignore: unused_field

  // Translations
  @override
  String get btnName => 'အကောင့်ဖွင့်မယ်';
  @override
  String get title => 'ချက်အက်ပ် သို့ ဝင်ပါ';
  @override
  String get subtitle => 'အကောင့်အသစ်ဖွင့်ပါ';
  @override
  String get name => 'အမည်';
  @override
  String get email => 'အီးမေးလ်';
  @override
  String get password => 'စကားဝှက်';
  @override
  String get confirmPassword => 'စကားဝှက် ထပ်ရိုက်ပါ';
  @override
  String get haveAccount => 'အကောင့်ရှိပြီးသားလား?';
  @override
  String get signIn => 'ဝင်မယ်';
  @override
  String get fail => 'အကောင့်ဖွင့်မှု မအောင်မြင်ပါ';
  @override
  String get success => 'အကောင့်ဖွင့်မှု အောင်မြင်ပါပြီ!';
  @override
  String get agreeTerms => 'I agree to the Terms and Conditions';
  @override
  String get termsAndPrivacy => 'Terms of Service and Privacy Policy';
  @override
  String get agreeTermsRequired => 'Please agree to the terms and conditions';
}

// Path: settings
class _TranslationsSettingsMy extends TranslationsSettingsEn {
  _TranslationsSettingsMy._(TranslationsMy root)
      : this._root = root,
        super.internal(root);

  final TranslationsMy _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'ဆက်တင်များ';
  @override
  String get appearance => 'အပြင်အဆင်';
  @override
  String get language => 'ဘာသာစကား';
  @override
  String get english => 'English';
  @override
  String get myanmar => 'မြန်မာ';
  @override
  String get theme => 'အပြင်အဆင်';
  @override
  String get light => 'အလင်း';
  @override
  String get dark => 'အမှောင်';
  @override
  String get system => 'စနစ်';
  @override
  String get themeDescription => 'အက်ပ်အပြင်အဆင် ရွေးချယ်ပါ';
  @override
  String get languageDescription => 'အက်ပ်ဘာသာစကား ရွေးချယ်ပါ';
}

// Path: validation
class _TranslationsValidationMy extends TranslationsValidationEn {
  _TranslationsValidationMy._(TranslationsMy root)
      : this._root = root,
        super.internal(root);

  final TranslationsMy _root; // ignore: unused_field

  // Translations
  @override
  String get required => 'လိုအပ်ပါသည်';
  @override
  String get invalidEmail => 'အီးမေးလ် မှားနေပါသည်';
  @override
  String get passwordMinLength => 'အနည်းဆုံး ၈ လုံး';
  @override
  String get passwordUppercase => 'စာလုံးကြီး ပါရပါမည်';
  @override
  String get passwordLowercase => 'စာလုံးသေး ပါရပါမည်';
  @override
  String get passwordNumber => 'နံပါတ် ပါရပါမည်';
  @override
  String get passwordSpecialChar => 'အထူးစာလုံး ပါရပါမည်';
  @override
  String get passwordMismatch => 'စကားဝှက်များ မတူပါ';
  @override
  String get nameMinLength => 'အနည်းဆုံး ၂ လုံး';
  @override
  String get nameInvalid => 'အမည် မှားနေပါသည်';
}

// Path: common
class _TranslationsCommonMy extends TranslationsCommonEn {
  _TranslationsCommonMy._(TranslationsMy root)
      : this._root = root,
        super.internal(root);

  final TranslationsMy _root; // ignore: unused_field

  // Translations
  @override
  String get submit => 'ဆက်လက်ရန်';
  @override
  String get continueBtn => 'ဆက်လက်ရန်';
  @override
  String get cancel => 'မလုပ်တော့ပါ';
  @override
  String get ok => 'အိုကေ';
  @override
  String get error => 'အမှား';
  @override
  String get success => 'အောင်မြင်ပါသည်';
  @override
  String get loading => 'လုပ်ဆောင်နေသည်...';
  @override
  String get save => 'သိမ်းမည်';
  @override
  String get close => 'ပိတ်မည်';
  @override
  String get back => 'နောက်သို့';
  @override
  String get delete => 'ဖျက်မည်';
  @override
  String get edit => 'ပြင်မည်';
  @override
  String get search => 'ရှာမည်';
  @override
  String get send => 'ပို့မည်';
  @override
  String get retry => 'ထပ်ကြိုးစားမည်';
  @override
  String get yes => 'ဟုတ်ကဲ့';
  @override
  String get no => 'မဟုတ်ပါ';
  @override
  String get create => 'ဖန်တီးမည်';
  @override
  String get update => 'ပြင်မည်';
  @override
  String get online => 'အွန်လိုင်း';
  @override
  String get offline => 'အော့ဖ်လိုင်း';
  @override
  String get read => 'ဖတ်ပြီး';
  @override
  String get unread => 'မဖတ်ရသေး';
  @override
  String get today => 'ယနေ့';
  @override
  String get yesterday => 'မနေ့က';
}

/// The flat map containing all translations for locale <my>.
/// Only for edge cases! For simple maps, use the map function of this library.
/// Note: We use a HashMap because Dart seems to be unable to compile large switch statements.
Map<String, dynamic>? _map;

extension on TranslationsMy {
  dynamic _flatMapFunction(String path) {
    final map = _map ?? _initFlatMap();
    return map[path];
  }

  /// Initializes the flat map and returns it.
  Map<String, dynamic> _initFlatMap() {
    final map = <String, dynamic>{};
    map['appName'] = 'ချက်အက်ပ်';
    map['welcome'] = ({required Object name}) => 'မင်္ဂလာပါ ${name}!';
    map['login.btnName'] = 'ဝင်မယ်';
    map['login.title'] = 'ပြန်လည်ကြိုဆိုပါတယ်';
    map['login.subtitle'] = 'ဆက်သွယ်ရန် ဝင်ပါ';
    map['login.email'] = 'အီးမေးလ်';
    map['login.password'] = 'စကားဝှက်';
    map['login.forgotPassword'] = 'စကားဝှက်မေ့သလား?';
    map['login.noAccount'] = 'အကောင့်မရှိဘူးလား?';
    map['login.signUp'] = 'အကောင့်ဖွင့်မယ်';
    map['login.continueWith'] = 'သို့မဟုတ်';
    map['login.fail'] = 'ဝင်ရောက်မှုမအောင်မြင်ပါ';
    map['login.success'] = 'ဝင်ရောက်ပြီးပါပြီ';
    map['signup.btnName'] = 'အကောင့်ဖွင့်မယ်';
    map['signup.title'] = 'ချက်အက်ပ် သို့ ဝင်ပါ';
    map['signup.subtitle'] = 'အကောင့်အသစ်ဖွင့်ပါ';
    map['signup.name'] = 'အမည်';
    map['signup.email'] = 'အီးမေးလ်';
    map['signup.password'] = 'စကားဝှက်';
    map['signup.confirmPassword'] = 'စကားဝှက် ထပ်ရိုက်ပါ';
    map['signup.haveAccount'] = 'အကောင့်ရှိပြီးသားလား?';
    map['signup.signIn'] = 'ဝင်မယ်';
    map['signup.fail'] = 'အကောင့်ဖွင့်မှု မအောင်မြင်ပါ';
    map['signup.success'] = 'အကောင့်ဖွင့်မှု အောင်မြင်ပါပြီ!';
    map['signup.agreeTerms'] = 'I agree to the Terms and Conditions';
    map['signup.termsAndPrivacy'] = 'Terms of Service and Privacy Policy';
    map['signup.agreeTermsRequired'] =
        'Please agree to the terms and conditions';
    map['settings.title'] = 'ဆက်တင်များ';
    map['settings.appearance'] = 'အပြင်အဆင်';
    map['settings.language'] = 'ဘာသာစကား';
    map['settings.english'] = 'English';
    map['settings.myanmar'] = 'မြန်မာ';
    map['settings.theme'] = 'အပြင်အဆင်';
    map['settings.light'] = 'အလင်း';
    map['settings.dark'] = 'အမှောင်';
    map['settings.system'] = 'စနစ်';
    map['settings.themeDescription'] = 'အက်ပ်အပြင်အဆင် ရွေးချယ်ပါ';
    map['settings.languageDescription'] = 'အက်ပ်ဘာသာစကား ရွေးချယ်ပါ';
    map['validation.required'] = 'လိုအပ်ပါသည်';
    map['validation.invalidEmail'] = 'အီးမေးလ် မှားနေပါသည်';
    map['validation.passwordMinLength'] = 'အနည်းဆုံး ၈ လုံး';
    map['validation.passwordUppercase'] = 'စာလုံးကြီး ပါရပါမည်';
    map['validation.passwordLowercase'] = 'စာလုံးသေး ပါရပါမည်';
    map['validation.passwordNumber'] = 'နံပါတ် ပါရပါမည်';
    map['validation.passwordSpecialChar'] = 'အထူးစာလုံး ပါရပါမည်';
    map['validation.passwordMismatch'] = 'စကားဝှက်များ မတူပါ';
    map['validation.nameMinLength'] = 'အနည်းဆုံး ၂ လုံး';
    map['validation.nameInvalid'] = 'အမည် မှားနေပါသည်';
    map['common.submit'] = 'ဆက်လက်ရန်';
    map['common.continueBtn'] = 'ဆက်လက်ရန်';
    map['common.cancel'] = 'မလုပ်တော့ပါ';
    map['common.ok'] = 'အိုကေ';
    map['common.error'] = 'အမှား';
    map['common.success'] = 'အောင်မြင်ပါသည်';
    map['common.loading'] = 'လုပ်ဆောင်နေသည်...';
    map['common.save'] = 'သိမ်းမည်';
    map['common.close'] = 'ပိတ်မည်';
    map['common.back'] = 'နောက်သို့';
    map['common.delete'] = 'ဖျက်မည်';
    map['common.edit'] = 'ပြင်မည်';
    map['common.search'] = 'ရှာမည်';
    map['common.send'] = 'ပို့မည်';
    map['common.retry'] = 'ထပ်ကြိုးစားမည်';
    map['common.yes'] = 'ဟုတ်ကဲ့';
    map['common.no'] = 'မဟုတ်ပါ';
    map['common.create'] = 'ဖန်တီးမည်';
    map['common.update'] = 'ပြင်မည်';
    map['common.online'] = 'အွန်လိုင်း';
    map['common.offline'] = 'အော့ဖ်လိုင်း';
    map['common.read'] = 'ဖတ်ပြီး';
    map['common.unread'] = 'မဖတ်ရသေး';
    map['common.today'] = 'ယနေ့';
    map['common.yesterday'] = 'မနေ့က';

    _map = map;
    return map;
  }
}
