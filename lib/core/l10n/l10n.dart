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
      'loc_get': 'Konumumu Al',
      'loc_error': 'Konum alınamadı',
      'loc_granted': 'Konum izni verildi',
      'map_title': 'Yakındaki İstekler',
      'map_subtitle': 'Haritadan çevrendeki yardım isteklerini keşfet.',
      'connections_title': 'Bağlantılar',
      'connections_subtitle': 'İlgilendiğin istekler ve durumları',
      'no_connections': 'Henüz bağlantı yok',
      'no_connections_sub': 'Bir isteğe "İlgileniyorum" deyince burada görünür.',
      'edit_profile': 'Profili Düzenle',
      'my_requests': 'İsteklerim',
      'notifications': 'Bildirimler',
      'chat_button': 'Sohbet',
      'user_placeholder': 'Kullanıcı',
      'interest_stat': 'İlgi',
      'help_stat': 'Yardım',
      'rating_stat': 'Puan',
      'status_pending': 'Bekliyor',
      'status_active': 'Aktif',
      'status_completed': 'Tamamlandı',
      'status_rejected': 'Reddedildi',
      'request_fallback': 'İstek',
      'open_requests': '{0} açık istek',
      'interest_count': '{0} ilgi',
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
      'loc_get': 'Get My Location',
      'loc_error': 'Unable to get location',
      'loc_granted': 'Location permission granted',
      'map_title': 'Nearby Requests',
      'map_subtitle': 'Discover help requests around you on the map.',
      'connections_title': 'Connections',
      'connections_subtitle': 'Requests you showed interest in and their status',
      'no_connections': 'No connections yet',
      'no_connections_sub': 'Once you say "I\'m interested" on a request, it will appear here.',
      'edit_profile': 'Edit Profile',
      'my_requests': 'My Requests',
      'notifications': 'Notifications',
      'chat_button': 'Message',
      'user_placeholder': 'User',
      'interest_stat': 'Interests',
      'help_stat': 'Help',
      'rating_stat': 'Rating',
      'status_pending': 'Pending',
      'status_active': 'Active',
      'status_completed': 'Completed',
      'status_rejected': 'Rejected',
      'request_fallback': 'Request',
      'open_requests': '{0} open requests',
      'interest_count': '{0} interests',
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
      s = s.replaceAll('{$i}', args[i]);
    }
    return s;
  }
}
