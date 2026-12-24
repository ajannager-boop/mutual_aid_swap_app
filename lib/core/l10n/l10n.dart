/// Basit TR/EN çoklu dil altyapısı.
/// Kullanılan tüm metinler bu modüldeki anahtarlarla değiştirilir.
class L10n {
  L10n._();

  static String _locale = 'tr';

  static final Map<String, Map<String, String>> _translations = {
    'tr': {
      'home_hello': 'Merhaba 👋',
      'home_subtitle': 'Bugün kime yardım ediyoruz?',
      'tab_home': 'Ana Sayfa',
      'tab_map': 'Harita',
      'tab_connections': 'Bağlantılar',
      'tab_profile': 'Profil',
      'home_active_title': 'Aktif İstekler',
      'sort_new': 'En yeni',
      'sort_soon': 'Süresi yakın',
      'search_hint': 'İstek ara...',
      'all': 'Tümü',
      'nearby_label': 'Yakınımdakiler · {0}',
      'empty_title': 'Uygun istek bulunamadı',
      'empty_subtitle':
          'Farklı bir kategori seçebilir veya yeni istek ekleyebilirsin.',
      'demo_badge': 'Demo Modu',
      'add_fab': 'İstek Ekle',
      'settings_title': 'Ayarlar',
      'dark_theme': 'Koyu Tema',
      'lang': 'Dil',
      'lang_options': 'Türkçe / English',
      'privacy_title': 'Gizlilik Politikası',
      'help_title': 'Yardım & SSS',
      'about_title': 'Uygulama Hakkında',
      'logout': 'Çıkış Yap',
      'delete_account': 'Hesabımı Sil',
      'confirm_delete_title': 'Hesabı sil?',
      'confirm_delete_body':
          'Tüm yerel veriler ve demo profili silinecek. Bu işlem geri alınamaz.',
      'sort_tooltip': 'Sırala',
    },
    'en': {
      'home_hello': 'Hello 👋',
      'home_subtitle': 'How can we help you today?',
      'tab_home': 'Home',
      'tab_map': 'Map',
      'tab_connections': 'Connections',
      'tab_profile': 'Profile',
      'home_active_title': 'Active Requests',
      'sort_new': 'Newest',
      'sort_soon': 'Expiring soon',
      'search_hint': 'Search requests...',
      'all': 'All',
      'nearby_label': 'Nearby · {0}',
      'empty_title': 'No matching requests',
      'empty_subtitle':
          'Try another category or add a new request.',
      'demo_badge': 'Demo Mode',
      'add_fab': 'Add Request',
      'settings_title': 'Settings',
      'dark_theme': 'Dark Theme',
      'lang': 'Language',
      'lang_options': 'Turkish / English',
      'privacy_title': 'Privacy Policy',
      'help_title': 'Help & FAQ',
      'about_title': 'About',
      'logout': 'Log Out',
      'delete_account': 'Delete Account',
      'confirm_delete_title': 'Delete account?',
      'confirm_delete_body':
          'All local data and the demo profile will be deleted. This cannot be undone.',
      'sort_tooltip': 'Sort by',
    },
  };

  static void setLocale(String locale) => _locale = locale;

  static String get currentLocale => _locale;

  static String get currentLocaleName => currentLocale == 'tr' ? 'Türkçe' : 'English';

  static String t(String key, {List<String> args = const []}) {
    final map = _translations[_locale];
    if (map == null || !map.containsKey(key)) return key;
    var s = map[key]!;
    for (var i = 0; i < args.length; i++) {
      s = s.replaceAll('{${i}}', args[i]);
    }
    return s;
  }
}
