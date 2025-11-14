import 'package:flutter/material.dart';

void main() => runApp(const ShoppingApp());

class ShoppingApp extends StatelessWidget {
  const ShoppingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text("Shopping List")),
        body: ListView(
          children: const [
            ShoppingItem(
              name: "Milk",
              detail: "Buy the 2% fat one",
              icon: Icons.local_drink,
            ),
            ShoppingItem(
              name: "Bread",
              detail: "Whole wheat bread",
              icon: Icons.bakery_dining,
            ),
            ShoppingItem(
              name: "Apples",
              detail: "2 kg of red apples",
              icon: Icons.apple,
            ),
            ShoppingItem(
              name: "Eggs",
              detail: "A dozen",
              icon: Icons.egg,
            ),
          ],
        ),
      ),
    );
  }
}

class ShoppingItem extends StatelessWidget {
  final String name;
  final String detail;
  final IconData icon;

  const ShoppingItem(
      {required this.name,
      required this.detail,
      required this.icon,
      super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(10),
      child: ListTile(
        leading: Icon(icon, size: 35),
        title: Text(name, style: const TextStyle(fontSize: 18)),
        subtitle: Text(detail),
        trailing: const Icon(Icons.arrow_forward_ios),
      ),
    );
  }
}
