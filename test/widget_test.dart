import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mini_katalog/main.dart';
import 'package:mini_katalog/models/product.dart';

void main() {
  test('Ürün JSON dönüşümü ve Türkçe arama', () {
    final json = {'id': 1, 'name': 'Kupa', 'category': 'Ev', 'price': 10.5, 'image': 'a.png', 'description': 'Açıklama'};
    expect(Product.fromJson(json).toJson(), json);
    expect(normalizeSearch('KI RTASİYE'), 'kı rtasiye');
    expect(priceText(249.9), '249,90 ₺');
  });
  testWidgets('Arama, filtre, detay ve sepet akışı', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(const CatalogApp());
    await tester.pumpAndSettle();
    expect(find.text('6 ürün'), findsOneWidget);
    await tester.tap(find.byTooltip('Sepetim'));
    await tester.pumpAndSettle();
    expect(find.text('Sepetiniz henüz boş.'), findsOneWidget);
    await tester.tapAt(const Offset(10, 100));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ev'));
    await tester.pumpAndSettle();
    expect(find.text('2 ürün'), findsOneWidget);
    expect(find.text('Masa Lambası'), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'olmayan ürün');
    await tester.pumpAndSettle();
    expect(find.text('Aradığınız ürün bulunamadı.'), findsOneWidget);
    await tester.enterText(find.byType(TextField), '');
    await tester.tap(find.text('Tümü'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'SERAMİK');
    await tester.pumpAndSettle();
    expect(find.text('1 ürün'), findsOneWidget);
    await tester.tap(find.text('Seramik Kupa'));
    await tester.pumpAndSettle();
    expect(find.text('Ürün detayı'), findsOneWidget);
    await tester.tap(find.text('Sepete ekle'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sepete ekle'));
    await tester.pumpAndSettle();
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Sepetim'));
    await tester.pumpAndSettle();
    expect(find.text('2 adet'), findsOneWidget);
    expect(find.text('Toplam: 499,80 ₺'), findsOneWidget);
  });
}



