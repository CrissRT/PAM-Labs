import 'package:flutter/material.dart';
import '../models/food_model.dart';
import '../widgets/food_input.dart';
import '../widgets/food_list.dart';
import '../widgets/total_calories.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Food> _foods = [];
  int _totalCalories = 0;

  void _addFood(String name, int calories) {
    setState(() {
      _foods.add(Food(name: name, calories: calories));
      _totalCalories += calories;
    });
  }

  void _removeFood(int index) {
    setState(() {
      _totalCalories -= _foods[index].calories;
      _foods.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculator Calorii'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            FoodInput(onAddFood: _addFood),
            const SizedBox(height: 16),
            TotalCalories(total: _totalCalories),
            const SizedBox(height: 16),
            Expanded(
              child: FoodList(
                foods: _foods,
                onRemove: _removeFood,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
