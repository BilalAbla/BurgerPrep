
import 'package:flutter/material.dart';
import 'burger.dart';

class Preparation extends StatefulWidget {
  const Preparation({super.key});

  @override
  State<Preparation> createState() => _PreparationState();
}

class _PreparationState extends State<Preparation> {
  void removeBatch(int index) {
    setState(() {
      batches.removeAt(index);
    });
  }

  void clearBatches() {
    setState(() {
      batches.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Preparation List'),
        actions: [
          IconButton(
            tooltip: 'Clear All',
            onPressed: batches.isEmpty ? null : clearBatches,
            icon: const Icon(Icons.delete_sweep),
          ),
        ],
      ),
      body: Column(
        children: [
          const SizedBox(height: 15),

          Text(
            'Saved Batches: ${batches.length}',
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          Expanded(
            child: batches.isEmpty
                ? const Center(
              child: Text('No batches added yet'),
            )
                : ListView.builder(
              padding: const EdgeInsets.all(10),
              itemCount: batches.length,
              itemBuilder: (context, index) {
                BurgerBatch batch = batches[index];

                List<String> sauces = [];

                if (batch.ketchup) {
                  sauces.add('Ketchup');
                }

                if (batch.mayonnaise) {
                  sauces.add('Mayo');
                }

                if (batch.bbq) {
                  sauces.add('BBQ');
                }

                return Card(
                  child: ListTile(
                    isThreeLine: true,
                    title: Text(
                      '${batch.quantity} x ${batch.burger.name}',
                    ),
                    subtitle: Text(
                      'Cheese: ${batch.cheese} slices per burger\n'
                          'Sauces: ${sauces.isEmpty ? "None" : sauces.join(", ")}\n'
                          'Selling: \$${batch.getSellingPrice().toStringAsFixed(2)}\n'
                          'Cost: \$${batch.getIngredientCost().toStringAsFixed(2)}',
                    ),
                    trailing: IconButton(
                      icon: const Icon(
                        Icons.delete,
                        color: Colors.red,
                      ),
                      onPressed: () {
                        removeBatch(index);
                      },
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
