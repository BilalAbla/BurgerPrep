
import 'package:flutter/material.dart';
import 'burger.dart';

class Summary extends StatelessWidget {
  const Summary({super.key});

  @override
  Widget build(BuildContext context) {
    int totalBurgers = 0;
    int buns = 0;
    int lettuce = 0;
    int beefPatties = 0;
    int chickenFillets = 0;
    int cheeseSlices = 0;
    int ketchup = 0;
    int mayonnaise = 0;
    int bbq = 0;

    double totalSelling = 0;
    double totalCost = 0;

    for (BurgerBatch batch in batches) {
      totalBurgers += batch.quantity;
      buns += batch.quantity;
      lettuce += batch.quantity;

      beefPatties +=
          batch.burger.beefPatties * batch.quantity;

      chickenFillets +=
          batch.burger.chickenFillets * batch.quantity;

      cheeseSlices += batch.cheese * batch.quantity;

      if (batch.ketchup) {
        ketchup += batch.quantity;
      }

      if (batch.mayonnaise) {
        mayonnaise += batch.quantity;
      }

      if (batch.bbq) {
        bbq += batch.quantity;
      }

      totalSelling += batch.getSellingPrice();
      totalCost += batch.getIngredientCost();
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Kitchen Summary'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Preparation Summary',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            Text('Total Batches: ${batches.length}',
                style: const TextStyle(fontSize: 18)),

            Text('Total Burgers: $totalBurgers',
                style: const TextStyle(fontSize: 18)),

            const Divider(),

            const Text(
              'Required Ingredients',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text('Burger Buns: $buns',
                style: const TextStyle(fontSize: 18)),

            Text('Lettuce Portions: $lettuce',
                style: const TextStyle(fontSize: 18)),

            Text('Beef Patties: $beefPatties',
                style: const TextStyle(fontSize: 18)),

            Text('Chicken Fillets: $chickenFillets',
                style: const TextStyle(fontSize: 18)),

            Text('Cheese Slices: $cheeseSlices',
                style: const TextStyle(fontSize: 18)),

            Text('Ketchup Portions: $ketchup',
                style: const TextStyle(fontSize: 18)),

            Text('Mayonnaise Portions: $mayonnaise',
                style: const TextStyle(fontSize: 18)),

            Text('BBQ Portions: $bbq',
                style: const TextStyle(fontSize: 18)),

            const Divider(),

            const Text(
              'Financial Summary',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              'Total Selling: \$${totalSelling.toStringAsFixed(2)}',
              style: const TextStyle(
                fontSize: 20,
                color: Colors.green,
                fontWeight: FontWeight.bold,
              ),
            ),

            Text(
              'Total Cost: \$${totalCost.toStringAsFixed(2)}',
              style: const TextStyle(fontSize: 20),
            ),

            const SizedBox(height: 20),

            Center(
              child: ElevatedButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('Back to Home'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
