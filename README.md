# Birikto MVP (iOS)

Birikto, kullanıcıların ev veya araba gibi hedefler için para biriktirmesini oyunlaştıran bir iOS uygulamasıdır.

## MVP kapsamı
- Hedef oluşturma (ev / araba / özel)
- Hedefe para ekleme
- Milestone tabanlı ilerleme
- Streak, XP ve rozet gibi temel oyunlaştırma katmanı
- Haftalık görevlerin listelenmesi

## Proje yapısı
- `BiriktoMVP/App`: Uygulama giriş ve tab yapısı
- `BiriktoMVP/Core/Theme`: Renkler ve tipografi
- `BiriktoMVP/Models`: Veri modelleri
- `BiriktoMVP/ViewModels`: Ekran durum yönetimi
- `BiriktoMVP/Views`: Bileşenler ve ekranlar
- `BiriktoMVP/Data`: Demo veriler

## Sonraki adımlar
1. Bu yapıyı bir Xcode projesine ekle.
2. `BiriktoApp.swift` dosyasını uygulama giriş noktası yap.
3. Firebase/SwiftData entegrasyonunu `ViewModels` katmanına bağla.
4. Bildirim ve challenge tamamlama akışını event tabanlı hale getir.
