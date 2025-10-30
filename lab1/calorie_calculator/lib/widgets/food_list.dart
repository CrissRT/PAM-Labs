import 'package:flutter/material.dart';
import '../models/food_model.dart';

class FoodList extends StatelessWidget {
  final List<Food> foods;
  final Function(int) onRemove;

  const FoodList({super.key, required this.foods, required this.onRemove});

  @override
  Widget build(BuildContext context) {
    if (foods.isEmpty) {
      return const Center(
        child: Text(
          "Nu ați adăugat niciun aliment.",
          style: TextStyle(fontSize: 16, color: Colors.grey),
        ),
      );
    }

    return ListView.builder(
      itemCount: foods.length,
      itemBuilder: (context, index) {
        final item = foods[index];
        return Card(
          child: ListTile(
            title: Text(item.name),
            subtitle: Text("${item.calories} calorii"),
            trailing: IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: () => onRemove(index),
            ),
          ),
        );
      },
    );
  }
}
