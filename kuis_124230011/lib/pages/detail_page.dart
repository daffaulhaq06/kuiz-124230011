import 'package:flutter/material.dart';
import 'package:kuis_124230011/data/food.dart';
class DetailPage extends StatelessWidget {
  final FoodMenu food;

  const DetailPage({Key? key, required this.food}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(food.name),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(
              food.imageAsset,
              width: double.infinity,
              height: 200,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return const SizedBox(
                  width: double.infinity,
                  height: 200,
                  child: Icon(Icons.broken_image, size: 40),
                );
              },
            ),
            const SizedBox(height: 16),
            Text(
              food.name,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text('Kategori: ${food.category}'),
            const SizedBox(height: 8),
            Text('Harga: ${food.price}', style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            Text('Deskripsi:', style: const TextStyle(fontWeight: FontWeight.bold)),
            Text(food.description),
            const SizedBox(height: 16),
            Text('Bahan-bahan:', style: const TextStyle(fontWeight: FontWeight.bold)),
            Text(food.ingredients),
            const SizedBox(height: 16),
            Text('Waktu Memasak: ${food.cookingTime}'),
          ],
        ),
      ),
    );
  }
}

