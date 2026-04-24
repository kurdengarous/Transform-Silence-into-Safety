# SessizDeprem 📱🛡️

---

**Öğrenci:** Ahmet Enes Kıranşal
**Okul No:** 24080410214

---

> **"Sessizliği Güvenliğe Dönüştürün" (Transform Silence into Safety)**

SessizDeprem, **Türkiye'deki işitme engelli bireyler** için özel olarak tasarlanmış bir Flutter mobil uygulamasıdır. Deprem durumlarında resmi API verilerini ve cihaz sensörlerini birleştirerek, sarsıntı uyarılarını çoklu-duyusal alarmlara (titreşim, ışık, görsel) dönüştürür ve kritik güvenlik açığını kapatır.

[![Flutter Version](https://img.shields.io/badge/Flutter-3.24+-02569B?logo=flutter)](https://flutter.dev)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Accessibility](https://img.shields.io/badge/Accessibility-WCAG%20AA-orange)](https://www.w3.org/WAI/standards-guidelines/wcag/)
[![Problem Space](https://img.shields.io/badge/Problem%20Space-Earthquake%20Safety-red)](https://en.wikipedia.org/wiki/Earthquakes_in_Turkey)

---

## 🚩 Giriş

Türkiye, dünyanın en aktif deprem kuşaklarından birinde yer almaktadır. Mevcut deprem uyarı sistemleri öncelikli olarak **işitme yetisine dayalı** siren ve sesli bildirimler kullanmaktadır. Bu yaklaşım, Türkiye'deki **3 milyonu aşkın işitme engelli birey** için ciddi bir erişilebilirlik ve güvenlik açığı oluşturmaktadır.

**SessizDeprem**, bu sorunu şu temel çözümlerle ele alır:

| Sorun | Çözüm |
| :--- | :--- |
| Sesli uyarılar duyulamaz | Özel Morse kodlu titreşim desenleri |
| Internet kesintisi | İvmeölçer tabanlı yerel sensör tespiti |
| Görsel dikkat çekme | 2Hz frekansında flaş ekran uyarıları |
| Panik anında karar | Dev "GÜVENDEYİM" butonu ile basit eylem |

### Projenin Öne Çıkan Özellikleri

✅ **Mobil-Özel Teknoloji:** İvmeölçer, haptik motor, GPS gibi cihaz donanımlarını doğrudan kullanır. Web uygulaması olarak **çalıştırılamaz**.

✅ **Çift Kaynaklı Tespit:** Hem AFAD/Kandilli API'sinden gelen resmi deprem verilerini hem de cihazın ivmeölçer sensöründen alınan fiziksel tremor verilerini birleştirir.

✅ **Erişilebilirlik Öncelikli:** WCAG 2.1 AA standartlarına uygun yüksek kontrastlı görsel tasarım, büyük dokunma hedefleri (60-80dp) ve ekran okuyucu uyumluluğu.

✅ **Çevrimdışı Çalışabilirlik:** İnternet bağlantısı olmadan dahi sensör tabanlı uyarı ve yerel güvenlik rehberine erişim.

✅ **Hayat Kurtaran Gecikme:** İşitme engelli bireylerin depremi saniyeler önce fark etmesini sağlayarak kritik kaçış süresini maximize eder.

---

## ✨ Özellik Listesi (Features)

### 🔔 Çift Kaynaklı Deprem Tespiti
- AFAD/Kandilli API'sinden gerçek zamanlı deprem verisi
- İvmeölçer sensör füzyonu ile yerel tremor algılama
- İki kaynağın birleşik güven skoruna göre uyarı tetikleme

### 📳 Özelleştirilmiş Haptik Geri Bildirim
- "Uzun-Kısa-Uzun" Morse kodlu deprem titreşim deseni
- Standart bildirimlerden ayırt edilebilir, yoğun intensite
- Rahatsız Etmeyin modunda bile çalışabilir (platform izinler dahilinde)

### 💡 Görsel Acil Durum Sistemi
- Tam ekran kırmızı flaş uyarı (2Hz güvenli frekans)
- "ÇÖK - KAPAN - TUTUN" büyük yazı talimatları
- Parlaklık otomatik artırma ile maksimum görünürlük

### 📴 Çevrimdışı Öncelikli Mimari
- İnternet olmadan yerel sensör tabanlı uyarı
- SQLite veritabanında çevrimdışı güvenlik rehberi
- Son deprem verilerinin lokal önbelleklenmesi

### 📍 Otomatik Konum Bildirimi
- Deprem sonrası önceden tanımlanmış kişilere SMS
- GPS koordinatları ile otomatik konum paylaşımı
- Kullanıcı onaylı güvenli temas yönetimi

---

## 🔬 Teknik Derinlik (Deep Dive)

### Sensör Füzyon Mantığı
```
┌─────────────────────────────────────────────────────────┐
│                    EARTHQUAKE ALERT LOGIC               │
├─────────────────────────────────────────────────────────┤
│                                                         │
│   [AFAD API] ─────┐                                     │
│        │          │         ┌──────────────┐            │
│        ▼          │         │   CONFIDENCE │            │
│   API_TRIGGER ────┼────────►│    SCORE     │────► ALERT │
│                   │         └──────────────┘            │
│ [ACCELEROMETER] ──┘              ▲                      │
│        │                        │                      │
│        ▼                        │                      │
│   SENSOR_TRIGGER ───────────────┘                      │
│                                                         │
└─────────────────────────────────────────────────────────┘
```

**Eşik Değerleri:**
- `Magnitude >= 4.0`: Yüksek risk deprem (API tetikleyicisi)
- `Accelerometer > 12.0 m/s²`: Yerel sarsıntı algılaması
- `Accelerometer > 15.0 m/s²`: Kritik tremor, anında uyarı

### Durum Yönetimi (Provider Pattern)
```dart
class EarthquakeProvider extends ChangeNotifier {
  List<Earthquake> _earthquakes = [];
  bool _isAlertActive = false;
  double _lastSensorReading = 0.0;
  // ...
}
```

### Temassız İletişim Protokolü
```dart
Vibration.vibrate(
  pattern: [500, 1000, 500, 2000, 500, 1000],
  intensities: [0, 255, 0, 255, 0, 255],
  repeat: 0,
);
```

---

## 📡 API Dokümantasyonu

### Kandilli Rasathanesi API (Birincil)
```
GET https://api.orhanaydogdu.com.tr/deprem/kandilli/live
```

**Yanıt Formatı:**
```json
{
  "status": 200,
  "result": [
    {
      "id": "2024-01-15-10:30:00",
      "yer": "İstanbul Boğazı",
      "mag": 4.2,
      "date": "2024-01-15 10:30:00",
      "lat": 41.1234,
      "lng": 29.5678,
      "depth": 5.0,
      "rms": "2024-01-15-10:30:00"
    }
  ]
}
```

### Fallback Mekanizması
- API yanıt vermezse → SQLite önbellek kullanılır
- İvmeölçer verisi → Her iki kaynak da başarısız olursa yedek tetikleyici

---

## 🖼️ Görsel Örnekler

### Ana Ekran (Ana Sayfa)
```
┌─────────────────────────────┐
│  SessizDeprem         ⚙️    │
├─────────────────────────────┤
│                             │
│  ┌───────────────────────┐  │
│  │ 🔴 5.2  │  İstanbul   │  │
│  │         │  14:30      │  │
│  └───────────────────────┘  │
│                             │
│  ┌───────────────────────┐  │
│  │ 🟡 3.1  │  Aegean     │  │
│  │         │  12:15      │  │
│  └───────────────────────┘  │
│                             │
├─────────────────────────────┤
│  📖 GÜVENLİK  │  👥 YAKINLARIM │
└─────────────────────────────┘
```

### Acil Durum Uyarı Ekranı
```
┌─────────────────────────────┐
│                             │
│        ⚠️ UYARI ⚠️          │
│                             │
│     DEPREM UYARISI!         │
│                             │
│   ━━━━━━━━━━━━━━━━━━━━━━━   │
│                             │
│     ÇÖK - KAPAN - TUTUN     │
│                             │
│   ━━━━━━━━━━━━━━━━━━━━━━━   │
│                             │
│  ┌───────────────────────┐   │
│  │                       │   │
│  │     GÜVENDEYİM        │   │
│  │                       │   │
│  └───────────────────────┘   │
│                             │
└─────────────────────────────┘
```

### Erişilebilirlik Özellikleri
| Özellik | Değer | Standart |
| :--- | :--- | :--- |
| Kontrast Oranı | 7:1+ | WCAG AA (4.5:1) |
| Dokunma Hedefi | 60-80dp | WCAG (48dp) |
| Yazı Boyutu | 18-48sp | Sistem ayarlarına saygı |
| Flaş Frekansı | 2Hz | Epilepsi güvenli |

---

## 🛠️ Gelişmiş Kurulum

### Gereksinimler
- Flutter SDK 3.24+
- Android SDK 21+ / iOS 12+
- Fiziksel cihaz (sensör testleri için emülatör yetersiz)

### Adımlar

1. **Depoyu Klonlayın:**
   ```bash
   git clone https://github.com/yourusername/sessiz-deprem.git
   cd sessiz-deprem
   ```

2. **Bağımlılıkları Yükleyin:**
   ```bash
   flutter pub get
   ```

3. **Android Manifest Düzenlemeleri:**
   ```xml
   <!-- Android/app/src/main/AndroidManifest.xml -->
   <uses-permission android:name="android.permission.VIBRATE"/>
   <uses-permission android:name="android.permission.ACCESS_FINE_LOCATION"/>
   <uses-permission android:name="android.permission.ACCESS_NOTIFICATION_POLICY"/>
   <uses-permission android:name="android.permission.SEND_SMS"/>
   ```

4. **Uygulamayı Çalıştırın:**
   ```bash
   flutter run --release
   ```

### Hata Ayıklama
- **Sensör Testi:** `flutter run` sonrası cihazı hafifçe sallayın
- **Titreşim Testi:** Android ayarlarında "Haptic feedback" etkinleştirin
- **Bildirim Testi:** AFAD'ın son depremlerini [bu linkten](https://www.afad.gov.tr/deprem/türkiye-depremleri) takip edin

---

## 📂 Klasör Yapısı

```
sessiz_deprem/
├── lib/
│   ├── main.dart                          # Uygulama giriş noktası
│   │
│   ├── core/
│   │   ├── error/
│   │   │   └── exceptions.dart             # Özel hata sınıfları
│   │   ├── usecases/
│   │   │   └── usecase.dart                # Base use case sınıfı
│   │   └── utils/
│   │       ├── sensor_service.dart         # İvmeölçer servisi
│   │       ├── vibration_service.dart      # Titreşim servisi
│   │       ├── notification_service.dart   # Bildirim servisi
│   │       └── theme.dart                  # Yüksek kontrast tema
│   │
│   ├── data/
│   │   ├── datasources/
│   │   │   └── database_service.dart        # SQLite veritabanı
│   │   ├── models/
│   │   │   └── earthquake_model.dart        # API yanıt modeli
│   │   └── repositories/
│   │       └── earthquake_repository_impl.dart
│   │
│   ├── domain/
│   │   ├── entities/
│   │   │   └── earthquake.dart             # Deprem varlık sınıfı
│   │   └── repositories/
│   │       └── earthquake_repository.dart   # Repository arayüzü
│   │
│   └── presentation/
│       ├── providers/
│       │   └── earthquake_provider.dart    # State management
│       ├── screens/
│       │   ├── home_screen.dart            # Ana ekran
│       │   └── safety_guide_screen.dart    # Güvenlik rehberi
│       └── widgets/
│           └── alert_overlay.dart          # Acil durum widget
│
├── assets/
│   ├── images/                             # Görsel kaynaklar
│   └── data/
│       └── safety_guide.json               # Çevrimdışı rehber verisi
│
├── pubspec.yaml                            # Bağımlılıklar
├── PRD.md                                  # Ürün gereksinim dokümanı
├── ACCESSIBILITY.md                        # Erişilebilirlik raporu
└── README.md                               # Bu dosya
```

---

## 📅 Haftalık Kurs Haritalama

| Hafta | Odak Alanı | Uygulanan Modül |
| :--- | :--- | :--- |
| H1-2 | Araştırma & Problem Validasyonu | PRD.md, işitme engelli kullanıcı mülakatları |
| H3-4 | Temel Mantık | `sensor_service.dart`, API entegrasyonu |
| H5-6 | UI/UX & Erişilebilirlik | `alert_overlay.dart`, WCAG AA tema |
| H7-8 | Kalıcılık & Entegrasyon | `database_service.dart`, SMS konum paylaşımı |

---

## 🧪 Kullanıcı Validasyonu (Simüle Edilmiş)

### Kullanıcı 1: Ahmet (İşitme Engelli, 34)
> "TV uyarılarını kaçırıyorum. Deprem için farklı titreşen bir telefon hayatımı kurtarır."
- **Çıktı:** WhatsApp'tan ayırt edilebilir "Uzun-Kısa-Uzun" Morse deseni eklendi.

### Kullanıcı 2: Ayşe (Ağır İşitme Engelli, 62)
> "Panik anında butonlar genellikle benim için çok küçük oluyor."
- **Çıktı:** "Panik Modu" uygulandı: Tek devasa "GÜVENDEYİM" butonu.

### Kullanıcı 3: Mehmet (UX Uzmanı)
> "Flaş ritmik olmalı ama nöbet tetiklememeli."
- **Çıktı:** Flaş frekansı güvenli aralıklara (2Hz) ayarlandı.

---

## 📜 Lisans

Bu proje akademik değerlendirme amacıyla geliştirilmiştir. MIT Lisansı altında yayınlanmıştır.

---

*Mobil Mühendislik Akademik Projesi için geliştirilmiştir.*
