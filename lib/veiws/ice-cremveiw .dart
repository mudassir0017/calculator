import 'package:calculator/icecream/icecream.dart';
import 'package:calculator/veiws/icecreamdetail.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:convert';

class IceCreamView extends StatelessWidget {
  const IceCreamView({super.key});

  // 🔹 Load ice cream data from JSON
  Future<List<IceCream>> loadIceCreams() async {
    final rawData = await rootBundle.loadString('assets/icecream.json');
    final dynamic decoded = jsonDecode(rawData);

    List<dynamic> list;
    if (decoded is Map<String, dynamic> && decoded.containsKey('icecreams')) {
      list = decoded['icecreams'];
    } else if (decoded is List) {
      list = decoded;
    } else {
      throw Exception("Unexpected JSON format");
    }

    await Future.delayed(const Duration(seconds: 1));
    return list.map((e) => IceCream.fromJson(e)).toList();
  }

  // 🔹 Function that builds each ice cream card
  Widget buildIceCreamCard(BuildContext context, IceCream icecream) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => IceCreamDetailPage(icecream: icecream),
          ),
        );
      },
      child: Container(
        width: 220,
        margin: const EdgeInsets.only(right: 16),
        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 4,
          clipBehavior: Clip.antiAlias,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Image.network(
                  icecream.image,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      const Icon(Icons.broken_image, size: 60),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      icecream.flavor,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      icecream.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 13),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      "\$${icecream.price.toStringAsFixed(2)}",
                      style: const TextStyle(
                        color: Colors.green,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // 🔹 Main build method
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink[50],
      appBar: AppBar(
        elevation: 6,
        toolbarHeight: 80,
        backgroundColor: Colors.pinkAccent,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.pinkAccent, Colors.orangeAccent],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        title: Row(
          children: const [
            Icon(Icons.icecream, color: Colors.white, size: 32),
            SizedBox(width: 10),
            Text(
              "Ice Cream World 🍨",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 22,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),

      // 🔹 Body
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Popular Ice Creams",
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              "Tap an ice cream to see details!",
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 16),

            // 🔹 FutureBuilder to load JSON
            Expanded(
              child: FutureBuilder<List<IceCream>>(
                future: loadIceCreams(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (snapshot.hasError) {
                    return Center(
                      child: Text(
                        "Error: ${snapshot.error}",
                        style: const TextStyle(color: Colors.red),
                      ),
                    );
                  } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                    return const Center(child: Text("No ice creams found."));
                  }

                  final icecreams = snapshot.data!;

                  // ✅ Use the reusable function here
                  return ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: icecreams.length,
                    itemBuilder: (context, index) {
                      return buildIceCreamCard(context, icecreams[index]);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
