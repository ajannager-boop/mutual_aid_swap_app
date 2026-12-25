/// Basit TR/EN Ã§oklu dil altyapÄ±sÄ±.
/// KullanÄ±lan tÃ¼m metinler bu modÃ¼ldeki anahtarlarla deÄŸiÅŸtirilir.
class L10n {
  L10n._();

  static String _locale = 'tr';

  static final Map<String, Map<String, String>> _translations = {
    'tr': {
      'home_hello': 'Merhaba ðŸ‘‹',
      'home_subtitle': 'BugÃ¼n kime yardÄ±m ediyoruz?',
      'tab_home': 'Ana Sayfa',
      'tab_map': 'Harita',
      'tab_connections': 'BaÄŸlantÄ±lar',
      'tab_profile': 'Profil',
      'home_active_title': 'Aktif Ä°stekler',
      'sort_new': 'En yeni',
      'sort_soon': 'SÃ¼resi yakÄ±n',
      'search_hint': 'Ä°stek ara...',
      'all': 'TÃ¼mÃ¼',
      'nearby_label': 'YakÄ±nÄ±mdakiler Â· {0}',
      'empty_title': 'Uygun istek bulunamadÄ±',
      'empty_subtitle':
          'FarklÄ± bir kategori seÃ§ebilir veya yeni istek ekleyebilirsin.',
      'demo_badge': 'Demo Modu',
      'add_fab': 'Ä°stek Ekle',
      'settings_title': 'Ayarlar',
      'dark_theme': 'Koyu Tema',
      'lang': 'Dil',
      'lang_options': 'TÃ¼rkÃ§e / English',
      'privacy_title': 'Gizlilik PolitikasÄ±',
      'help_title': 'YardÄ±m & SSS',
      'about_title': 'Uygulama HakkÄ±nda',
      'logout': 'Ã‡Ä±kÄ±ÅŸ Yap',
      'delete_account': 'HesabÄ±mÄ± Sil',
      'confirm_delete_title': 'HesabÄ± sil?',
      'confirm_delete_body':
          'TÃ¼m yerel veriler ve demo profili silinecek. Bu iÅŸlem geri alÄ±namaz.',
      'sort_tooltip': 'SÄ±rala',
      'loc_get': 'Konumumu Al',
      'loc_error': 'Konum alÄ±namadÄ±',
      'loc_granted': 'Konum izni verildi',
      'map_title': 'YakÄ±ndaki Ä°stekler',
      'map_subtitle': 'Haritadan Ã§evrendeki yardÄ±m isteklerini keÅŸfet.',
      'connections_title': 'BaÄŸlantÄ±lar',
      'connections_subtitle': 'Ä°lgilendiÄŸin istekler ve durumlarÄ±',
      'no_connections': 'HenÃ¼z baÄŸlantÄ± yok',
      'no_connections_sub': 'Bir isteÄŸe "Ä°lgileniyorum" deyince burada gÃ¶rÃ¼nÃ¼r.',
      'edit_profile': 'Profili DÃ¼zenle',
      'my_requests': 'Ä°steklerim',
      'notifications': 'Bildirimler',
      'chat_button': 'Sohbet',
      'user_placeholder': 'KullanÄ±cÄ±',
      'interest_stat': 'Ä°lgi',
      'help_stat': 'YardÄ±m',
      'rating_stat': 'Puan',
      'status_pending': 'Bekliyor',
      'status_active': 'Aktif',
      'status_completed': 'TamamlandÄ±',
      'status_rejected': 'Reddedildi',
      'request_fallback': 'Ä°stek',
      'open_requests': '{0} aÃ§Ä±k istek',
      'interest_count': '{0} ilgi',

      /* ---------- Chat ---------- */
      'chat_new_message': 'Yeni mesaj',
      'chat_message_body': '"{0}" sohbetine mesaj gÃ¶nderdin.',
      'chat_complete_title': 'YardÄ±mÄ± tamamla',
      'chat_rate_prompt': 'Deneyimin nasÄ±ldÄ±? Puan ver:',
      'chat_complete_body': '"{0}" tamamlandÄ± ve {1} yÄ±ldÄ±z verildi.',
      'chat_complete_snack': 'BaÄŸlantÄ± tamamlandÄ±. TeÅŸekkÃ¼rler! ðŸŒŸ',
      'chat_empty': 'HenÃ¼z mesaj yok â€” ilk mesajÄ± sen yaz ðŸ‘‹',
      'chat_hint': 'Mesaj yaz...',
      'chat_action_complete': 'Tamamla ve puanla',

      /* ---------- Notifications ---------- */
      'notif_empty_title': 'HenÃ¼z bildirim yok',
      'notif_empty_sub': 'Ä°stek ve baÄŸlantÄ± hareketlerinde burada gÃ¶rÃ¼nÃ¼r.',

      /* ---------- Settings ---------- */
      'privacy_body': 'Demo modunda tÃ¼m veriler yalnÄ±zca cihazÄ±nÄ±zda (tarayÄ±cÄ± yerel depolamasÄ±) saklanÄ±r ve sunucuya gÃ¶nderilmez.\n\nFirebase modunda veriler Google Firebase (Auth + Firestore) altyapÄ±sÄ±nda saklanÄ±r. Konumunuz yalnÄ±zca semt/ilÃ§e dÃ¼zeyinde paylaÅŸÄ±lÄ±r; kesin konumunuz kimseyle paylaÅŸÄ±lmaz.',
      'help_body': 'â€¢ NasÄ±l istek oluÅŸtururum? Ana sayfadaki "Ä°stek Ekle" butonunu kullan.\nâ€¢ Ä°lgileniyorum ne yapar? Ä°steÄŸe baÄŸlantÄ± isteÄŸi gÃ¶nderir; BaÄŸlantÄ±lar sekmesinden sohbete baÅŸlayabilirsin.\nâ€¢ YardÄ±mÄ± nasÄ±l tamamlarÄ±m? Sohbet ekranÄ±ndaki âœ“ butonuyla tamamlayÄ±p puan verebilirsin.\nâ€¢ Demo modu nedir? Sunucusuz Ã§alÄ±ÅŸan Ã¶rnek veri modudur; veriler cihazÄ±nda saklanÄ±r.',
      'about_body': 'PaylaÅŸ â€” YardÄ±mlaÅŸma AÄŸÄ±\nSÃ¼rÃ¼m 1.0.0\n\nKomÅŸular arasÄ± yardÄ±mlaÅŸma ve karÅŸÄ±lÄ±klÄ± destek platformu. Ä°yilik paylaÅŸtÄ±kÃ§a Ã§oÄŸalÄ±r. ðŸ’š',
      'delete_sub': 'Bu iÅŸlem geri alÄ±namaz',

      /* ---------- My Requests ---------- */
      'myreqs_empty_title': 'HenÃ¼z istek oluÅŸturmadÄ±n',
      'myreqs_empty_sub': 'Ana sayfadaki "Ä°stek Ekle" ile baÅŸlayabilirsin.',
      'myreqs_incoming': 'Gelen ilgiler ({0})',
      'myreqs_close': 'Kapat',
      'myreqs_edit': 'DÃ¼zenle',
      'myreqs_delete': 'Sil',
      'myreqs_cancel': 'VazgeÃ§',
      'myreqs_delete_confirm_title': 'Ä°steÄŸi sil?',
      'myreqs_delete_confirm_body': '"{0}" kalÄ±cÄ± olarak silinecek.',
      'myreqs_delete_notif_title': 'Ä°stek silindi',
      'myreqs_delete_notif_body': '"{0}" silindi.',
      'myreqs_close_notif_title': 'Ä°stek kapatÄ±ldÄ±',
      'myreqs_close_notif_body': '"{0}" kapatÄ±ldÄ±.',
      'myreqs_accept_title': 'BaÄŸlantÄ± kabul edildi',
      'myreqs_accept_body': 'Ä°lgi kabul edildi, sohbet baÅŸlayabilir.',
      'myreqs_reject_title': 'BaÄŸlantÄ± reddedildi',
      'myreqs_reject_body': 'Ä°lgi reddedildi.',
      'status_open': 'AÃ§Ä±k',
      'status_closed': 'KapatÄ±ldÄ±',
      'status_expired': 'SÃ¼resi doldu',      'ok': 'Tamam',
      'interest_recorded': 'Ä°lgi kaydedildi â€” BaÄŸlantÄ±lar sekmesine eklendi.',
      'interest_failed': 'Ä°lgi kaydedilemedi, tekrar deneyin.',
      'interest_notif_title': 'Yeni ilgi',
      'interest_notif_body': '"{0}" iÃ§in ilgi kaydedildi. BaÄŸlantÄ±lar sekmesinden sohbete baÅŸlayabilirsin.',
      'request_missing': 'Ä°stek artÄ±k mevcut deÄŸil.'

      /* ---------- Profile Edit ---------- */
      'profile_title': 'Profili DÃ¼zenle',
      'profile_name_label': 'Ad Soyad',
      'profile_email_label': 'E-posta',
      'profile_location_label': 'Konum (semt / ilÃ§e)',
      'profile_skills_label': 'Beceriler / Yapabileceklerin',
      'profile_save': 'Kaydet',
      'profile_name_error': 'AdÄ±nÄ±zÄ± girin',
      'profile_save_error': 'Kaydedilemedi, tekrar deneyin.',
      'profile_demo_email': 'demo@paylas.app',

      /* ---------- Request Form ---------- */
      'form_edit_title': 'Ä°steÄŸi DÃ¼zenle',
      'form_new_title': 'Yeni Ä°stek OluÅŸtur',
      'form_title_label': 'BaÅŸlÄ±k',
      'form_desc_label': 'AÃ§Ä±klama',
      'form_reward_label': 'KarÅŸÄ±lÄ±k / teÅŸekkÃ¼r notu (opsiyonel)',
      'form_category_label': 'Kategori',
      'form_location_label': 'Konum',
      'form_duration_label': 'SÃ¼re',
      'form_cancel': 'Ä°ptal',
      'form_save': 'Kaydet',
      'form_create': 'OluÅŸtur',
      'form_empty_error': 'LÃ¼tfen baÅŸlÄ±k ve aÃ§Ä±klama girin',
      'form_error': 'KayÄ±t hatasÄ±: {0}',
      'form_notif_updated_title': 'Ä°stek gÃ¼ncellendi',
      'form_notif_updated_body': '"{0}" gÃ¼ncellendi.',
      'form_notif_published_title': 'Ä°stek yayÄ±nlandÄ±',
      'form_notif_published_body': '"{0}" paylaÅŸÄ±ldÄ±.',

      /* ---------- Home ---------- */
      'home_section_title': 'Aktif Ä°stekler',

      /* ---------- Categories ---------- */
      'cat_yemek': 'Yemek',
      'cat_temizlik': 'Temizlik',
      'cat_el_isi': 'El Ä°ÅŸi',
      'cat_diger': 'DiÄŸer',
    },
    'en': {
      'home_hello': 'Hello ðŸ‘‹',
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
      'nearby_label': 'Nearby Â· {0}',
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

      /* ---------- Chat ---------- */
      'chat_new_message': 'New message',
      'chat_message_body': 'Messaged in the "{0}" chat.',
      'chat_complete_title': 'Complete help',
      'chat_rate_prompt': 'How was the experience? Rate:',
      'chat_complete_body': '"{0}" completed and {1} star(s) given.',
      'chat_complete_snack': 'Connection completed. Thank you! ðŸŒŸ',
      'chat_empty': 'No messages yet â€” write the first message ðŸ‘‹',
      'chat_hint': 'Type a message...',
      'chat_action_complete': 'Complete and rate',

      /* ---------- Notifications ---------- */
      'notif_empty_title': 'No notifications yet',
      'notif_empty_sub': 'Request and connection activity will appear here.',

      /* ---------- Settings ---------- */
      'privacy_body': 'In demo mode, all data is stored only on your device (browser local storage) and is not sent to a server.\n\nIn Firebase mode, data is stored in Google Firebase (Auth + Firestore) infrastructure. Your location is shared only at neighborhood/district level; your exact location is never shared with anyone.',
      'help_body': 'â€¢ How do I create a request? Use the "Add Request" button on the home screen.\nâ€¢ What does "I\'m interested" do? It sends a connection request to the request; you can start a chat from the Connections tab.\nâ€¢ How do I complete help? Complete it with the âœ“ button on the chat screen and give a rating.\nâ€¢ What is demo mode? A serverless example data mode; data is stored on your device.',
      'about_body': 'PaylaÅŸ â€” YardÄ±mlaÅŸma AÄŸÄ±\nSÃ¼rÃ¼m 1.0.0\n\nKomÅŸular arasÄ± yardÄ±mlaÅŸma ve karÅŸÄ±lÄ±klÄ± destek platformu. Ä°yilik paylaÅŸtÄ±kÃ§a Ã§oÄŸalÄ±r. ðŸ’š',
      'delete_sub': 'This action cannot be undone',

      /* ---------- My Requests ---------- */
      'myreqs_empty_title': "You haven't created any requests yet",
      'myreqs_empty_sub': 'Start with "Add Request" on the home screen.',
      'myreqs_incoming': 'Incoming interests ({0})',
      'myreqs_close': 'Close',
      'myreqs_edit': 'Edit',
      'myreqs_delete': 'Delete',
      'myreqs_cancel': 'Cancel',
      'myreqs_delete_confirm_title': 'Delete request?',
      'myreqs_delete_confirm_body': '"{0}" will be permanently deleted.',
      'myreqs_delete_notif_title': 'Request deleted',
      'myreqs_delete_notif_body': '"{0}" deleted.',
      'myreqs_close_notif_title': 'Request closed',
      'myreqs_close_notif_body': '"{0}" closed.',
      'myreqs_accept_title': 'Connection accepted',
      'myreqs_accept_body': 'Interest accepted, chat can start.',
      'myreqs_reject_title': 'Connection rejected',
      'myreqs_reject_body': 'Interest rejected.',
      'status_open': 'Open',
      'status_closed': 'Closed',
      'status_expired': 'Expired',      'ok': 'OK',
      'interest_recorded': 'Interest recorded â€” added to Connections tab.',
      'interest_failed': 'Could not record interest, try again.',
      'interest_notif_title': 'New interest',
      'interest_notif_body': 'Interest recorded for "{0}". You can start a chat from the Connections tab.',
      'request_missing': 'Request no longer available.'

      /* ---------- Profile Edit ---------- */
      'profile_title': 'Edit Profile',
      'profile_name_label': 'Name Surname',
      'profile_email_label': 'Email',
      'profile_location_label': 'Location (district)',
      'profile_skills_label': 'Skills / What you can do',
      'profile_save': 'Save',
      'profile_name_error': 'Please enter your name',
      'profile_save_error': 'Could not save, please try again.',
      'profile_demo_email': 'demo@paylas.app',

      /* ---------- Request Form ---------- */
      'form_edit_title': 'Edit Request',
      'form_new_title': 'Create New Request',
      'form_title_label': 'Title',
      'form_desc_label': 'Description',
      'form_reward_label': 'Reward / thank you note (optional)',
      'form_category_label': 'Category',
      'form_location_label': 'Location',
      'form_duration_label': 'Duration',
      'form_cancel': 'Cancel',
      'form_save': 'Save',
      'form_create': 'Create',
      'form_empty_error': 'Please enter title and description',
      'form_error': 'Save error: {0}',
      'form_notif_updated_title': 'Request updated',
      'form_notif_updated_body': '"{0}" updated.',
      'form_notif_published_title': 'Request published',
      'form_notif_published_body': '"{0}" shared.',

      /* ---------- Home ---------- */
      'home_section_title': 'Active Requests',

      /* ---------- Categories ---------- */
      'cat_yemek': 'Food',
      'cat_temizlik': 'Cleaning',
      'cat_el_isi': 'Handicraft',
      'cat_diger': 'Other',

      /* ---------- Time ---------- */
      'time_now': 'now',
      'time_min_ago': '{0} min ago',
      'time_hour_ago': '{0} hours ago',
      'time_day_ago': '{0} days ago',
    },
  };

  static void setLocale(String locale) => _locale = locale;

  static String get currentLocale => _locale;

  static String get currentLocaleName => currentLocale == 'tr' ? 'TÃ¼rkÃ§e' : 'English';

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

