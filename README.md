# Mini Katalog

Flutter ile geliştirilmiş basit bir ürün kataloğu. Ürünleri inceleyebilir, arama ve kategori filtresi kullanabilir, ürünleri örnek sepete ekleyebilirsiniz.

## Özellikler

- Ürünleri listeleme ve arama
- Kategoriye göre filtreleme
- Ürün detaylarını görüntüleme
- Sepete ürün ekleme ve toplam tutarı görme

Ürün bilgileri ve görseller proje içindeki dosyalardan okunur. Sepet uygulama açıkken bellekte tutulur ve kapatıldığında sıfırlanır. Ürünler ve fiyatlar örnektir.

## Gereksinimler

- Flutter 3.24.5 ve Dart 3.5.4
- Android için bir emülatör veya cihaz; iOS için macOS ve Xcode

## Çalıştırma

```bash
flutter pub get
flutter run
```

Testleri çalıştırmak için `flutter test`, kodu kontrol etmek için `flutter analyze` komutunu kullanabilirsiniz.

Windows'ta Android derlemesi klasör yolundaki Türkçe karakterler nedeniyle hata verirse projeyi `C:\projeler\mini_katalog` gibi bir klasöre taşıyıp tekrar deneyin.
