import 'package:flutter/material.dart';
import '../models/food_model.dart';
import '../widgets/food_card.dart';

class FoodListScreen extends StatelessWidget {
  const FoodListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Popular Foods",
          style: TextStyle(color: Colors.black),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const BackButton(color: Colors.black),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(24),
        itemCount: dummyFoods.length,
        itemBuilder: (context, index) => FoodCard(food: dummyFoods[index]),
      ),
    );
  }
}
