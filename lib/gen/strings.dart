/// Generated file. Do not edit.
///
/// Original: lib/i18n
/// To regenerate, run: `dart run slang`
///
/// Locales: 2
/// Strings: 74 (37 per locale)
///
/// Built on 2025-09-24 at 15:55 UTC

// coverage:ignore-file
// ignore_for_file: type=lint

import 'package:flutter/widgets.dart';
import 'package:slang/builder/model/node.dart';
import 'package:slang_flutter/slang_flutter.dart';

export 'package:slang_flutter/slang_flutter.dart';

const AppLocale _baseLocale = AppLocale.id;

/// Supported locales, see extension methods below.
///
/// Usage:
/// - LocaleSettings.setLocale(AppLocale.id) // set locale
/// - Locale locale = AppLocale.id.flutterLocale // get flutter locale from enum
/// - if (LocaleSettings.currentLocale == AppLocale.id) // locale check
enum AppLocale with BaseAppLocale<AppLocale, Translations> {
  id(languageCode: 'id', build: Translations.build),
  en(languageCode: 'en', build: _StringsEn.build);

  const AppLocale(
      {required this.languageCode,
      this.scriptCode,
      this.countryCode,
      required this.build}); // ignore: unused_element

  @override
  final String languageCode;
  @override
  final String? scriptCode;
  @override
  final String? countryCode;
  @override
  final TranslationBuilder<AppLocale, Translations> build;

  /// Gets current instance managed by [LocaleSettings].
  Translations get translations =>
      LocaleSettings.instance.translationMap[this]!;
}

/// Method A: Simple
///
/// No rebuild after locale change.
/// Translation happens during initialization of the widget (call of t).
/// Configurable via 'translate_var'.
///
/// Usage:
/// String a = t.someKey.anotherKey;
Translations get t => LocaleSettings.instance.currentTranslations;

/// Method B: Advanced
///
/// All widgets using this method will trigger a rebuild when locale changes.
/// Use this if you have e.g. a settings page where the user can select the locale during runtime.
///
/// Step 1:
/// wrap your App with
/// TranslationProvider(
/// 	child: MyApp()
/// );
///
/// Step 2:
/// final t = Translations.of(context); // Get t variable.
/// String a = t.someKey.anotherKey; // Use t variable.
class TranslationProvider
    extends BaseTranslationProvider<AppLocale, Translations> {
  TranslationProvider({required super.child})
      : super(settings: LocaleSettings.instance);

  static InheritedLocaleData<AppLocale, Translations> of(
          BuildContext context) =>
      InheritedLocaleData.of<AppLocale, Translations>(context);
}

/// Method B shorthand via [BuildContext] extension method.
/// Configurable via 'translate_var'.
///
/// Usage (e.g. in a widget's build method):
/// context.t.someKey.anotherKey
extension BuildContextTranslationsExtension on BuildContext {
  Translations get t => TranslationProvider.of(this).translations;
}

/// Manages all translation instances and the current locale
class LocaleSettings
    extends BaseFlutterLocaleSettings<AppLocale, Translations> {
  LocaleSettings._() : super(utils: AppLocaleUtils.instance);

  static final instance = LocaleSettings._();

  // static aliases (checkout base methods for documentation)
  static AppLocale get currentLocale => instance.currentLocale;
  static Stream<AppLocale> getLocaleStream() => instance.getLocaleStream();
  static AppLocale setLocale(AppLocale locale,
          {bool? listenToDeviceLocale = false}) =>
      instance.setLocale(locale, listenToDeviceLocale: listenToDeviceLocale);
  static AppLocale setLocaleRaw(String rawLocale,
          {bool? listenToDeviceLocale = false}) =>
      instance.setLocaleRaw(rawLocale,
          listenToDeviceLocale: listenToDeviceLocale);
  static AppLocale useDeviceLocale() => instance.useDeviceLocale();
  @Deprecated('Use [AppLocaleUtils.supportedLocales]')
  static List<Locale> get supportedLocales => instance.supportedLocales;
  @Deprecated('Use [AppLocaleUtils.supportedLocalesRaw]')
  static List<String> get supportedLocalesRaw => instance.supportedLocalesRaw;
  static void setPluralResolver(
          {String? language,
          AppLocale? locale,
          PluralResolver? cardinalResolver,
          PluralResolver? ordinalResolver}) =>
      instance.setPluralResolver(
        language: language,
        locale: locale,
        cardinalResolver: cardinalResolver,
        ordinalResolver: ordinalResolver,
      );
}

/// Provides utility functions without any side effects.
class AppLocaleUtils extends BaseAppLocaleUtils<AppLocale, Translations> {
  AppLocaleUtils._()
      : super(baseLocale: _baseLocale, locales: AppLocale.values);

  static final instance = AppLocaleUtils._();

  // static aliases (checkout base methods for documentation)
  static AppLocale parse(String rawLocale) => instance.parse(rawLocale);
  static AppLocale parseLocaleParts(
          {required String languageCode,
          String? scriptCode,
          String? countryCode}) =>
      instance.parseLocaleParts(
          languageCode: languageCode,
          scriptCode: scriptCode,
          countryCode: countryCode);
  static AppLocale findDeviceLocale() => instance.findDeviceLocale();
  static List<Locale> get supportedLocales => instance.supportedLocales;
  static List<String> get supportedLocalesRaw => instance.supportedLocalesRaw;
}

// translations

// Path: <root>
class Translations implements BaseTranslations<AppLocale, Translations> {
  /// Returns the current translations of the given [context].
  ///
  /// Usage:
  /// final t = Translations.of(context);
  static Translations of(BuildContext context) =>
      InheritedLocaleData.of<AppLocale, Translations>(context).translations;

  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  Translations.build(
      {Map<String, Node>? overrides,
      PluralResolver? cardinalResolver,
      PluralResolver? ordinalResolver})
      : assert(overrides == null,
            'Set "translation_overrides: true" in order to enable this feature.'),
        $meta = TranslationMetadata(
          locale: AppLocale.id,
          overrides: overrides ?? {},
          cardinalResolver: cardinalResolver,
          ordinalResolver: ordinalResolver,
        );

  /// Metadata for the translations of <id>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  late final Translations _root = this; // ignore: unused_field

  // Translations
  late final _StringsStringsId strings = _StringsStringsId._(_root);
}

// Path: strings
class _StringsStringsId {
  _StringsStringsId._(this._root);

  final Translations _root; // ignore: unused_field

  // Translations
  late final _StringsStringsLoginId login = _StringsStringsLoginId._(_root);
  late final _StringsStringsDashboardId dashboard =
      _StringsStringsDashboardId._(_root);
  late final _StringsStringsCommonId common = _StringsStringsCommonId._(_root);
}

// Path: strings.login
class _StringsStringsLoginId {
  _StringsStringsLoginId._(this._root);

  final Translations _root; // ignore: unused_field

  // Translations
  String get title => 'Approval Dokumen HK Circle';
  String get subtitle => 'Silahkan Login untuk melanjutkan';
  String get username => 'Username';
  String get password => 'Password';
  String get loginButton => 'Masuk';
  String get footer => '2018 - 2019 Divisi Supply Chain Management';
  late final _StringsStringsLoginDescriptionId description =
      _StringsStringsLoginDescriptionId._(_root);
  String get recaptcha => 'I\'m not a robot';
}

// Path: strings.dashboard
class _StringsStringsDashboardId {
  _StringsStringsDashboardId._(this._root);

  final Translations _root; // ignore: unused_field

  // Translations
  late final _StringsStringsDashboardTitleId title =
      _StringsStringsDashboardTitleId._(_root);
  String get userRole => 'Kepala Divisi Keuangan';
  late final _StringsStringsDashboardNavigationId navigation =
      _StringsStringsDashboardNavigationId._(_root);
  late final _StringsStringsDashboardSectionsId sections =
      _StringsStringsDashboardSectionsId._(_root);
  late final _StringsStringsDashboardInvoiceStatsId invoiceStats =
      _StringsStringsDashboardInvoiceStatsId._(_root);
  late final _StringsStringsDashboardDocumentStatusId documentStatus =
      _StringsStringsDashboardDocumentStatusId._(_root);
  late final _StringsStringsDashboardRolesId roles =
      _StringsStringsDashboardRolesId._(_root);
}

// Path: strings.common
class _StringsStringsCommonId {
  _StringsStringsCommonId._(this._root);

  final Translations _root; // ignore: unused_field

  // Translations
  String get appName => 'HK Circle';
  String get loading => 'Memuat...';
  String get error => 'Terjadi kesalahan';
  String get retry => 'Coba Lagi';
  String get ok => 'OK';
  String get cancel => 'Batal';
}

// Path: strings.login.description
class _StringsStringsLoginDescriptionId {
  _StringsStringsLoginDescriptionId._(this._root);

  final Translations _root; // ignore: unused_field

  // Translations
  String get line1 => 'HK Circle is a digital platform in supply chain';
  String get line2 => 'management business processes of';
  String get line3 => 'PT. Hutama Karya (Persero)';
}

// Path: strings.dashboard.title
class _StringsStringsDashboardTitleId {
  _StringsStringsDashboardTitleId._(this._root);

  final Translations _root; // ignore: unused_field

  // Translations
  String get home => 'HK Circle';
  String get project => 'Proyek';
  String get parkInvoice => 'Park Invoice';
  String get postInvoice => 'Post Invoice';
  String get notification => 'Notifikasi';
}

// Path: strings.dashboard.navigation
class _StringsStringsDashboardNavigationId {
  _StringsStringsDashboardNavigationId._(this._root);

  final Translations _root; // ignore: unused_field

  // Translations
  String get beranda => 'Beranda';
  String get project => 'Proyek';
  String get parkInvoice => 'Park Invoice';
  String get postInvoice => 'Post Invoice';
  String get notification => 'Notifikasi';
}

// Path: strings.dashboard.sections
class _StringsStringsDashboardSectionsId {
  _StringsStringsDashboardSectionsId._(this._root);

  final Translations _root; // ignore: unused_field

  // Translations
  String get invoice => 'INVOICE';
  String get statusDocument => 'STATUS DOKUMEN';
  String get approvalRole => 'APPROVAL BERDASARKAN ROLE';
}

// Path: strings.dashboard.invoiceStats
class _StringsStringsDashboardInvoiceStatsId {
  _StringsStringsDashboardInvoiceStatsId._(this._root);

  final Translations _root; // ignore: unused_field

  // Translations
  String get parkInvoice => 'Park Invoice';
  String get postInvoice => 'Post Invoice';
}

// Path: strings.dashboard.documentStatus
class _StringsStringsDashboardDocumentStatusId {
  _StringsStringsDashboardDocumentStatusId._(this._root);

  final Translations _root; // ignore: unused_field

  // Translations
  String get total => 'Total';
  String get verified => 'Terverifikasi';
  String get inProcess => 'Dalam Proses';
}

// Path: strings.dashboard.roles
class _StringsStringsDashboardRolesId {
  _StringsStringsDashboardRolesId._(this._root);

  final Translations _root; // ignore: unused_field

  // Translations
  String get financeDirector => 'Direksi Keuangan';
  String get mainDirector => 'Direktur Utama';
}

// Path: <root>
class _StringsEn extends Translations {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  _StringsEn.build(
      {Map<String, Node>? overrides,
      PluralResolver? cardinalResolver,
      PluralResolver? ordinalResolver})
      : assert(overrides == null,
            'Set "translation_overrides: true" in order to enable this feature.'),
        $meta = TranslationMetadata(
          locale: AppLocale.en,
          overrides: overrides ?? {},
          cardinalResolver: cardinalResolver,
          ordinalResolver: ordinalResolver,
        ),
        super.build(
            cardinalResolver: cardinalResolver,
            ordinalResolver: ordinalResolver);

  /// Metadata for the translations of <en>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  @override
  late final _StringsEn _root = this; // ignore: unused_field

  // Translations
  @override
  late final _StringsStringsEn strings = _StringsStringsEn._(_root);
}

// Path: strings
class _StringsStringsEn extends _StringsStringsId {
  _StringsStringsEn._(_StringsEn root)
      : this._root = root,
        super._(root);

  @override
  final _StringsEn _root; // ignore: unused_field

  // Translations
  @override
  late final _StringsStringsLoginEn login = _StringsStringsLoginEn._(_root);
  @override
  late final _StringsStringsDashboardEn dashboard =
      _StringsStringsDashboardEn._(_root);
  @override
  late final _StringsStringsCommonEn common = _StringsStringsCommonEn._(_root);
}

// Path: strings.login
class _StringsStringsLoginEn extends _StringsStringsLoginId {
  _StringsStringsLoginEn._(_StringsEn root)
      : this._root = root,
        super._(root);

  @override
  final _StringsEn _root; // ignore: unused_field

  // Translations
  @override
  String get title => 'HK Circle Document Approval';
  @override
  String get subtitle => 'Please login to continue';
  @override
  String get username => 'Username';
  @override
  String get password => 'Password';
  @override
  String get loginButton => 'Login';
  @override
  String get footer => '2018 - 2019 Supply Chain Management Division';
  @override
  late final _StringsStringsLoginDescriptionEn description =
      _StringsStringsLoginDescriptionEn._(_root);
  @override
  String get recaptcha => 'I\'m not a robot';
}

// Path: strings.dashboard
class _StringsStringsDashboardEn extends _StringsStringsDashboardId {
  _StringsStringsDashboardEn._(_StringsEn root)
      : this._root = root,
        super._(root);

  @override
  final _StringsEn _root; // ignore: unused_field

  // Translations
  @override
  late final _StringsStringsDashboardTitleEn title =
      _StringsStringsDashboardTitleEn._(_root);
  @override
  String get userRole => 'Head of Finance Division';
  @override
  late final _StringsStringsDashboardNavigationEn navigation =
      _StringsStringsDashboardNavigationEn._(_root);
  @override
  late final _StringsStringsDashboardSectionsEn sections =
      _StringsStringsDashboardSectionsEn._(_root);
  @override
  late final _StringsStringsDashboardInvoiceStatsEn invoiceStats =
      _StringsStringsDashboardInvoiceStatsEn._(_root);
  @override
  late final _StringsStringsDashboardDocumentStatusEn documentStatus =
      _StringsStringsDashboardDocumentStatusEn._(_root);
  @override
  late final _StringsStringsDashboardRolesEn roles =
      _StringsStringsDashboardRolesEn._(_root);
}

// Path: strings.common
class _StringsStringsCommonEn extends _StringsStringsCommonId {
  _StringsStringsCommonEn._(_StringsEn root)
      : this._root = root,
        super._(root);

  @override
  final _StringsEn _root; // ignore: unused_field

  // Translations
  @override
  String get appName => 'HK Circle';
  @override
  String get loading => 'Loading...';
  @override
  String get error => 'An error occurred';
  @override
  String get retry => 'Try Again';
  @override
  String get ok => 'OK';
  @override
  String get cancel => 'Cancel';
}

// Path: strings.login.description
class _StringsStringsLoginDescriptionEn
    extends _StringsStringsLoginDescriptionId {
  _StringsStringsLoginDescriptionEn._(_StringsEn root)
      : this._root = root,
        super._(root);

  @override
  final _StringsEn _root; // ignore: unused_field

  // Translations
  @override
  String get line1 => 'HK Circle is a digital platform in supply chain';
  @override
  String get line2 => 'management business processes of';
  @override
  String get line3 => 'PT. Hutama Karya (Persero)';
}

// Path: strings.dashboard.title
class _StringsStringsDashboardTitleEn extends _StringsStringsDashboardTitleId {
  _StringsStringsDashboardTitleEn._(_StringsEn root)
      : this._root = root,
        super._(root);

  @override
  final _StringsEn _root; // ignore: unused_field

  // Translations
  @override
  String get home => 'HK Circle';
  @override
  String get project => 'Project';
  @override
  String get parkInvoice => 'Park Invoice';
  @override
  String get postInvoice => 'Post Invoice';
  @override
  String get notification => 'Notifications';
}

// Path: strings.dashboard.navigation
class _StringsStringsDashboardNavigationEn
    extends _StringsStringsDashboardNavigationId {
  _StringsStringsDashboardNavigationEn._(_StringsEn root)
      : this._root = root,
        super._(root);

  @override
  final _StringsEn _root; // ignore: unused_field

  // Translations
  @override
  String get beranda => 'Home';
  @override
  String get project => 'Project';
  @override
  String get parkInvoice => 'Park Invoice';
  @override
  String get postInvoice => 'Post Invoice';
  @override
  String get notification => 'Notifications';
}

// Path: strings.dashboard.sections
class _StringsStringsDashboardSectionsEn
    extends _StringsStringsDashboardSectionsId {
  _StringsStringsDashboardSectionsEn._(_StringsEn root)
      : this._root = root,
        super._(root);

  @override
  final _StringsEn _root; // ignore: unused_field

  // Translations
  @override
  String get invoice => 'INVOICE';
  @override
  String get statusDocument => 'DOCUMENT STATUS';
  @override
  String get approvalRole => 'APPROVAL BY ROLE';
}

// Path: strings.dashboard.invoiceStats
class _StringsStringsDashboardInvoiceStatsEn
    extends _StringsStringsDashboardInvoiceStatsId {
  _StringsStringsDashboardInvoiceStatsEn._(_StringsEn root)
      : this._root = root,
        super._(root);

  @override
  final _StringsEn _root; // ignore: unused_field

  // Translations
  @override
  String get parkInvoice => 'Park Invoice';
  @override
  String get postInvoice => 'Post Invoice';
}

// Path: strings.dashboard.documentStatus
class _StringsStringsDashboardDocumentStatusEn
    extends _StringsStringsDashboardDocumentStatusId {
  _StringsStringsDashboardDocumentStatusEn._(_StringsEn root)
      : this._root = root,
        super._(root);

  @override
  final _StringsEn _root; // ignore: unused_field

  // Translations
  @override
  String get total => 'Total';
  @override
  String get verified => 'Verified';
  @override
  String get inProcess => 'In Process';
}

// Path: strings.dashboard.roles
class _StringsStringsDashboardRolesEn extends _StringsStringsDashboardRolesId {
  _StringsStringsDashboardRolesEn._(_StringsEn root)
      : this._root = root,
        super._(root);

  @override
  final _StringsEn _root; // ignore: unused_field

  // Translations
  @override
  String get financeDirector => 'Finance Director';
  @override
  String get mainDirector => 'Main Director';
}
