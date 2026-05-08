# 🚗 Luxe Rental - Lüks Araç Kiralama Uygulaması

Luxe Rental, kullanıcıların lüks ve elektrikli araçları listeleyebileceği, arama yapabileceği, kategorilere göre filtreleyebileceği ve favorilerine ekleyebileceği modern bir mobil uygulamadır. 

Bu proje, bir **okul projesi** kapsamında geliştirilmiş olup, temiz kod prensipleri ve ölçeklenebilir mimari hedef alınarak inşa edilmiştir.

---

## ✨ Özellikler

- **Dinamik Listeleme:** Güncel lüks araçların (Tesla, Rolls-Royce vb.) detaylı listesi.
- **Kategori Filtreleme:** Spor, SUV, Elektrikli ve Lüks kategorilerine göre anlık filtreleme.
- **Akıllı Arama:** Araç marka ve modelleri arasında hızlı arama yapabilme.
- **Favori Sistemi:** Beğenilen araçları favorilere ekleme ve gerçek zamanlı takip etme.
- **Görsel İyileştirmeler:** Akıcı geçişler ve modern kart tasarımları.

---

## 🏗️ Mimari Yapı (Architecture)

Uygulama, sürdürülebilir, test edilebilir ve gevşek bağlı (loosely coupled) bir yapı sunan **Clean Architecture** (Temiz Mimari) prensiplerine uygun olarak katmanlandırılmıştır:

```text
lib/
│
├── core/                  # Uygulama genelinde paylaşılan tema, araçlar ve sabitler
│   └── theme/
│
└── features/              # Özellik bazlı dikey dilimleme (Vertical Slicing)
    └── car_rental/
        ├── data/          # Veri katmanı (Veri modelleri, veri kaynakları ve rep. implementasyonları)
        │   ├── datasources/
        │   ├── models/
        │   └── repositories/
        │
        ├── domain/        # İş mantığı katmanı (Entities, Use Cases ve Repositories arayüzleri)
        │   ├── entities/
        │   ├── repositories/
        │   └── usecases/
        │
        └── presentation/  # Arayüz katmanı (UI bileşenleri, sayfalar ve State yönetimi)
            ├── cubit/
            ├── pages/
            └── widgets/
