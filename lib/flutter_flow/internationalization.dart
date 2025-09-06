import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _kLocaleStorageKey = '__locale_key__';

class FFLocalizations {
  FFLocalizations(this.locale);

  final Locale locale;

  static FFLocalizations of(BuildContext context) =>
      Localizations.of<FFLocalizations>(context, FFLocalizations)!;

  static List<String> languages() => ['en', 'es'];

  static late SharedPreferences _prefs;
  static Future initialize() async =>
      _prefs = await SharedPreferences.getInstance();
  static Future storeLocale(String locale) =>
      _prefs.setString(_kLocaleStorageKey, locale);
  static Locale? getStoredLocale() {
    final locale = _prefs.getString(_kLocaleStorageKey);
    return locale != null && locale.isNotEmpty ? createLocale(locale) : null;
  }

  String get languageCode => locale.toString();
  String? get languageShortCode =>
      _languagesWithShortCode.contains(locale.toString())
          ? '${locale.toString()}_short'
          : null;
  int get languageIndex => languages().contains(languageCode)
      ? languages().indexOf(languageCode)
      : 0;

  String getText(String key) =>
      (kTranslationsMap[key] ?? {})[locale.toString()] ?? '';

  String getVariableText({
    String? enText = '',
    String? esText = '',
  }) =>
      [enText, esText][languageIndex] ?? '';

  static const Set<String> _languagesWithShortCode = {
    'ar',
    'az',
    'ca',
    'cs',
    'da',
    'de',
    'dv',
    'en',
    'es',
    'et',
    'fi',
    'fr',
    'gr',
    'he',
    'hi',
    'hu',
    'it',
    'km',
    'ku',
    'mn',
    'ms',
    'no',
    'pt',
    'ro',
    'ru',
    'rw',
    'sv',
    'th',
    'uk',
    'vi',
  };
}

/// Used if the locale is not supported by GlobalMaterialLocalizations.
class FallbackMaterialLocalizationDelegate
    extends LocalizationsDelegate<MaterialLocalizations> {
  const FallbackMaterialLocalizationDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<MaterialLocalizations> load(Locale locale) async =>
      SynchronousFuture<MaterialLocalizations>(
        const DefaultMaterialLocalizations(),
      );

  @override
  bool shouldReload(FallbackMaterialLocalizationDelegate old) => false;
}

/// Used if the locale is not supported by GlobalCupertinoLocalizations.
class FallbackCupertinoLocalizationDelegate
    extends LocalizationsDelegate<CupertinoLocalizations> {
  const FallbackCupertinoLocalizationDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<CupertinoLocalizations> load(Locale locale) =>
      SynchronousFuture<CupertinoLocalizations>(
        const DefaultCupertinoLocalizations(),
      );

  @override
  bool shouldReload(FallbackCupertinoLocalizationDelegate old) => false;
}

class FFLocalizationsDelegate extends LocalizationsDelegate<FFLocalizations> {
  const FFLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<FFLocalizations> load(Locale locale) =>
      SynchronousFuture<FFLocalizations>(FFLocalizations(locale));

  @override
  bool shouldReload(FFLocalizationsDelegate old) => false;
}

Locale createLocale(String language) => language.contains('_')
    ? Locale.fromSubtags(
        languageCode: language.split('_').first,
        scriptCode: language.split('_').last,
      )
    : Locale(language);

bool _isSupportedLocale(Locale locale) {
  final language = locale.toString();
  return FFLocalizations.languages().contains(
    language.endsWith('_')
        ? language.substring(0, language.length - 1)
        : language,
  );
}

final kTranslationsMap = <Map<String, Map<String, String>>>[
  // main_notifications
  {
    'bodn5jw4': {
      'en': 'Notifications',
      'es': '',
    },
    'xooojxyc': {
      'en': 'Below are your notifications',
      'es': '',
    },
    'l5tmpjsh': {
      'en': 'Friend Request',
      'es': '',
    },
    '0lhqb6o5': {
      'en': '2 hours ago',
      'es': '',
    },
    'qbaetbkv': {
      'en': 'John Smith has requested to be friends.',
      'es': '',
    },
    '0yav28wu': {
      'en': 'Haily Brown',
      'es': '',
    },
    'wb892va5': {
      'en': '@brownisthenewblack',
      'es': '',
    },
    'bses9gz9': {
      'en': 'Friend Request',
      'es': '',
    },
    'f2icwdpb': {
      'en': '2 hours ago',
      'es': '',
    },
    'u09iqhtl': {
      'en': 'John Smith has requested to be friends.',
      'es': '',
    },
    '0hp2ogs6': {
      'en': 'John Smith',
      'es': '',
    },
    '5omnr6dj': {
      'en': '@johnsmithly',
      'es': '',
    },
    'ogyqlrwb': {
      'en': 'New Comment!',
      'es': '',
    },
    'xs3vxe9g': {
      'en': '4 hours ago',
      'es': '',
    },
    'a12hwhkp': {
      'en': '\"You are so awesome! Keep it up!\"',
      'es': '',
    },
    'e7amoa08': {
      'en': 'New Like!',
      'es': '',
    },
    'jv47w23u': {
      'en': '4 hours ago',
      'es': '',
    },
    '411oo2lz': {
      'en': 'You have a new like from John Smith.',
      'es': '',
    },
    'db58j3ob': {
      'en': '--',
      'es': '',
    },
  },
  // main_users
  {
    'll33n0eb': {
      'en': 'Subscribers',
      'es': '',
    },
    '3kdbek8o': {
      'en': 'Below are a list of Subscribers.',
      'es': '',
    },
    'qecoq1ba': {
      'en': 'Search all users...',
      'es': '',
    },
    'rrmeoad7': {
      'en': 'All',
      'es': '',
    },
    'cvljh27w': {
      'en': 'Owners',
      'es': '',
    },
    'lgrlu8ot': {
      'en': 'Editors',
      'es': '',
    },
    'txdxk21u': {
      'en': 'Viewers',
      'es': '',
    },
    'l5lujvah': {
      'en': 'All',
      'es': '',
    },
    'vhnytcvl': {
      'en': 'All',
      'es': '',
    },
    'mq40hzwh': {
      'en': 'Manage Roles',
      'es': '',
    },
    'c3qpwdkd': {
      'en': 'Add User',
      'es': '',
    },
    'jbcltks9': {
      'en': 'Name',
      'es': '',
    },
    'rasje1w4': {
      'en': 'Last Active',
      'es': '',
    },
    '45fba4vg': {
      'en': 'Created',
      'es': '',
    },
    'd8j6eu39': {
      'en': 'Status',
      'es': '',
    },
    'aw0pj81e': {
      'en': 'Subscribers',
      'es': '',
    },
    'hciygt74': {
      'en': '',
      'es': '',
    },
    'p8cnnv0v': {
      'en': 'Contact',
      'es': '',
    },
    'iggozyg9': {
      'en': 'Last Update',
      'es': '',
    },
    'rb9xhvyq': {
      'en': 'Created',
      'es': '',
    },
    'cd6o74hi': {
      'en': 'Profile',
      'es': '',
    },
    '5uzkklfw': {
      'en': 'Edit Column 5',
      'es': '',
    },
    'w24xtg3h': {
      'en': 'New User Registrations',
      'es': '',
    },
    'fhr40k19': {
      'en': 'Email',
      'es': '',
    },
    'odl7dyk3': {
      'en': 'First Name',
      'es': '',
    },
    'g1leh3xd': {
      'en': 'Last Name',
      'es': '',
    },
    'g81tneov': {
      'en': 'Date Created',
      'es': '',
    },
    '4xona04y': {
      'en': 'Experations Date',
      'es': '',
    },
    'e7b3xi8e': {
      'en': 'Status',
      'es': '',
    },
    'ps4i1iy9': {
      'en': '__',
      'es': '',
    },
  },
  // main_recent
  {
    '69oiu9hr': {
      'en': 'Recent Orders',
      'es': '',
    },
    'qg2jqvk2': {
      'en': 'Below are your most recent orders',
      'es': '',
    },
    'cmutlgly': {
      'en': 'Order Number',
      'es': '',
    },
    'w4rbvj5l': {
      'en': 'Weight',
      'es': '',
    },
    'zkacvi1m': {
      'en': 'Status',
      'es': '',
    },
    'cnw4dxoc': {
      'en': 'Amount',
      'es': '',
    },
    '5p92jeli': {
      'en': 'Order #: ',
      'es': '',
    },
    'khrygor0': {
      'en': '429242424',
      'es': '',
    },
    'iz7kb7w4': {
      'en': 'Mon. July 3rd',
      'es': '',
    },
    'y2o2c7ge': {
      'en': '2.5 lbs',
      'es': '',
    },
    'y7cck9e6': {
      'en': 'Shipped',
      'es': '',
    },
    'eh428owf': {
      'en': '\$1.50',
      'es': '',
    },
    '5hrsoodh': {
      'en': 'Order #: ',
      'es': '',
    },
    'wki9gup7': {
      'en': '429242424',
      'es': '',
    },
    'ru4xxevl': {
      'en': 'Mon. July 3rd',
      'es': '',
    },
    '6e6jfik6': {
      'en': '2.5 lbs',
      'es': '',
    },
    '9apu9gfz': {
      'en': 'Shipped',
      'es': '',
    },
    '6le97q5o': {
      'en': '\$11.42',
      'es': '',
    },
    'p60okc4t': {
      'en': 'Order #: ',
      'es': '',
    },
    'txo8wf3g': {
      'en': '429242424',
      'es': '',
    },
    '77miyuft': {
      'en': 'Mon. July 3rd',
      'es': '',
    },
    'p2i49j10': {
      'en': '2.5 lbs',
      'es': '',
    },
    'ic5p0dcc': {
      'en': 'Accepted',
      'es': '',
    },
    'opgcidhn': {
      'en': '\$56.89',
      'es': '',
    },
    'odlaxfcs': {
      'en': 'Order #: ',
      'es': '',
    },
    'wsr2gw0q': {
      'en': '429242424',
      'es': '',
    },
    '78vdagzs': {
      'en': 'Mon. July 3rd',
      'es': '',
    },
    'e0udfg1o': {
      'en': '2.5 lbs',
      'es': '',
    },
    'o32tkwaz': {
      'en': 'Accepted',
      'es': '',
    },
    '1don1nvr': {
      'en': '\$15.12',
      'es': '',
    },
    '26hxmjxt': {
      'en': '__',
      'es': '',
    },
  },
  // main_Profile
  {
    '2idbeffm': {
      'en': 'Postal Code:',
      'es': '',
    },
    'wtt4ae7a': {
      'en': 'Gardening Experience:',
      'es': '',
    },
    '1n6oqzjx': {
      'en': 'Support',
      'es': '',
    },
    '0ysefftn': {
      'en': 'Tutorial',
      'es': '',
    },
    'wzf2cjl6': {
      'en': 'Submit a Bug',
      'es': '',
    },
    'm9i71qld': {
      'en': 'Submit a Feature Request',
      'es': '',
    },
    'tvtdspva': {
      'en': 'Log Out',
      'es': '',
    },
    'f4g2f1p2': {
      'en': '__',
      'es': '',
    },
  },
  // Login1
  {
    'sv114l1i': {
      'en': 'Sproutify',
      'es': '',
    },
    'b8nyca5z': {
      'en': 'Welcome Back',
      'es': '',
    },
    'qzkbhx20': {
      'en': 'Email',
      'es': '',
    },
    'fzu2sdti': {
      'en': 'Password',
      'es': '',
    },
    'qj7qy35w': {
      'en': 'Sign In',
      'es': '',
    },
    'm6k6x2ds': {
      'en': 'Home',
      'es': '',
    },
  },
  // home
  {
    'xz4g4tr8': {
      'en': 'Welcome',
      'es': '',
    },
    'bu74hivf': {
      'en': 'Hope you have a wonderful day!',
      'es': '',
    },
    'zmvscu81': {
      'en': 'Manage Plants',
      'es': '',
    },
    'pqtlynw3': {
      'en': 'Plants View',
      'es': '',
    },
    'ss0v6c7z': {
      'en': 'Add Plant',
      'es': '',
    },
    'pcrmna0s': {
      'en': 'Manage Supplies',
      'es': '',
    },
    'av3bu4v2': {
      'en': 'Supplies View',
      'es': '',
    },
    'n14mkqfn': {
      'en': 'Add Supplies',
      'es': '',
    },
    'h9hd115t': {
      'en': 'Manage Notifications',
      'es': '',
    },
    'xs0c1295': {
      'en': 'Notification View',
      'es': '',
    },
    'iqj84mmv': {
      'en': 'Add Notification',
      'es': '',
    },
    'ddt9d33o': {
      'en': 'New Like!',
      'es': '',
    },
    'xjhl17r0': {
      'en': '4 hours ago',
      'es': '',
    },
    'in2ioy0n': {
      'en': 'You have a new like from John Smith.',
      'es': '',
    },
    '2z74fjdk': {
      'en': '--',
      'es': '',
    },
  },
  // suppliesView
  {
    'wiyzbl8k': {
      'en': 'Supplies View',
      'es': '',
    },
    'wdprn4co': {
      'en': 'Use this page to manage supplies',
      'es': '',
    },
    'l1h0xtq9': {
      'en': 'Tower Garden Flag',
      'es': '',
    },
    'rzbb6lbr': {
      'en': 'Visable:',
      'es': '',
    },
    'ghs63y1q': {
      'en': 'Active:',
      'es': '',
    },
    'x1b622f1': {
      'en': 'Short Description:',
      'es': '',
    },
    'qvrqef4z': {
      'en': 'Description:',
      'es': '',
    },
    '2o999wka': {
      'en': 'Directions:',
      'es': '',
    },
    'ptyi7g6c': {
      'en': 'Affiliate Link:',
      'es': '',
    },
    'v1y6x6iv': {
      'en': 'Category:',
      'es': '',
    },
    'sqyz6rzt': {
      'en': '__',
      'es': '',
    },
  },
  // editSupplies
  {
    'g2mj7wks': {
      'en': 'Edit Supplies',
      'es': '',
    },
    '9s4vbzru': {
      'en': 'ID',
      'es': '',
    },
    'x8ajmjpd': {
      'en': 'Use this page to manage supplies',
      'es': '',
    },
    'eb3idx8g': {
      'en': 'Product Name:',
      'es': '',
    },
    'pen0cn44': {
      'en': 'Description:',
      'es': '',
    },
    'xfeguyyo': {
      'en': 'Catagory ID:',
      'es': '',
    },
    'tm8a44jf': {
      'en': 'Is Active:',
      'es': '',
    },
    'jsc4qc7t': {
      'en': 'Image URL:',
      'es': '',
    },
    'agf103a1': {
      'en': 'Affiliate Link:',
      'es': '',
    },
    'ba3vmjm2': {
      'en': 'Directions:',
      'es': '',
    },
    '3r11xig1': {
      'en': 'Is Visable:',
      'es': '',
    },
    'l7y3rimg': {
      'en': 'Short Description:',
      'es': '',
    },
    '8zsu2eau': {
      'en': 'Tower Garden Flag:',
      'es': '',
    },
    '8wjpqvb5': {
      'en': 'Update',
      'es': '',
    },
    'kqakxhc6': {
      'en': '__',
      'es': '',
    },
  },
  // plantsView
  {
    'f3iku18f': {
      'en': 'Plants View',
      'es': '',
    },
    '6w92xjp3': {
      'en': 'Use this page to manage supplies',
      'es': '',
    },
    'adwe0ok6': {
      'en': '__',
      'es': '',
    },
  },
  // editPlants
  {
    'rf2yg656': {
      'en': 'Edit A Plant',
      'es': '',
    },
    '65uo8xwf': {
      'en': 'ID',
      'es': '',
    },
    'anfy5lfs': {
      'en': 'Use this page to add a plant.',
      'es': '',
    },
    '4a4uaekk': {
      'en': 'Plant Name:',
      'es': '',
    },
    'p5chk5vc': {
      'en': 'Short Description:',
      'es': '',
    },
    'k293u3dc': {
      'en': 'Growing Season:',
      'es': '',
    },
    'vu1phato': {
      'en': 'Harvest Method:',
      'es': '',
    },
    'vdtwd4pj': {
      'en': 'First Harvest:',
      'es': '',
    },
    'fm6mi366': {
      'en': 'Final Harvest:',
      'es': '',
    },
    'iramrpqo': {
      'en': 'Best Placement:',
      'es': '',
    },
    'gw5pjydj': {
      'en': 'Long Description:',
      'es': '',
    },
    'uidch71x': {
      'en': 'Indoor Outdoor:',
      'es': '',
    },
    '53bbvve6': {
      'en': 'Average Rating:',
      'es': '',
    },
    'q5yy4b7z': {
      'en': 'Update',
      'es': '',
    },
    '8m4ne83m': {
      'en': '__',
      'es': '',
    },
  },
  // addPlant
  {
    '0vg6ewly': {
      'en': 'Add A Plant',
      'es': '',
    },
    'nu2qq98t': {
      'en': 'Use this page to add a plant.',
      'es': '',
    },
    'fdju9nyx': {
      'en': 'Plant Name:',
      'es': '',
    },
    '0bduecc1': {
      'en': 'Short Description:',
      'es': '',
    },
    '4b14t7go': {
      'en': 'Growing Season:',
      'es': '',
    },
    'qpftkkpx': {
      'en': 'Late Spring to Early Fall',
      'es': '',
    },
    '04fixurd': {
      'en': 'Spring and Summer',
      'es': '',
    },
    'w9cs0tpm': {
      'en': 'Spring and Fall',
      'es': '',
    },
    'fmx349bp': {
      'en': 'Harvest Method:',
      'es': '',
    },
    'x89hs0nu': {
      'en': 'Full Harvest',
      'es': '',
    },
    'eeqsg08r': {
      'en': 'Cut and Come Again',
      'es': '',
    },
    'eib8ju4h': {
      'en': 'First Harvest:',
      'es': '',
    },
    'mp5gtbv0': {
      'en': 'Format: xx-xx days',
      'es': '',
    },
    '4tlupref': {
      'en': 'Final Harvest:',
      'es': '',
    },
    'rkw9c5c0': {
      'en': 'Format: xx-xx days',
      'es': '',
    },
    '7hf8pn22': {
      'en': 'Placement: ',
      'es': '',
    },
    'vj1f4eum': {
      'en': 'Any Level',
      'es': '',
    },
    '0g8zx1rc': {
      'en': 'Lower Level',
      'es': '',
    },
    'k7d0s4kr': {
      'en': 'Long Description:',
      'es': '',
    },
    '13kyk286': {
      'en': 'Indoor/Outdoor:',
      'es': '',
    },
    'ck7gpwyy': {
      'en': 'Indoor',
      'es': '',
    },
    '34hj6mou': {
      'en': 'Outdoor',
      'es': '',
    },
    'ahg7igb2': {
      'en': 'Both',
      'es': '',
    },
    'vj061dbc': {
      'en': 'Average Rating:',
      'es': '',
    },
    'i00hmgh5': {
      'en': 'Value 1 to 5',
      'es': '',
    },
    'xkgo8g2g': {
      'en': 'Add A Plant',
      'es': '',
    },
    'aaaw2wgd': {
      'en': '__',
      'es': '',
    },
  },
  // addSupplies
  {
    'w6gkttca': {
      'en': 'Add Supplies',
      'es': '',
    },
    'eysmjx88': {
      'en': 'Use this page to manage supplies',
      'es': '',
    },
    '3zkf4zvj': {
      'en': 'Product Name:',
      'es': '',
    },
    'mlc6xt7l': {
      'en': 'Description:',
      'es': '',
    },
    'wwfsk6ov': {
      'en': 'Catagory ID:',
      'es': '',
    },
    'ur8r3qhl': {
      'en': 'Is Active:',
      'es': '',
    },
    'nf0emzz8': {
      'en': 'Image URL:',
      'es': '',
    },
    'eykwga1c': {
      'en': 'Affiliate Link:',
      'es': '',
    },
    'rqh1xgyi': {
      'en': 'Directions:',
      'es': '',
    },
    'ibxct7iw': {
      'en': 'Is Visable:',
      'es': '',
    },
    'rkjp80r5': {
      'en': 'Short Description:',
      'es': '',
    },
    'xod7j2cx': {
      'en': 'Tower Garden Flag:',
      'es': '',
    },
    '5k441kg4': {
      'en': 'Add Supplies',
      'es': '',
    },
    'wcu48ndq': {
      'en': '__',
      'es': '',
    },
  },
  // notificationsView
  {
    'nk1ov3v5': {
      'en': 'Notification History',
      'es': '',
    },
    'z7vtowte': {
      'en': '',
      'es': '',
    },
    '1s0am3mg': {
      'en': 'Status:',
      'es': '',
    },
    'pievb0vr': {
      'en': 'Status:',
      'es': '',
    },
    'uc65lov5': {
      'en': 'Update Status',
      'es': '',
    },
    '23ctpj5x': {
      'en': '__',
      'es': '',
    },
  },
  // addNotification
  {
    '2ajni7rp': {
      'en': 'Create Notification',
      'es': '',
    },
    'dz44rjg3': {
      'en': 'Make Active:',
      'es': '',
    },
    '09teuwrb': {
      'en': 'Title',
      'es': '',
    },
    '70v12x8a': {
      'en': 'Body of Notification',
      'es': '',
    },
    'm78bj7wo': {
      'en': 'Submit Notification',
      'es': '',
    },
    '9gu3cfad': {
      'en': '__',
      'es': '',
    },
  },
  // editNotification
  {
    'ufr2av0s': {
      'en': 'Edit Notification',
      'es': '',
    },
    'dozbziav': {
      'en': 'ID',
      'es': '',
    },
    'hexnqdwd': {
      'en': 'Title:',
      'es': '',
    },
    'oz6st99e': {
      'en': 'Body:',
      'es': '',
    },
    '561nm7fx': {
      'en': 'Update',
      'es': '',
    },
    'djdij5oj': {
      'en': '__',
      'es': '',
    },
  },
  // manage_roles
  {
    'oy9hp9r5': {
      'en': 'Subscribers',
      'es': '',
    },
    'voh3w7l6': {
      'en': 'Below are a list of Subscribers.',
      'es': '',
    },
    '4rx4t4zx': {
      'en': 'Search all users...',
      'es': '',
    },
    '4h11vm02': {
      'en': 'All',
      'es': '',
    },
    'sxqem1pm': {
      'en': 'Owners',
      'es': '',
    },
    'ptnxz1m0': {
      'en': 'Editors',
      'es': '',
    },
    'qyk2ypfs': {
      'en': 'Viewers',
      'es': '',
    },
    '5p0ma7sx': {
      'en': 'All',
      'es': '',
    },
    '6npx5kdm': {
      'en': 'All',
      'es': '',
    },
    'qjkb8tfg': {
      'en': 'Manage Roles',
      'es': '',
    },
    'itsd02cx': {
      'en': 'Name',
      'es': '',
    },
    'i2lopigk': {
      'en': 'Last Active',
      'es': '',
    },
    'zfh05io4': {
      'en': 'Created',
      'es': '',
    },
    'vl3s8fss': {
      'en': 'Status',
      'es': '',
    },
    'e1lqooc3': {
      'en': 'Profile',
      'es': '',
    },
    's4l39etv': {
      'en': '__',
      'es': '',
    },
  },
  // createNewAccount
  {
    'ba7svpk2': {
      'en': 'Create Your Accont',
      'es': '',
    },
    'euit07tt': {
      'en': 'Rooted Life',
      'es': '',
    },
    'w9zun2zw': {
      'en': 'Hi',
      'es': '',
    },
    'gjfyxjz0': {
      'en': 'Name',
      'es': '',
    },
    'aamixpw4': {
      'en': 'Welcome to Rooted Life!',
      'es': '',
    },
    '0ap9gl9l': {
      'en': 'Enter your deails to create your account!',
      'es': '',
    },
    '5oea7sdv': {
      'en': 'Enter your invitation code:',
      'es': '',
    },
    '8bq9gdea': {
      'en': 'Invitation Code',
      'es': '',
    },
    'zkzu68nm': {
      'en': 'Email',
      'es': '',
    },
    '7j5q2zwf': {
      'en': 'Password',
      'es': '',
    },
    'iryop9q5': {
      'en': 'Enter Password',
      'es': '',
    },
    '415uudnu': {
      'en': 'Confirm Password',
      'es': '',
    },
    '4z23fsko': {
      'en': 'Confirm Password',
      'es': '',
    },
    '9c17xot8': {
      'en': 'Create Account',
      'es': '',
    },
    'pgv64yyt': {
      'en': 'This invitation expries:',
      'es': '',
    },
    '1ygep2vd': {
      'en': 'Hello World',
      'es': '',
    },
    'ri70r4xp': {
      'en': 'Home',
      'es': '',
    },
  },
  // dashboardTestOne
  {
    'fvodqbnk': {
      'en': 'Tower Garden Dashboard',
      'es': '',
    },
    '3n073oaw': {
      'en': 'Mrs. Johnson\'s 5th Grade Class',
      'es': '',
    },
    'objal6tp': {
      'en': 'Lincoln Elementary School',
      'es': '',
    },
    'ggi0wpee': {
      'en': 'Mrs. Johnson\'s 5th Grade Class',
      'es': '',
    },
    '27kahgt0': {
      'en': 'Lincoln Elementary School',
      'es': '',
    },
    'bfxkxjz5': {
      'en': 'Tower Garden Dashboard',
      'es': '',
    },
    '2alxc94h': {
      'en': 'Home',
      'es': '',
    },
  },
  // sideNav
  {
    '40mbqd44': {
      'en': 'Sproutify',
      'es': '',
    },
    'vjc6t6s1': {
      'en': 'Platform Navigation',
      'es': '',
    },
    'e9etqxu8': {
      'en': 'Dashboard',
      'es': '',
    },
    '57wi69n9': {
      'en': 'Users',
      'es': '',
    },
    'aix3duiu': {
      'en': 'Notifications',
      'es': '',
    },
    'b6loy2lb': {
      'en': '12',
      'es': '',
    },
    '1gyieagi': {
      'en': 'TBD',
      'es': '',
    },
    '6dkncecu': {
      'en': 'Platform Settings',
      'es': '',
    },
    'fxh94wfj': {
      'en': 'Settings',
      'es': '',
    },
    'gia1qijg': {
      'en': 'Logout',
      'es': '',
    },
    'sbfvr5hn': {
      'en': 'Light Mode',
      'es': '',
    },
    'uvidwshs': {
      'en': 'Dark Mode',
      'es': '',
    },
  },
  // createNewUsers
  {
    '0pomrr3a': {
      'en': 'Create New User',
      'es': '',
    },
    'am9uo1j4': {
      'en': 'Enter Email Address',
      'es': '',
    },
    'g7mv5byo': {
      'en': 'Email Address',
      'es': '',
    },
    'pwpd2d0h': {
      'en': 'Email Address is required',
      'es': '',
    },
    'be86lcxr': {
      'en': 'Please choose an option from the dropdown',
      'es': '',
    },
    'v77m959h': {
      'en': 'First Name',
      'es': '',
    },
    'tzs03qel': {
      'en': 'First Name',
      'es': '',
    },
    'i9w2548g': {
      'en': 'Last Name',
      'es': '',
    },
    '6po2bv90': {
      'en': 'Last Name',
      'es': '',
    },
    'qt9gzygt': {
      'en': 'Send Invitation',
      'es': '',
    },
  },
  // invitationMailEntry
  {
    'dzdolko1': {
      'en': 'Create Your Account',
      'es': '',
    },
  },
  // Miscellaneous
  {
    'a9nxt8cy': {
      'en': 'Email address',
      'es': '',
    },
    'v8q3hx0v': {
      'en': 'Password',
      'es': '',
    },
    'lo6mgbuc': {
      'en': 'Button',
      'es': '',
    },
    'lm80ldfk': {
      'en': 'Button',
      'es': '',
    },
    'gm8ea2n1': {
      'en': 'Button',
      'es': '',
    },
    'x4emnjea': {
      'en': 'Button',
      'es': '',
    },
    'ud6w3qzc': {
      'en': 'Button',
      'es': '',
    },
    '1nuygiw7': {
      'en': 'Button',
      'es': '',
    },
    '67gu0rex': {
      'en': 'Button',
      'es': '',
    },
    '5eadtu3k': {
      'en': 'Button',
      'es': '',
    },
    'n969mn4w': {
      'en': 'Button',
      'es': '',
    },
    'mk7a7u0c': {
      'en': 'Calling',
      'es': '',
    },
    '7nx377f0': {
      'en': 'Not Called',
      'es': '',
    },
    'wtnuk77w': {
      'en': 'Pending Review',
      'es': '',
    },
    'uo9slrj2': {
      'en': 'Closed',
      'es': '',
    },
    'dg62ixt4': {
      'en': 'Completed',
      'es': '',
    },
    'd2b2bu1w': {
      'en': 'Please select...',
      'es': '',
    },
    'e8bpgqgq': {
      'en': 'Search for an item...',
      'es': '',
    },
    'tqy01axq': {
      'en': 'All',
      'es': '',
    },
    'ukbs4da1': {
      'en': 'Pending',
      'es': '',
    },
    'bx261wsw': {
      'en': 'Completed',
      'es': '',
    },
    'i8acbaet': {
      'en': 'Calling',
      'es': '',
    },
    '4qeug8nq': {
      'en': 'All',
      'es': '',
    },
    'gjvjq4mr': {
      'en': '50%',
      'es': '',
    },
    'jm0d7uln': {
      'en': 'Notifications',
      'es': '',
    },
    'qck75u1h': {
      'en': 'Notifications',
      'es': '',
    },
    'wrc8kxie': {
      'en': 'Turn on notifications',
      'es': '',
    },
    '2ms9nb1c': {
      'en': 'Male',
      'es': '',
    },
    '84utgcpw': {
      'en': 'Female',
      'es': '',
    },
    '13k7bnjm': {
      'en': 'Other',
      'es': '',
    },
    's1xo82kq': {
      'en': 'Design',
      'es': '',
    },
    'l9ir0i7z': {
      'en': 'Marketing',
      'es': '',
    },
    'mfr85k6q': {
      'en': 'Development',
      'es': '',
    },
    '5b7gf6kw': {
      'en': 'Management',
      'es': '',
    },
    '2novozzu': {
      'en': 'Operations',
      'es': '',
    },
    't11oyoyf': {
      'en': 'Customer Service',
      'es': '',
    },
    'zvpvfrdn': {
      'en': 'Design',
      'es': '',
    },
    '9twkdaw1': {
      'en': 'Button',
      'es': '',
    },
    'h52jnnf5': {
      'en': 'Button',
      'es': '',
    },
    'lpvhf4nv': {
      'en': 'Button',
      'es': '',
    },
    'c4g8wfva': {
      'en': '',
      'es': '',
    },
    'tk1uisvn': {
      'en': '',
      'es': '',
    },
    'f8zqiv2d': {
      'en': '',
      'es': '',
    },
    'ufhw4u2w': {
      'en': '',
      'es': '',
    },
    'e0se2x9q': {
      'en': '',
      'es': '',
    },
    '7msu5fqd': {
      'en': '',
      'es': '',
    },
    'nqqusui3': {
      'en': '',
      'es': '',
    },
    'xcx6dwez': {
      'en': '',
      'es': '',
    },
    'gh318ewg': {
      'en': '',
      'es': '',
    },
    'jhu2bcjc': {
      'en': '',
      'es': '',
    },
    'lpi28rsm': {
      'en': '',
      'es': '',
    },
    'otgggs98': {
      'en': '',
      'es': '',
    },
    '8ssggghs': {
      'en': '',
      'es': '',
    },
    'my4khyql': {
      'en': '',
      'es': '',
    },
    '1ah9dy5p': {
      'en': '',
      'es': '',
    },
    'qza946jp': {
      'en': '',
      'es': '',
    },
    'y4iy5g1z': {
      'en': '',
      'es': '',
    },
    'cy9w7w06': {
      'en': '',
      'es': '',
    },
    '94p95iv3': {
      'en': '',
      'es': '',
    },
    'o14xte6c': {
      'en': '',
      'es': '',
    },
    'gx8xqgvg': {
      'en': '',
      'es': '',
    },
    '80yqyj2i': {
      'en': '',
      'es': '',
    },
    '5d9i5vyo': {
      'en': '',
      'es': '',
    },
    'cpvfoe6s': {
      'en': '',
      'es': '',
    },
    'x2h29ym4': {
      'en': '',
      'es': '',
    },
  },
].reduce((a, b) => a..addAll(b));
