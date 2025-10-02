import 'package:flutter/material.dart';
import 'food.dart';

class DeskripsiPage extends StatelessWidget {
  final FoodMenu foodMenuList;

  const DeskripsiPage({super.key, required this.foodMenuList});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(foodMenuList.name),
        backgroundColor: Colors.blueAccent,
      ),
      body: ListView(
        children: [
          Image.asset(foodMenuList.imageAsset, height: 200, fit: BoxFit.cover),

          const SizedBox(height: 12),

          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(foodMenuList.name,
                    style: const TextStyle(
                        fontSize: 22, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text("Tipe: ${foodMenuList.name}",
                    style: const TextStyle(fontSize: 16)),
                const SizedBox(height: 8),
                Text("Mesin: ${foodMenuList.description}",
                    style: const TextStyle(fontSize: 16)),
                const SizedBox(height: 8),
                Text("Bahan Bakar: ${foodMenuList.ingredients}",
                    style: const TextStyle(fontSize: 16)),
                const SizedBox(height: 8),
                Text("Harga: ${foodMenuList.cookingTime}",
                    style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.green)),
                const SizedBox(height: 16),
                Text(foodMenuList.price,
                    style: const TextStyle(fontSize: 16)),
              ],
            ),
          ),

          const Divider(),

          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              "Gallery",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(
            height: 150,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: foodMenuList.imageUrls.map((url) {
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Image.network(url, width: 200, fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                    return Container(
                      width: 200,
                      color: Colors.grey,
                      child: const Icon(Icons.broken_image, size: 50),
                    );
                  }),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
