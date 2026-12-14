import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'models/product.dart';
import 'screens/detail_screen.dart';

String normalizeSearch(String text) => text.replaceAll('\u0130', 'i').replaceAll('I', '\u0131').toLowerCase().trim();

void main() => runApp(const CatalogApp());

class CatalogApp extends StatefulWidget {
  const CatalogApp({super.key});
  @override
  State<CatalogApp> createState() => _CatalogAppState();
}
class _CatalogAppState extends State<CatalogApp> {
  final Map<int, int> cart = {};
  void add(Product product) => setState(() => cart.update(product.id, (value) => value + 1, ifAbsent: () => 1));
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false, title: 'Mini Katalog',
    theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xff426b5b)), scaffoldBackgroundColor: const Color(0xfff7f7f2)),
    onGenerateRoute: (settings) {
      if (settings.name == '/detail' && settings.arguments is Product) {
        return MaterialPageRoute<void>(builder: (_) => DetailScreen(product: settings.arguments as Product, onAdd: add));
      }
      return null;
    },
    home: CatalogScreen(cart: cart, onAdd: add),
  );
}
class CatalogScreen extends StatefulWidget {
  const CatalogScreen({super.key, required this.cart, required this.onAdd});
  final Map<int, int> cart;
  final ValueChanged<Product> onAdd;
  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}
class _CatalogScreenState extends State<CatalogScreen> {
  late final Future<List<Product>> products = loadProducts();
  String query = '', category = 'Tümü';
  Future<List<Product>> loadProducts() async {
    final data = await rootBundle.loadString('assets/data/products.json');
    return (jsonDecode(data) as List).map((e) => Product.fromJson(e as Map<String, dynamic>)).toList();
  }
  void showCart(List<Product> items) {
    final selected = items.where((p) => widget.cart.containsKey(p.id)).toList();
    showModalBottomSheet<void>(context: context, showDragHandle: true, builder: (context) => SafeArea(child: SingleChildScrollView(child: Padding(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 24), child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('Sepetim', style: Theme.of(context).textTheme.headlineSmall), const SizedBox(height: 12),
        if (selected.isEmpty) const Padding(padding: EdgeInsets.symmetric(vertical: 24), child: Text('Sepetiniz henüz boş.'))
        else ...[...selected.map((p) => ListTile(contentPadding: EdgeInsets.zero, title: Text(p.name), subtitle: Text('${widget.cart[p.id]} adet'), trailing: Text(priceText(p.price * widget.cart[p.id]!)))),
          const Divider(), Text('Toplam: ${priceText(selected.fold<double>(0, (sum, p) => sum + p.price * widget.cart[p.id]!))}', style: const TextStyle(fontWeight: FontWeight.bold))],
        const SizedBox(height: 12), const Text('Bu sepet eğitim amaçlı bir simülasyondur.', style: TextStyle(color: Colors.black54))
      ])))));
  }
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('mini katalog', style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: -0.8)), backgroundColor: const Color(0xfff7f7f2), actions: [
      FutureBuilder<List<Product>>(future: products, builder: (context, snapshot) => IconButton(tooltip: 'Sepetim', onPressed: snapshot.hasData ? () => showCart(snapshot.data!) : null,
        icon: Badge(isLabelVisible: widget.cart.isNotEmpty, label: Text('${widget.cart.values.fold<int>(0, (a, b) => a + b)}'), child: const Icon(Icons.shopping_bag_outlined))))]),
    body: FutureBuilder<List<Product>>(future: products, builder: (context, snapshot) {
      if (snapshot.hasError) return const Center(child: Text('Ürünler yüklenemedi.'));
      if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
      final filtered = snapshot.data!.where((p) => (category == 'Tümü' || p.category == category) && normalizeSearch(p.name).contains(normalizeSearch(query))).toList();
      return CustomScrollView(slivers: [SliverToBoxAdapter(child: Padding(padding: const EdgeInsets.fromLTRB(20, 12, 20, 16), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(width: double.infinity, padding: const EdgeInsets.all(22), decoration: BoxDecoration(color: const Color(0xffdce9df), borderRadius: BorderRadius.circular(20)), child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('GÜNLÜK YAŞAM İÇİN', style: TextStyle(fontSize: 11, letterSpacing: 1.4, fontWeight: FontWeight.bold, color: Color(0xff426b5b))), SizedBox(height: 8),
          Text('Küçük şeyler,\ngüzel anlar.', style: TextStyle(fontSize: 27, height: 1.1, fontWeight: FontWeight.w800)), SizedBox(height: 8), Text('Sizin için seçtiğimiz ürünleri keşfedin.') ])),
        const SizedBox(height: 20), TextField(onChanged: (value) => setState(() => query = value), decoration: InputDecoration(hintText: 'Ürün ara', prefixIcon: const Icon(Icons.search), filled: true, fillColor: Colors.white, border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none))),
        const SizedBox(height: 18), SizedBox(height: 42, child: ListView.separated(scrollDirection: Axis.horizontal, itemCount: 4, separatorBuilder: (_, __) => const SizedBox(width: 8), itemBuilder: (context, index) { final item = ['Tümü', 'Yaşam', 'Ev', 'Kırtasiye'][index]; return ChoiceChip(label: Text(item), selected: category == item, onSelected: (_) => setState(() => category = item)); })),
        const SizedBox(height: 20), Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [const Text('Ürünler', style: TextStyle(fontSize: 21, fontWeight: FontWeight.w800)), Text('${filtered.length} ürün', style: const TextStyle(color: Colors.black54))])]))),
        if (filtered.isEmpty) const SliverFillRemaining(hasScrollBody: false, child: Center(child: Text('Aradığınız ürün bulunamadı.')))
        else SliverToBoxAdapter(child: Padding(padding: const EdgeInsets.fromLTRB(20, 0, 20, 24), child: GridView.builder(shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), itemCount: filtered.length, itemBuilder: (context, index) => ProductCard(product: filtered[index]), gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(maxCrossAxisExtent: 250, mainAxisExtent: 250, crossAxisSpacing: 12, mainAxisSpacing: 12)))) ]);
    }));
}
class ProductCard extends StatelessWidget {
  const ProductCard({super.key, required this.product});
  final Product product;
  @override
  Widget build(BuildContext context) => Card(margin: EdgeInsets.zero, clipBehavior: Clip.antiAlias, color: Colors.white, elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)), child: InkWell(onTap: () => Navigator.pushNamed(context, '/detail', arguments: product), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Expanded(child: SizedBox(width: double.infinity, child: Image.asset(product.image, fit: BoxFit.cover))),
    Padding(padding: const EdgeInsets.all(12), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(product.category.toUpperCase(), style: const TextStyle(color: Color(0xff668576), fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 0.7)), const SizedBox(height: 4), Text(product.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.bold)), const SizedBox(height: 4), Text(priceText(product.price), style: const TextStyle(fontWeight: FontWeight.w700))]))])));
}


