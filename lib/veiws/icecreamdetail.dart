import 'package:calculator/icecream/icecream.dart';
import 'package:flutter/material.dart';

class IceCreamDetailPage extends StatelessWidget {
  final IceCream icecream;

  const IceCreamDetailPage({super.key, required this.icecream});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          icecream.flavor,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
        elevation: 4,
        toolbarHeight: 70,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🍦 Ice Cream Image
            Container(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: CircleAvatar(
                  radius: 100,
                  backgroundImage: NetworkImage(icecream.image),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // 🍨 Flavor Title
            Text(
              icecream.flavor,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 8),

            // 📝 Description
            Text(
              icecream.description,
              style: Theme.of(
                context,
              ).textTheme.bodyLarge?.copyWith(color: Colors.black, height: 1.4),
            ),
            const SizedBox(height: 16),
            

            // 💵 Price
            Text(
              "Price: \$${icecream.price.toStringAsFixed(2)}",
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: Colors.green,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 24),

            // 🛒 Add to Cart Button
            Center(
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.shopping_cart),
                label: const Text("Add to Cart"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.yellow,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 14,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  textStyle: const TextStyle(fontSize: 18),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
