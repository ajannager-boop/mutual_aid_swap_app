# Değişiklik Günlüğü

## [1.0.0] - 2026-12-24

### Eklendi
- **Paylaş marka kimliği**: özel çizim kalp logo (CustomPainter), gradyan tema, açık/koyu tema.
- **Kalıcı yerel depolama** (`shared_preferences`): demo verileri, oturum, tema, onboarding durumu.
- **Oturum kapısı**: splash → onboarding (ilk açılış) → giriş ya da doğrudan ana sayfa.
- **Kayıt ekranı**, şifre sıfırlama, çıkış yap.
- **Repository katmanı**: Auth, Request, Application, Message, User (Firebase + Demo implementasyonları).
- **İstek yaşam döngüsü**: oluştur, düzenle, sil, kapat; süre (3/7/14 gün), konum (ilçe), karşılık notu.
- **Bağlantılar**: ilgi gönder → durum (Bekliyor/Aktif/Tamamlandı/Reddedildi); kabul/red; sohbet.
- **Sohbet**: gerçek zamanlı mesaj akışı (Stream), zaman etiketi, tamamla + 1–5 yıldız puanlama.
- **"İsteklerim" ekranı**: gelen ilgileri kabul/red, düzenle, sil, kapat.
- **Bildirim merkezi**: zil ikonu + okunmamış rozeti, olay bildirimleri.
- **Profil & Ayarlar**: profil düzenleme (ad, e-posta, konum, beceriler), tema, dil, gizlilik, SSS, hakkında, hesap silme.
- **Harita sekmesi**: CustomPaint harita + pinler; "Yakınımdakiler" filtresi (ilçe bazlı).
- **Web marka dosyaları**: `index.html` meta/OG etiketleri, güncellenmiş `manifest.json`.
- **Firestore güvenlik kuralları** ve index tanımları.
- **Testler**: model JSON/copyWith testleri.

### Değişti
- Modeller `toJson/fromJson/copyWith` ile yenilendi; `RequestModel.status` durum makinesi (open/closed/completed/expired).
- `home_screen` repository stream'lerine bağlandı (gerçek zamanlı güncelleme).
- Ölü kod (`connections_screen`, `swipe_deck`, `firebase_service`) kaldırıldı.
- CI iş akışı web + analiz + test + format kontrolüne göre sadeleştirildi.

### Güvenlik
- `firestore.rules` ile kullanıcı/istek/bağlantı erişim kuralları tanımlandı.

### Düzeltmeler
- `demo_store.dart` içindeki Türkçe karakter bozulması (mojibake) giderildi; eski bozuk demo verileri `demo_schema` sürümü ile otomatik yenilenir.
- Web ikonları yeniden üretildi: kalp simgesi `GraphicsPath` ile düzgün çiziliyor (`tool/gen_icons.ps1`).
- Kartlarda isteyen adı + konum satırı, ana sayfada sıralama menüsü (En yeni / Süresi yakın) ve aramada 250 ms debounce eklendi.

## [0.1.0] - 2026-12-20
- İlk prototip: ekranlar, modeller, temel Firebase bağlantısı.
