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
	TranslationsMy({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = meta ?? TranslationMetadata(
		    locale: AppLocale.my,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		super.$meta.setFlatMapFunction($meta.getTranslation); // copy base translations to super.$meta
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <my>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	@override dynamic operator[](String key) => $meta.getTranslation(key) ?? super.$meta.getTranslation(key);

	late final TranslationsMy _root = this; // ignore: unused_field

	@override 
	TranslationsMy $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsMy(meta: meta ?? this.$meta);

	// Translations
	@override String get appName => 'ချက်အက်ပ်';
	@override String welcome({required Object name}) => 'မင်္ဂလာပါ ${name}!';
	@override late final _TranslationsHomeMy home = _TranslationsHomeMy._(_root);
	@override late final _TranslationsLoginMy login = _TranslationsLoginMy._(_root);
	@override late final _TranslationsSignupMy signup = _TranslationsSignupMy._(_root);
	@override late final _TranslationsSettingsMy settings = _TranslationsSettingsMy._(_root);
	@override late final _TranslationsValidationMy validation = _TranslationsValidationMy._(_root);
	@override late final _TranslationsCommonMy common = _TranslationsCommonMy._(_root);
	@override late final _TranslationsOtpMy otp = _TranslationsOtpMy._(_root);
}

// Path: home
class _TranslationsHomeMy extends TranslationsHomeEn {
	_TranslationsHomeMy._(TranslationsMy root) : this._root = root, super.internal(root);

	final TranslationsMy _root; // ignore: unused_field

	// Translations
	@override String get welcomeMessage => 'ပြန်လည်ကြိုဆို! ချက်တွေ စလို့ရပြီ!';
	@override String get quickActions => 'လျင်မြန်ဆော့ခ်များ';
	@override String get newChat => 'ချက်အသစ်';
	@override String get search => 'ရှာ';
	@override String get settings => 'ဆက်တင်';
	@override String get userInfo => 'အသုံးပြုသူအချက်အလက်';
}

// Path: login
class _TranslationsLoginMy extends TranslationsLoginEn {
	_TranslationsLoginMy._(TranslationsMy root) : this._root = root, super.internal(root);

	final TranslationsMy _root; // ignore: unused_field

	// Translations
	@override String get btnName => 'ဝင်မယ်';
	@override String get title => 'ပြန်လည်ကြိုဆိုပါတယ်';
	@override String get subtitle => 'ဆက်သွယ်ရန် ဝင်ပါ';
	@override String get email => 'အီးမေးလ်';
	@override String get password => 'စကားဝှက်';
	@override String get forgotPassword => 'စကားဝှက်မေ့သလား?';
	@override String get noAccount => 'အကောင့်မရှိဘူးလား?';
	@override String get signUp => 'အကောင့်ဖွင့်မယ်';
	@override String get continueWith => 'သို့မဟုတ်';
	@override String get fail => 'ဝင်ရောက်မှုမအောင်မြင်ပါ';
	@override String get success => 'ဝင်ရောက်ပြီးပါပြီ';
}

// Path: signup
class _TranslationsSignupMy extends TranslationsSignupEn {
	_TranslationsSignupMy._(TranslationsMy root) : this._root = root, super.internal(root);

	final TranslationsMy _root; // ignore: unused_field

	// Translations
	@override String get btnName => 'အကောင့်ဖွင့်မယ်';
	@override String get title => 'ချက်အက်ပ် သို့ ဝင်ပါ';
	@override String get subtitle => 'အကောင့်အသစ်ဖွင့်ပါ';
	@override String get name => 'အမည်';
	@override String get firstName => 'အမည်ရင်း';
	@override String get lastName => 'အမည်ချင်း';
	@override String get email => 'အီးမေးလ်';
	@override String get password => 'စကားဝှက်';
	@override String get confirmPassword => 'စကားဝှက် ထပ်ရိုက်ပါ';
	@override String get username => 'အသုံးပြုသူအမည်';
	@override String get phoneNumber => 'ဖုန်းနံပါတ်';
	@override String get dateOfBirth => 'မွေးသက္ကရာဇ်';
	@override String get gender => 'လိင်';
	@override String get country => 'နိုင်ငံ';
	@override String get language => 'ဘာသာစကား';
	@override String get haveAccount => 'အကောင့်ရှိပြီးသားလား?';
	@override String get signIn => 'ဝင်မယ်';
	@override String get fail => 'အကောင့်ဖွင့်မှု မအောင်မြင်ပါ';
	@override String get success => 'အကောင့်ဖွင့်မှု အောင်မြင်ပါပြီ!';
	@override String get agreeTerms => 'I agree to the Terms and Conditions';
	@override String get termsAndPrivacy => 'Terms of Service and Privacy Policy';
	@override String get agreeTermsRequired => 'Please agree to the terms and conditions';
	@override String step({required Object current, required Object total}) => 'အဆင့် ${current} / ${total}';
	@override String get basicInfo => 'အခြေခံအချက်အလက်';
	@override String get accountInfo => 'အကောင့်အချက်အလက်';
	@override String get personalInfo => 'ကိုယ်ရေးကိုယ်တာအချက်အလက်';
	@override String get profileInfo => 'ပရိုဖိုင်းအချက်အလက်';
	@override String get finalStep => 'နောက်ဆုံးအဆင့်';
	@override String get next => 'နောက်တစ်ဆင့်';
	@override String get previous => 'နောက်သို့';
	@override String get createAccount => 'အကောင့်ဖွင့်မည်';
	@override String get almostThere => 'နီးစပ်ပြီ!';
	@override String get completeProfile => 'သင့်ပရိုဖိုင်းကိုပြီးပါစေ';
}

// Path: settings
class _TranslationsSettingsMy extends TranslationsSettingsEn {
	_TranslationsSettingsMy._(TranslationsMy root) : this._root = root, super.internal(root);

	final TranslationsMy _root; // ignore: unused_field

	// Translations
	@override String get title => 'ဆက်တင်များ';
	@override String get appearance => 'အပြင်အဆင်';
	@override String get language => 'ဘာသာစကား';
	@override String get english => 'English';
	@override String get myanmar => 'မြန်မာ';
	@override String get theme => 'အပြင်အဆင်';
	@override String get light => 'အလင်း';
	@override String get dark => 'အမှောင်';
	@override String get system => 'စနစ်';
	@override String get themeDescription => 'အက်ပ်အပြင်အဆင် ရွေးချယ်ပါ';
	@override String get languageDescription => 'အက်ပ်ဘာသာစကား ရွေးချယ်ပါ';
}

// Path: validation
class _TranslationsValidationMy extends TranslationsValidationEn {
	_TranslationsValidationMy._(TranslationsMy root) : this._root = root, super.internal(root);

	final TranslationsMy _root; // ignore: unused_field

	// Translations
	@override String get required => 'လိုအပ်ပါသည်';
	@override String get invalidEmail => 'အီးမေးလ် မှားနေပါသည်';
	@override String get passwordMinLength => 'အနည်းဆုံး ၈ လုံး';
	@override String get passwordUppercase => 'စာလုံးကြီး ပါရပါမည်';
	@override String get passwordLowercase => 'စာလုံးသေး ပါရပါမည်';
	@override String get passwordNumber => 'နံပါတ် ပါရပါမည်';
	@override String get passwordSpecialChar => 'အထူးစာလုံး ပါရပါမည်';
	@override String get passwordMismatch => 'စကားဝှက်များ မတူပါ';
	@override String get nameMinLength => 'အနည်းဆုံး ၂ လုံး';
	@override String get nameInvalid => 'အမည် မှားနေပါသည်';
	@override String get usernameMinLength => 'အနည်းဆုံး ၃ လုံး';
	@override String get usernameMaxLength => 'အများဆုံး ၂၀ လုံး';
	@override String get usernameInvalid => 'အသုံးပြုသူအမည် မှားနေပါသည်';
	@override String get phoneInvalid => 'ဖုန်းနံပါတ် မှားနေပါသည်';
	@override String get dateInvalid => 'ရက်စွဲ မှားနေပါသည်';
}

// Path: common
class _TranslationsCommonMy extends TranslationsCommonEn {
	_TranslationsCommonMy._(TranslationsMy root) : this._root = root, super.internal(root);

	final TranslationsMy _root; // ignore: unused_field

	// Translations
	@override String get submit => 'ဆက်လက်ရန်';
	@override String get continueBtn => 'ဆက်လက်ရန်';
	@override String get cancel => 'မလုပ်တော့ပါ';
	@override String get ok => 'အိုကေ';
	@override String get error => 'အမှား';
	@override String get success => 'အောင်မြင်ပါသည်';
	@override String get loading => 'လုပ်ဆောင်နေသည်...';
	@override String get save => 'သိမ်းမည်';
	@override String get close => 'ပိတ်မည်';
	@override String get back => 'နောက်သို့';
	@override String get delete => 'ဖျက်မည်';
	@override String get edit => 'ပြင်မည်';
	@override String get search => 'ရှာမည်';
	@override String get send => 'ပို့မည်';
	@override String get retry => 'ထပ်ကြိုးစားမည်';
	@override String get yes => 'ဟုတ်ကဲ့';
	@override String get no => 'မဟုတ်ပါ';
	@override String get create => 'ဖန်တီးမည်';
	@override String get update => 'ပြင်မည်';
	@override String get online => 'အွန်လိုင်း';
	@override String get offline => 'အော့ဖ်လိုင်း';
	@override String get read => 'ဖတ်ပြီး';
	@override String get unread => 'မဖတ်ရသေး';
	@override String get today => 'ယနေ့';
	@override String get yesterday => 'မနေ့က';
	@override String get select => 'ရွေးချယ်ပါ';
	@override String get male => 'ကျား';
	@override String get female => 'မ';
	@override String get other => 'အခြား';
	@override String get verify => 'အတည်ပြုမည်';
	@override String get logout => 'ထွက်မည်';
	@override String get logoutConfirm => 'ထွက်ရန်သေချာပါသလား?';
	@override String get logoutSuccess => 'ထွက်ပြီးပါပြီ';
	@override String get email => 'အီးမေးလ်';
	@override String get username => 'အသုံးပြုသူအမည်';
	@override String get memberSince => 'စာရင်းသွင်းသည့်ရက်';
	@override String get lastSeen => 'နောက်ဆုံးမြင်ရသည့်အချိန်';
}

// Path: otp
class _TranslationsOtpMy extends TranslationsOtpEn {
	_TranslationsOtpMy._(TranslationsMy root) : this._root = root, super.internal(root);

	final TranslationsMy _root; // ignore: unused_field

	// Translations
	@override String get title => 'သင့်အီးမေးလ်ကို အတည်ပြုပါ';
	@override String get subtitle => 'အတည်ပြုကုဒ်ကို ပို့ပေးထားပါသည်';
	@override String get enterCode => 'အတည်ပြုကုဒ် ရိုက်ထည့်ပါ';
	@override String get verify => 'အတည်ပြုမည်';
	@override String get resend => 'ကုဒ်ပြန်ပို့မည်';
	@override String get resendIn => 'ပြန်ပို့ရန်';
	@override String get didNotReceive => 'ကုဒ်မရရှိဘူးလား?';
	@override String get invalidCode => 'အတည်ပြုကုဒ် ၆ လုံး ရိုက်ထည့်ပါ';
	@override String get success => 'အီးမေးလ် အတည်ပြုပြီးပါပြီ!';
	@override String get backToSignup => 'အကောင့်ဖွင့်ရန် ပြန်သွားမည်';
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
		map['home.welcomeMessage'] = 'ပြန်လည်ကြိုဆို! ချက်တွေ စလို့ရပြီ!';
		map['home.quickActions'] = 'လျင်မြန်ဆော့ခ်များ';
		map['home.newChat'] = 'ချက်အသစ်';
		map['home.search'] = 'ရှာ';
		map['home.settings'] = 'ဆက်တင်';
		map['home.userInfo'] = 'အသုံးပြုသူအချက်အလက်';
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
		map['signup.firstName'] = 'အမည်ရင်း';
		map['signup.lastName'] = 'အမည်ချင်း';
		map['signup.email'] = 'အီးမေးလ်';
		map['signup.password'] = 'စကားဝှက်';
		map['signup.confirmPassword'] = 'စကားဝှက် ထပ်ရိုက်ပါ';
		map['signup.username'] = 'အသုံးပြုသူအမည်';
		map['signup.phoneNumber'] = 'ဖုန်းနံပါတ်';
		map['signup.dateOfBirth'] = 'မွေးသက္ကရာဇ်';
		map['signup.gender'] = 'လိင်';
		map['signup.country'] = 'နိုင်ငံ';
		map['signup.language'] = 'ဘာသာစကား';
		map['signup.haveAccount'] = 'အကောင့်ရှိပြီးသားလား?';
		map['signup.signIn'] = 'ဝင်မယ်';
		map['signup.fail'] = 'အကောင့်ဖွင့်မှု မအောင်မြင်ပါ';
		map['signup.success'] = 'အကောင့်ဖွင့်မှု အောင်မြင်ပါပြီ!';
		map['signup.agreeTerms'] = 'I agree to the Terms and Conditions';
		map['signup.termsAndPrivacy'] = 'Terms of Service and Privacy Policy';
		map['signup.agreeTermsRequired'] = 'Please agree to the terms and conditions';
		map['signup.step'] = ({required Object current, required Object total}) => 'အဆင့် ${current} / ${total}';
		map['signup.basicInfo'] = 'အခြေခံအချက်အလက်';
		map['signup.accountInfo'] = 'အကောင့်အချက်အလက်';
		map['signup.personalInfo'] = 'ကိုယ်ရေးကိုယ်တာအချက်အလက်';
		map['signup.profileInfo'] = 'ပရိုဖိုင်းအချက်အလက်';
		map['signup.finalStep'] = 'နောက်ဆုံးအဆင့်';
		map['signup.next'] = 'နောက်တစ်ဆင့်';
		map['signup.previous'] = 'နောက်သို့';
		map['signup.createAccount'] = 'အကောင့်ဖွင့်မည်';
		map['signup.almostThere'] = 'နီးစပ်ပြီ!';
		map['signup.completeProfile'] = 'သင့်ပရိုဖိုင်းကိုပြီးပါစေ';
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
		map['validation.usernameMinLength'] = 'အနည်းဆုံး ၃ လုံး';
		map['validation.usernameMaxLength'] = 'အများဆုံး ၂၀ လုံး';
		map['validation.usernameInvalid'] = 'အသုံးပြုသူအမည် မှားနေပါသည်';
		map['validation.phoneInvalid'] = 'ဖုန်းနံပါတ် မှားနေပါသည်';
		map['validation.dateInvalid'] = 'ရက်စွဲ မှားနေပါသည်';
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
		map['common.select'] = 'ရွေးချယ်ပါ';
		map['common.male'] = 'ကျား';
		map['common.female'] = 'မ';
		map['common.other'] = 'အခြား';
		map['common.verify'] = 'အတည်ပြုမည်';
		map['common.logout'] = 'ထွက်မည်';
		map['common.logoutConfirm'] = 'ထွက်ရန်သေချာပါသလား?';
		map['common.logoutSuccess'] = 'ထွက်ပြီးပါပြီ';
		map['common.email'] = 'အီးမေးလ်';
		map['common.username'] = 'အသုံးပြုသူအမည်';
		map['common.memberSince'] = 'စာရင်းသွင်းသည့်ရက်';
		map['common.lastSeen'] = 'နောက်ဆုံးမြင်ရသည့်အချိန်';
		map['otp.title'] = 'သင့်အီးမေးလ်ကို အတည်ပြုပါ';
		map['otp.subtitle'] = 'အတည်ပြုကုဒ်ကို ပို့ပေးထားပါသည်';
		map['otp.enterCode'] = 'အတည်ပြုကုဒ် ရိုက်ထည့်ပါ';
		map['otp.verify'] = 'အတည်ပြုမည်';
		map['otp.resend'] = 'ကုဒ်ပြန်ပို့မည်';
		map['otp.resendIn'] = 'ပြန်ပို့ရန်';
		map['otp.didNotReceive'] = 'ကုဒ်မရရှိဘူးလား?';
		map['otp.invalidCode'] = 'အတည်ပြုကုဒ် ၆ လုံး ရိုက်ထည့်ပါ';
		map['otp.success'] = 'အီးမေးလ် အတည်ပြုပြီးပါပြီ!';
		map['otp.backToSignup'] = 'အကောင့်ဖွင့်ရန် ပြန်သွားမည်';

		_map = map;
		return map;
	}
}

