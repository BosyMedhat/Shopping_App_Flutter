import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';
import '../widgets/offer_item.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final List<Product> products = [
    Product(
        id: 'p1',
        title: 'Product 1',
        imageUrl: 'https://picsum.photos/200/200?1'),
    Product(
        id: 'p2',
        title: 'Product 2',
        imageUrl: 'https://picsum.photos/200/200?2'),
    Product(
        id: 'p3',
        title: 'Product 3',
        imageUrl: 'https://picsum.photos/200/200?3'),
    Product(
        id: 'p4',
        title: 'Product 4',
        imageUrl: 'https://picsum.photos/200/200?4'),
  ];

  final List<Map<String, String>> offers = [
    {'title': 'Offer 1', 'image': 'https://picsum.photos/200/150?10'},
    {'title': 'Offer 2', 'image': 'https://picsum.photos/200/150?11'},
    {'title': 'Offer 3', 'image': 'https://picsum.photos/200/150?12'},
    {'title': 'Offer 4', 'image': 'https://picsum.photos/200/150?13'},
    {'title': 'Offer 5', 'image': 'https://picsum.photos/200/150?14'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Our Products').tr(),
        actions: [
          IconButton(
            icon: Icon(Icons.language),
            onPressed: () {
              if (context.locale == Locale('en', 'US')) {
                context.setLocale(Locale('ar', 'EG'));
              } else {
                context.setLocale(Locale('en', 'US'));
              }
            },
          ),
        ],
      ),
      body: ListView(
        children: [
          SizedBox(
            height: 200,
            child: PageView.builder(
              itemCount: products.length,
              itemBuilder: (ctx, index) {
                return Image.network(products[index].imageUrl,
                    fit: BoxFit.cover);
              },
            ),
          ),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: GridView.builder(
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: products.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 3 / 4,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10),
              itemBuilder: (ctx, index) {
                return ProductCard(product: products[index]);
              },
            ),
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text('Hot Offers'.tr(),
                style:
                    const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          ),
          ListView.builder(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: offers.length,
            itemBuilder: (ctx, index) {
              return OfferItem(
                title: offers[index]['title']!,
                imageUrl: offers[index]['image']!,
              );
            },
          )
        ],
      ),
    );
  }
}
