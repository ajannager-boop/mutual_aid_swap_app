/// Basit TR/EN Ã§oklu dil altyapÄ±sÄ±.
/// KullanÄ±lan tÃ¼m metinler bu modÃ¼ldeki anahtarlarla deÄŸiÅŸtirilir.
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
      'privacy_title': 'Gizlilik Politikasi',
      'privacy_subtitle': 'Verileriniz nasil kullaniliyor?',
      'help_title': 'Yardim & SSS',
      'help_subtitle': 'Sik�a sorulan sorular',
      'about_title': 'Uygulama Hakkinda',
      'about_subtitle': 'Paylas v1.0.0',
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

      /* ---------- Chat ---------- */
      'chat_new_message': 'Yeni mesaj',
      'chat_message_body': '"{0}" sohbetine mesaj gönderdin.',
      'chat_complete_title': 'Yardımı tamamla',
      'chat_rate_prompt': 'Deneyimin nasıldı? Puan ver:',
      'chat_complete_body': '"{0}" tamamlandı ve {1} yıldız verildi.',
      'chat_complete_snack': 'Bağlantı tamamlandı. Teşekkürler! 🌟',
      'chat_empty': 'Henüz mesaj yok — ilk mesajı sen yaz 👋',
      'chat_hint': 'Mesaj yaz...',
      'chat_action_complete': 'Tamamla ve puanla',

      /* ---------- Notifications ---------- */
      'notif_empty_title': 'Henüz bildirim yok',
      'notif_empty_sub': 'İstek ve bağlantı hareketlerinde burada görünür.',

      /* ---------- Settings ---------- */
      'privacy_body': 'Demo modunda tüm veriler yalnızca cihazınızda (tarayıcı yerel depolaması) saklanır ve sunucuya gönderilmez.\n\nFirebase modunda veriler Google Firebase (Auth + Firestore) altyapısında saklanır. Konumunuz yalnızca semt/ilçe düzeyinde paylaşılır; kesin konumunuz kimseyle paylaşılmaz.',
      'help_body': '• Nasıl istek oluştururum? Ana sayfadaki "İstek Ekle" butonunu kullan.\n• İlgileniyorum ne yapar? İsteğe bağlantı isteği gönderir; Bağlantılar sekmesinden sohbete başlayabilirsin.\n• Yardımı nasıl tamamlarım? Sohbet ekranındaki ✓ butonuyla tamamlayıp puan verebilirsin.\n• Demo modu nedir? Sunucusuz çalışan örnek veri modudur; veriler cihazında saklanır.',
      'about_body': 'Paylaş — Yardımlaşma Ağı\nSürüm 1.0.0\n\nKomşular arası yardımlaşma ve karşılıklı destek platformu. İyilik paylaştıkça çoğalır. 💚',
      'delete_sub': 'Bu işlem geri alınamaz',

      /* ---------- My Requests ---------- */
      'myreqs_empty_title': 'Henüz istek oluşturmadın',
      'myreqs_empty_sub': 'Ana sayfadaki "İstek Ekle" ile başlayabilirsin.',
      'myreqs_incoming': 'Gelen ilgiler ({0})',
      'myreqs_close': 'Kapat',
      'myreqs_edit': 'Düzenle',
      'myreqs_delete': 'Sil',
      'myreqs_cancel': 'Vazgeç',
      'myreqs_delete_confirm_title': 'İsteği sil?',
      'myreqs_delete_confirm_body': '"{0}" kalıcı olarak silinecek.',
      'myreqs_delete_notif_title': 'İstek silindi',
      'myreqs_delete_notif_body': '"{0}" silindi.',
      'myreqs_close_notif_title': 'İstek kapatıldı',
      'myreqs_close_notif_body': '"{0}" kapatıldı.',
      'myreqs_accept_title': 'Bağlantı kabul edildi',
      'myreqs_accept_body': 'İlgi kabul edildi, sohbet başlayabilir.',
      'myreqs_reject_title': 'Bağlantı reddedildi',
      'myreqs_reject_body': 'İlgi reddedildi.',
      'status_open': 'Açık',
      'status_closed': 'Kapatıldı',
      'status_expired': 'Süresi doldu',      'ok': 'Tamam',
      'interest_recorded': 'İlgi kaydedildi — Bağlantılar sekmesine eklendi.',
      'interest_failed': 'İlgi kaydedilemedi, tekrar deneyin.',
      'interest_notif_title': 'Yeni ilgi',
      'interest_notif_body': '"{0}" için ilgi kaydedildi. Bağlantılar sekmesinden sohbete başlayabilirsin.',
      'request_missing': 'İstek artık mevcut değil.', 

      /* ---------- Profile Edit ---------- */
      'profile_title': 'Profili Düzenle',
      'profile_name_label': 'Ad Soyad',
      'profile_email_label': 'E-posta',
      'profile_location_label': 'Konum (semt / ilçe)',
      'profile_skills_label': 'Beceriler / Yapabileceklerin',
      'profile_save': 'Kaydet',
      'profile_name_error': 'Adınızı girin',
      'profile_save_error': 'Kaydedilemedi, tekrar deneyin.',
      'profile_demo_email': 'demo@paylas.app',

      /* ---------- Request Form ---------- */
      'form_edit_title': 'İsteği Düzenle',
      'form_new_title': 'Yeni İstek Oluştur',
      'form_title_label': 'Başlık',
      'form_desc_label': 'Açıklama',
      'form_reward_label': 'Karşılık / teşekkür notu (opsiyonel)',
      'form_category_label': 'Kategori',
      'form_location_label': 'Konum',
      'form_duration_label': 'Süre',
      'form_cancel': 'İptal',
      'form_save': 'Kaydet',
      'form_create': 'Oluştur',
      'form_empty_error': 'Lütfen başlık ve açıklama girin',
      'form_error': 'Kayıt hatası: {0}',
      'form_notif_updated_title': 'İstek güncellendi',
      'form_notif_updated_body': '"{0}" güncellendi.',
      'form_notif_published_title': 'İstek yayınlandı',
      'form_notif_published_body': '"{0}" paylaşıldı.',

      /* ---------- Home ---------- */
      'home_section_title': 'Aktif İstekler',

      /* ---------- Categories ---------- */
      'cat_yemek': 'Yemek',
      'cat_temizlik': 'Temizlik',
      'cat_el_isi': 'El İşi',
      'cat_diger': 'Diğer',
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
      'about_subtitle': 'Paylaş v1.0.0',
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
      'request_missing': 'Request no longer available.', 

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

