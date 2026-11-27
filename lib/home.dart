
import 'package:flutter/material.dart';
import 'burger_builder.dart';
import 'preparation_list.dart';
import 'kitchen_summary.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F4EE),
      appBar: AppBar(
        title: const Text('BurgerPrep'),
        backgroundColor: const Color(0xFF273C31),
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            tooltip: 'Preparation List',
            icon: const Icon(Icons.list_alt),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) =>
                  const PreparationList(),
                ),
              );
            },
          ),
          IconButton(
            tooltip: 'Kitchen Summary',
            icon: const Icon(Icons.calculate_outlined),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) =>
                  const KitchenSummary(),
                ),
              );
            },
          ),
        ],
      ),
      body: const BurgerBuilder(isHome: true),
    );
  }
}
