import 'package:flutter/material.dart';
import '../models/product.dart';
class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key, required this.product, required this.onAdd});
  final Product product;
  final ValueChanged<Product> onAdd;
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Ürün detayı')), body: SafeArea(child: ListView(padding: const EdgeInsets.all(20), children: [
    ClipRRect(borderRadius: BorderRadius.circular(20), child: AspectRatio(aspectRatio: 1.15, child: Image.asset(product.image, fit: BoxFit.cover))),
    const SizedBox(height: 24), Text(product.category.toUpperCase(), style: const TextStyle(color: Color(0xff668576), fontWeight: FontWeight.bold, letterSpacing: 1)),
    const SizedBox(height: 8), Text(product.name, style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800)),
    const SizedBox(height: 8), Text(priceText(product.price), style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
    const SizedBox(height: 24), const Text('Ürün hakkında', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
    const SizedBox(height: 8), Text(product.description, style: const TextStyle(fontSize: 16, height: 1.5, color: Colors.black54)),
    const SizedBox(height: 30), FilledButton.icon(onPressed: () { onAdd(product); ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('${product.name} sepete eklendi.'))); }, icon: const Icon(Icons.add_shopping_cart), label: const Padding(padding: EdgeInsets.all(14), child: Text('Sepete ekle')))
  ])));
}
