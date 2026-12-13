# Mini Katalog Uygulaması

## Kısa Açıklama

**Mini Katalog Uygulaması**, Flutter eğitimi kapsamında yalnızca varsayılan `material.dart` paketi kullanılarak geliştirilmiş temel seviye, temiz mimarili bir mobil ürün katalog uygulamasıdır. Uygulama içerisinde JSON simülasyonundan model sınıfı (`fromJson` / `toJson`) ile veri okuma, `GridView` tabanlı ürün kartları, anlık ürün arama/filtreleme, `Named Routes` ve `Route Arguments` ile ürün detay sayfasına veri taşıma ve basit sepet `State` yönetimi yer almaktadır.

---

## Kullanılan Flutter ve Dart Sürümü

- **Flutter Sürümü:** Flutter 3.24.x (Channel Stable)
- **Dart Sürümü:** Dart 3.5.x (`>=3.2.0 <4.0.0`)
- **Kullanılan Paketler:** Yalnızca `flutter/material.dart` ve `dart:convert` (ekstra harici paket kullanılmamıştır).

---

## Proje Klasör Yapısı

```text
mini_katalog/
├── assets/
│   ├── data/
│   │   └── products.json              # Ürün veri kaynağı (JSON simülasyonu)
│   └── images/                        # Banner ve ürün görselleri
├── lib/
│   ├── models/
│   │   └── product.dart               # Product veri modeli (fromJson / toJson)
│   ├── screens/
│   │   ├── home_screen.dart           # Ana sayfa, arama ve GridView ürün listesi
│   │   ├── product_detail_screen.dart # Route Arguments ile ürün detay ekranı
│   │   └── cart_screen.dart           # Sepet ekranı ve state güncelleme simülasyonu
│   ├── widgets/
│   │   └── product_card.dart          # GridView ürün kartı widget'ı
│   └── main.dart                      # Uygulama giriş noktası ve Named Routes tanımları
├── screenshots/                       # Uygulama ekran görüntüleri
├── pubspec.yaml
└── README.md
```

---

## Çalıştırma Adımları

1. **Projeyi klonlayın ve klasöre girin:**
   ```bash
   git clone https://github.com/yamurb/flutter-mini-katalog.git
   cd flutter-mini-katalog
   ```

2. **Flutter bağımlılıklarını yükleyin:**
   ```bash
   flutter pub get
   ```
   *(Eğer platform klasörlerini sıfırdan oluşturmak isterseniz `flutter create .` komutunu çalıştırabilirsiniz.)*

3. **Açık bir Android Emulator, iOS Simulator veya fiziksel cihaz üzerinde çalıştırın:**
   ```bash
   flutter run
   ```

---

## Uygulama Ekran Görüntüleri

| Ana Sayfa & Ürün Listesi | Ürün Detayı Ekranı | Sepet Ekranı |
| :---: | :---: | :---: |
| ![Ana Sayfa](./screenshots/01-ana-sayfa-urun-listesi.png) | ![Ürün Detayı](./screenshots/02-urun-detayi.png) | ![Sepet](./screenshots/03-sepet-ekrani.png) |
