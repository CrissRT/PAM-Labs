import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class FoodInput extends StatefulWidget {
  final Function(String, int) onAddFood;

  const FoodInput({super.key, required this.onAddFood});

  @override
  State<FoodInput> createState() => _FoodInputState();
}

class _FoodInputState extends State<FoodInput> {
  final _foodController = TextEditingController();
  final _calorieController = TextEditingController();

  void _submit() {
    final food = _foodController.text.trim();
    final calories = int.tryParse(_calorieController.text) ?? 0;

    if (food.isEmpty || calories <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Introduceți un aliment și calorii valide!")),
      );
      return;
    }

    widget.onAddFood(food, calories);
    _foodController.clear();
    _calorieController.clear();
  }

  @override
  void dispose() {
    _foodController.dispose();
    _calorieController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          controller: _foodController,
          textInputAction: TextInputAction.next,
          decoration: const InputDecoration(
            labelText: "Aliment",
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _calorieController,
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          decoration: const InputDecoration(
            labelText: "Calorii per aliment",
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 12),
        ElevatedButton(
          onPressed: _submit,
          style: ElevatedButton.styleFrom(
            minimumSize: const Size(double.infinity, 50),
          ),
          child: const Text("Adaugă aliment"),
        ),
      ],
    );
  }
}
