# Mini Katalog

Flutter temel eğitimi için hazırlanmış, çevrimdışı çalışan örnek ürün kataloğu. Ürün listesi, kategori filtresi, arama, detay sayfası ve bellek içi sepet simülasyonu içerir. Ödeme veya gerçek sipariş işlemi yoktur.

## Kullanılan araçlar

- Flutter 3.24.5 ve Dart 3.5.4
- Flutter SDK ve Material bileşenleri; uygulamada üçüncü taraf paket yoktur.
- Ürün verileri ve görseller `assets/` altındadır. Ağ bağlantısı veya API gerekmez.

## Çalıştırma

1. Flutter SDK'yı kurun ve `flutter doctor` ile ortamı kontrol edin. Android için SDK ve cihaz veya emülatör gerekir. iOS için macOS ve Xcode gerekir.
2. Proje klasöründe `flutter pub get` çalıştırın.
3. Cihazı veya emülatörü başlatıp `flutter run` komutunu çalıştırın.
4. Kontroller için `flutter analyze` ve `flutter test` kullanın.

## Yapı

- `lib/main.dart`: tema, katalog, filtreleme ve sepet durumu.
- `lib/models/product.dart`: ürün modeli ve JSON dönüşümleri.
- `lib/screens/detail_screen.dart`: ürün detayı ve sepete ekleme.
- `assets/data/products.json`: örnek ürün verileri.
- `assets/images/`: yerel ürün görselleri.

Ürün detayına `Navigator.pushNamed` ile ürün nesnesi argüman olarak taşınır. Sepet yalnızca uygulama açıkken bellekte tutulur; kapatıldığında sıfırlanır. Fiyatlar ve ürünler örnektir.

Görsel kaynakları için [GORSEL_KAYNAKLARI.md](GORSEL_KAYNAKLARI.md) dosyasına bakın.


Windows üzerinde Android derlemesinde yol karakterleriyle ilgili hata alınırsa projeyi `C:\projeler\mini_katalog` gibi Türkçe karakter içermeyen bir klasöre taşıyın. Android Studio ile gelen Java 21 için projede Gradle 8.9 kullanılır.

## Yönerge kapsamı

Katalog ekranı ve `GridView.builder`, yerel JSON ve ürün modeli, görsel varlıklar, kategori ve arama filtresi, `Navigator` ile ürün detayına argüman aktarma ve bellek içi sepet simülasyonu uygulanmıştır. Ürünler ve fiyatlar örnektir. Uygulama internet veya harici API kullanmaz.
