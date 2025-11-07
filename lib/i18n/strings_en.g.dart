///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import

part of 'strings.g.dart';

// Path: <root>
typedef TranslationsEn = Translations; // ignore: unused_element
class Translations implements BaseTranslations<AppLocale, Translations> {
	/// Returns the current translations of the given [context].
	///
	/// Usage:
	/// final t = Translations.of(context);
	static Translations of(BuildContext context) => InheritedLocaleData.of<AppLocale, Translations>(context).translations;

	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	Translations({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = meta ?? TranslationMetadata(
		    locale: AppLocale.en,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <en>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	dynamic operator[](String key) => $meta.getTranslation(key);

	late final Translations _root = this; // ignore: unused_field

	Translations $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => Translations(meta: meta ?? this.$meta);

	// Translations

	/// en: 'Chat App'
	String get appName => 'Chat App';

	/// en: 'Hello $name!'
	String welcome({required Object name}) => 'Hello ${name}!';

	late final TranslationsHomeEn home = TranslationsHomeEn.internal(_root);
	late final TranslationsLoginEn login = TranslationsLoginEn.internal(_root);
	late final TranslationsSignupEn signup = TranslationsSignupEn.internal(_root);
	late final TranslationsSettingsEn settings = TranslationsSettingsEn.internal(_root);
	late final TranslationsValidationEn validation = TranslationsValidationEn.internal(_root);
	late final TranslationsCommonEn common = TranslationsCommonEn.internal(_root);
	late final TranslationsOtpEn otp = TranslationsOtpEn.internal(_root);
}

// Path: home
class TranslationsHomeEn {
	TranslationsHomeEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Welcome back! Ready to chat?'
	String get welcomeMessage => 'Welcome back! Ready to chat?';

	/// en: 'Quick Actions'
	String get quickActions => 'Quick Actions';

	/// en: 'New Chat'
	String get newChat => 'New Chat';

	/// en: 'Search'
	String get search => 'Search';

	/// en: 'Settings'
	String get settings => 'Settings';

	/// en: 'User Information'
	String get userInfo => 'User Information';
}

// Path: login
class TranslationsLoginEn {
	TranslationsLoginEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Sign In'
	String get btnName => 'Sign In';

	/// en: 'Welcome Back'
	String get title => 'Welcome Back';

	/// en: 'Sign in to continue'
	String get subtitle => 'Sign in to continue';

	/// en: 'Email'
	String get email => 'Email';

	/// en: 'Password'
	String get password => 'Password';

	/// en: 'Forgot Password?'
	String get forgotPassword => 'Forgot Password?';

	/// en: 'No account?'
	String get noAccount => 'No account?';

	/// en: 'Create Account'
	String get signUp => 'Create Account';

	/// en: 'Or continue with'
	String get continueWith => 'Or continue with';

	/// en: 'Login failed'
	String get fail => 'Login failed';

	/// en: 'Login successful!'
	String get success => 'Login successful!';
}

// Path: signup
class TranslationsSignupEn {
	TranslationsSignupEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Sign Up'
	String get btnName => 'Sign Up';

	/// en: 'Join Chat App'
	String get title => 'Join Chat App';

	/// en: 'Create your account'
	String get subtitle => 'Create your account';

	/// en: 'Full Name'
	String get name => 'Full Name';

	/// en: 'First Name'
	String get firstName => 'First Name';

	/// en: 'Last Name'
	String get lastName => 'Last Name';

	/// en: 'Email'
	String get email => 'Email';

	/// en: 'Password'
	String get password => 'Password';

	/// en: 'Confirm Password'
	String get confirmPassword => 'Confirm Password';

	/// en: 'Username'
	String get username => 'Username';

	/// en: 'Phone Number'
	String get phoneNumber => 'Phone Number';

	/// en: 'Date of Birth'
	String get dateOfBirth => 'Date of Birth';

	/// en: 'Gender'
	String get gender => 'Gender';

	/// en: 'Country'
	String get country => 'Country';

	/// en: 'Language'
	String get language => 'Language';

	/// en: 'Have an account?'
	String get haveAccount => 'Have an account?';

	/// en: 'Sign In'
	String get signIn => 'Sign In';

	/// en: 'Signup failed'
	String get fail => 'Signup failed';

	/// en: 'Signup successful!'
	String get success => 'Signup successful!';

	/// en: 'I agree to the Terms and Conditions'
	String get agreeTerms => 'I agree to the Terms and Conditions';

	/// en: 'Terms of Service and Privacy Policy'
	String get termsAndPrivacy => 'Terms of Service and Privacy Policy';

	/// en: 'Please agree to the terms and conditions'
	String get agreeTermsRequired => 'Please agree to the terms and conditions';

	/// en: 'Step $current of $total'
	String step({required Object current, required Object total}) => 'Step ${current} of ${total}';

	/// en: 'Basic Information'
	String get basicInfo => 'Basic Information';

	/// en: 'Account Information'
	String get accountInfo => 'Account Information';

	/// en: 'Personal Information'
	String get personalInfo => 'Personal Information';

	/// en: 'Profile Information'
	String get profileInfo => 'Profile Information';

	/// en: 'Final Step'
	String get finalStep => 'Final Step';

	/// en: 'Next'
	String get next => 'Next';

	/// en: 'Back'
	String get previous => 'Back';

	/// en: 'Create Account'
	String get createAccount => 'Create Account';

	/// en: 'Almost there!'
	String get almostThere => 'Almost there!';

	/// en: 'Complete your profile'
	String get completeProfile => 'Complete your profile';
}

// Path: settings
class TranslationsSettingsEn {
	TranslationsSettingsEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Settings'
	String get title => 'Settings';

	/// en: 'Appearance'
	String get appearance => 'Appearance';

	/// en: 'Language'
	String get language => 'Language';

	/// en: 'English'
	String get english => 'English';

	/// en: 'မြန်မာ'
	String get myanmar => 'မြန်မာ';

	/// en: 'Theme'
	String get theme => 'Theme';

	/// en: 'Light'
	String get light => 'Light';

	/// en: 'Dark'
	String get dark => 'Dark';

	/// en: 'System'
	String get system => 'System';

	/// en: 'Select app theme'
	String get themeDescription => 'Select app theme';

	/// en: 'Select app language'
	String get languageDescription => 'Select app language';
}

// Path: validation
class TranslationsValidationEn {
	TranslationsValidationEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Required'
	String get required => 'Required';

	/// en: 'Invalid email'
	String get invalidEmail => 'Invalid email';

	/// en: 'Min 8 characters'
	String get passwordMinLength => 'Min 8 characters';

	/// en: 'Need uppercase letter'
	String get passwordUppercase => 'Need uppercase letter';

	/// en: 'Need lowercase letter'
	String get passwordLowercase => 'Need lowercase letter';

	/// en: 'Need number'
	String get passwordNumber => 'Need number';

	/// en: 'Need special character'
	String get passwordSpecialChar => 'Need special character';

	/// en: 'Passwords don't match'
	String get passwordMismatch => 'Passwords don\'t match';

	/// en: 'Min 2 characters'
	String get nameMinLength => 'Min 2 characters';

	/// en: 'Invalid name'
	String get nameInvalid => 'Invalid name';

	/// en: 'Min 3 characters'
	String get usernameMinLength => 'Min 3 characters';

	/// en: 'Max 20 characters'
	String get usernameMaxLength => 'Max 20 characters';

	/// en: 'Invalid username'
	String get usernameInvalid => 'Invalid username';

	/// en: 'Invalid phone number'
	String get phoneInvalid => 'Invalid phone number';

	/// en: 'Invalid date'
	String get dateInvalid => 'Invalid date';
}

// Path: common
class TranslationsCommonEn {
	TranslationsCommonEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Continue'
	String get submit => 'Continue';

	/// en: 'Continue'
	String get continueBtn => 'Continue';

	/// en: 'Cancel'
	String get cancel => 'Cancel';

	/// en: 'OK'
	String get ok => 'OK';

	/// en: 'Error'
	String get error => 'Error';

	/// en: 'Success'
	String get success => 'Success';

	/// en: 'Loading...'
	String get loading => 'Loading...';

	/// en: 'Save'
	String get save => 'Save';

	/// en: 'Close'
	String get close => 'Close';

	/// en: 'Back'
	String get back => 'Back';

	/// en: 'Delete'
	String get delete => 'Delete';

	/// en: 'Edit'
	String get edit => 'Edit';

	/// en: 'Search'
	String get search => 'Search';

	/// en: 'Send'
	String get send => 'Send';

	/// en: 'Retry'
	String get retry => 'Retry';

	/// en: 'Yes'
	String get yes => 'Yes';

	/// en: 'No'
	String get no => 'No';

	/// en: 'Create'
	String get create => 'Create';

	/// en: 'Update'
	String get update => 'Update';

	/// en: 'Online'
	String get online => 'Online';

	/// en: 'Offline'
	String get offline => 'Offline';

	/// en: 'Read'
	String get read => 'Read';

	/// en: 'Unread'
	String get unread => 'Unread';

	/// en: 'Today'
	String get today => 'Today';

	/// en: 'Yesterday'
	String get yesterday => 'Yesterday';

	/// en: 'Select'
	String get select => 'Select';

	/// en: 'Male'
	String get male => 'Male';

	/// en: 'Female'
	String get female => 'Female';

	/// en: 'Other'
	String get other => 'Other';

	/// en: 'Verify'
	String get verify => 'Verify';

	/// en: 'Logout'
	String get logout => 'Logout';

	/// en: 'Are you sure you want to logout?'
	String get logoutConfirm => 'Are you sure you want to logout?';

	/// en: 'Logged out successfully'
	String get logoutSuccess => 'Logged out successfully';

	/// en: 'Email'
	String get email => 'Email';

	/// en: 'Username'
	String get username => 'Username';

	/// en: 'Member Since'
	String get memberSince => 'Member Since';

	/// en: 'Last Seen'
	String get lastSeen => 'Last Seen';
}

// Path: otp
class TranslationsOtpEn {
	TranslationsOtpEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Verify Your Email'
	String get title => 'Verify Your Email';

	/// en: 'We sent a verification code to'
	String get subtitle => 'We sent a verification code to';

	/// en: 'Enter Verification Code'
	String get enterCode => 'Enter Verification Code';

	/// en: 'Verify'
	String get verify => 'Verify';

	/// en: 'Resend Code'
	String get resend => 'Resend Code';

	/// en: 'Resend in'
	String get resendIn => 'Resend in';

	/// en: 'Didn't receive the code?'
	String get didNotReceive => 'Didn\'t receive the code?';

	/// en: 'Please enter a valid 6-digit code'
	String get invalidCode => 'Please enter a valid 6-digit code';

	/// en: 'Email verified successfully!'
	String get success => 'Email verified successfully!';

	/// en: 'Back to Sign Up'
	String get backToSignup => 'Back to Sign Up';
}

/// The flat map containing all translations for locale <en>.
/// Only for edge cases! For simple maps, use the map function of this library.
/// Note: We use a HashMap because Dart seems to be unable to compile large switch statements.
Map<String, dynamic>? _map;

extension on Translations {
	dynamic _flatMapFunction(String path) {
		final map = _map ?? _initFlatMap();
		return map[path];
	}

	/// Initializes the flat map and returns it.
	Map<String, dynamic> _initFlatMap() {
		final map = <String, dynamic>{};
		map['appName'] = 'Chat App';
		map['welcome'] = ({required Object name}) => 'Hello ${name}!';
		map['home.welcomeMessage'] = 'Welcome back! Ready to chat?';
		map['home.quickActions'] = 'Quick Actions';
		map['home.newChat'] = 'New Chat';
		map['home.search'] = 'Search';
		map['home.settings'] = 'Settings';
		map['home.userInfo'] = 'User Information';
		map['login.btnName'] = 'Sign In';
		map['login.title'] = 'Welcome Back';
		map['login.subtitle'] = 'Sign in to continue';
		map['login.email'] = 'Email';
		map['login.password'] = 'Password';
		map['login.forgotPassword'] = 'Forgot Password?';
		map['login.noAccount'] = 'No account?';
		map['login.signUp'] = 'Create Account';
		map['login.continueWith'] = 'Or continue with';
		map['login.fail'] = 'Login failed';
		map['login.success'] = 'Login successful!';
		map['signup.btnName'] = 'Sign Up';
		map['signup.title'] = 'Join Chat App';
		map['signup.subtitle'] = 'Create your account';
		map['signup.name'] = 'Full Name';
		map['signup.firstName'] = 'First Name';
		map['signup.lastName'] = 'Last Name';
		map['signup.email'] = 'Email';
		map['signup.password'] = 'Password';
		map['signup.confirmPassword'] = 'Confirm Password';
		map['signup.username'] = 'Username';
		map['signup.phoneNumber'] = 'Phone Number';
		map['signup.dateOfBirth'] = 'Date of Birth';
		map['signup.gender'] = 'Gender';
		map['signup.country'] = 'Country';
		map['signup.language'] = 'Language';
		map['signup.haveAccount'] = 'Have an account?';
		map['signup.signIn'] = 'Sign In';
		map['signup.fail'] = 'Signup failed';
		map['signup.success'] = 'Signup successful!';
		map['signup.agreeTerms'] = 'I agree to the Terms and Conditions';
		map['signup.termsAndPrivacy'] = 'Terms of Service and Privacy Policy';
		map['signup.agreeTermsRequired'] = 'Please agree to the terms and conditions';
		map['signup.step'] = ({required Object current, required Object total}) => 'Step ${current} of ${total}';
		map['signup.basicInfo'] = 'Basic Information';
		map['signup.accountInfo'] = 'Account Information';
		map['signup.personalInfo'] = 'Personal Information';
		map['signup.profileInfo'] = 'Profile Information';
		map['signup.finalStep'] = 'Final Step';
		map['signup.next'] = 'Next';
		map['signup.previous'] = 'Back';
		map['signup.createAccount'] = 'Create Account';
		map['signup.almostThere'] = 'Almost there!';
		map['signup.completeProfile'] = 'Complete your profile';
		map['settings.title'] = 'Settings';
		map['settings.appearance'] = 'Appearance';
		map['settings.language'] = 'Language';
		map['settings.english'] = 'English';
		map['settings.myanmar'] = 'မြန်မာ';
		map['settings.theme'] = 'Theme';
		map['settings.light'] = 'Light';
		map['settings.dark'] = 'Dark';
		map['settings.system'] = 'System';
		map['settings.themeDescription'] = 'Select app theme';
		map['settings.languageDescription'] = 'Select app language';
		map['validation.required'] = 'Required';
		map['validation.invalidEmail'] = 'Invalid email';
		map['validation.passwordMinLength'] = 'Min 8 characters';
		map['validation.passwordUppercase'] = 'Need uppercase letter';
		map['validation.passwordLowercase'] = 'Need lowercase letter';
		map['validation.passwordNumber'] = 'Need number';
		map['validation.passwordSpecialChar'] = 'Need special character';
		map['validation.passwordMismatch'] = 'Passwords don\'t match';
		map['validation.nameMinLength'] = 'Min 2 characters';
		map['validation.nameInvalid'] = 'Invalid name';
		map['validation.usernameMinLength'] = 'Min 3 characters';
		map['validation.usernameMaxLength'] = 'Max 20 characters';
		map['validation.usernameInvalid'] = 'Invalid username';
		map['validation.phoneInvalid'] = 'Invalid phone number';
		map['validation.dateInvalid'] = 'Invalid date';
		map['common.submit'] = 'Continue';
		map['common.continueBtn'] = 'Continue';
		map['common.cancel'] = 'Cancel';
		map['common.ok'] = 'OK';
		map['common.error'] = 'Error';
		map['common.success'] = 'Success';
		map['common.loading'] = 'Loading...';
		map['common.save'] = 'Save';
		map['common.close'] = 'Close';
		map['common.back'] = 'Back';
		map['common.delete'] = 'Delete';
		map['common.edit'] = 'Edit';
		map['common.search'] = 'Search';
		map['common.send'] = 'Send';
		map['common.retry'] = 'Retry';
		map['common.yes'] = 'Yes';
		map['common.no'] = 'No';
		map['common.create'] = 'Create';
		map['common.update'] = 'Update';
		map['common.online'] = 'Online';
		map['common.offline'] = 'Offline';
		map['common.read'] = 'Read';
		map['common.unread'] = 'Unread';
		map['common.today'] = 'Today';
		map['common.yesterday'] = 'Yesterday';
		map['common.select'] = 'Select';
		map['common.male'] = 'Male';
		map['common.female'] = 'Female';
		map['common.other'] = 'Other';
		map['common.verify'] = 'Verify';
		map['common.logout'] = 'Logout';
		map['common.logoutConfirm'] = 'Are you sure you want to logout?';
		map['common.logoutSuccess'] = 'Logged out successfully';
		map['common.email'] = 'Email';
		map['common.username'] = 'Username';
		map['common.memberSince'] = 'Member Since';
		map['common.lastSeen'] = 'Last Seen';
		map['otp.title'] = 'Verify Your Email';
		map['otp.subtitle'] = 'We sent a verification code to';
		map['otp.enterCode'] = 'Enter Verification Code';
		map['otp.verify'] = 'Verify';
		map['otp.resend'] = 'Resend Code';
		map['otp.resendIn'] = 'Resend in';
		map['otp.didNotReceive'] = 'Didn\'t receive the code?';
		map['otp.invalidCode'] = 'Please enter a valid 6-digit code';
		map['otp.success'] = 'Email verified successfully!';
		map['otp.backToSignup'] = 'Back to Sign Up';

		_map = map;
		return map;
	}
}

