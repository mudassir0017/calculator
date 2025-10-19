// icecream.dart

class Ingredient {
  final String name;
  final String? quantity; // optional field

  Ingredient({required this.name, this.quantity});

  factory Ingredient.fromJson(Map<String, dynamic> json) {
    return Ingredient(name: json['name'], quantity: json['quantity']);
  }
}

class IceCream {
  final String flavor;
  final String description;
  final List<String> toppings;
  final double price;
  final String image;
  final List<Ingredient> ingredients;

  IceCream({
    required this.flavor,
    required this.description,
    required this.toppings,
    required this.price,
    required this.image,
    required this.ingredients,
  });

  factory IceCream.fromJson(Map<String, dynamic> json) {
    var toppingsList = List<String>.from(json['toppings']);
    var ingredientsList = (json['ingredients'] as List)
        .map((i) => Ingredient.fromJson(i))
        .toList();

    return IceCream(
      flavor: json['flavor'],
      description: json['description'],
      toppings: toppingsList,
      price: (json['price'] as num).toDouble(),
      image: json['image'],
      ingredients: ingredientsList,
    );
  }
}
