import 'package:flutter/material.dart';

class OfferItem extends StatelessWidget {
  final String title;
  final String imageUrl;
  const OfferItem({super.key, required this.title, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
      child: Row(
        children: [
          Image.network(imageUrl, width: 100, height: 80, fit: BoxFit.cover),
          const SizedBox(width: 10),
          Expanded(child: Text(title, style: const TextStyle(fontSize: 16))),
        ],
      ),
    );
  }
}
