
import 'package:flutter/material.dart';
import 'burger.dart';

class KitchenSummary extends StatelessWidget {
  const KitchenSummary({super.key});

  Widget statisticCard(
      String title,
      int value,
      IconData icon,
      ) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: const Color(0xFFE7EFE6),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              icon,
              color: const Color(0xFF273C31),
              size: 28,
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: const TextStyle(
                color: Color(0xFF273C31),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              '$value',
              style: const TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Color(0xFF273C31),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget ingredientRow(String name, int quantity) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              name,
              style: const TextStyle(fontSize: 16),
            ),
          ),
          Container(
            constraints: const BoxConstraints(minWidth: 40),
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 6,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFFE7EFE6),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              '$quantity',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Color(0xFF273C31),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget financialRow(String title, double value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 15,
            ),
          ),
        ),
        Text(
          '\$${value.toStringAsFixed(2)}',
          style: const TextStyle(
            color: Colors.white,
            fontSize: 21,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    int totalBurgers = 0;
    int buns = 0;
    int beefPatties = 0;
    int chickenFillets = 0;
    int lettucePortions = 0;
    int cheeseSlices = 0;
    int ketchupPortions = 0;
    int mayonnaisePortions = 0;
    int bbqPortions = 0;

    double totalSelling = 0;
    double totalCost = 0;

    for (var batch in batches) {
      totalBurgers += batch.quantity;
      buns += batch.quantity;
      lettucePortions += batch.quantity;

      beefPatties += batch.getBeefPatties();
      chickenFillets += batch.getChickenFillets();
      cheeseSlices += batch.getCheeseSlices();

      ketchupPortions += batch.getKetchupPortions();
      mayonnaisePortions += batch.getMayonnaisePortions();
      bbqPortions += batch.getBbqPortions();

      totalSelling += batch.getSellingValue();
      totalCost += batch.getIngredientCost();
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF7F4EE),
      appBar: AppBar(
        title: const Text('Kitchen Summary'),
        backgroundColor: const Color(0xFF273C31),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Preparation Overview',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF273C31),
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Everything your kitchen needs to prepare.',
              style: TextStyle(color: Colors.black54),
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                statisticCard(
                  'Total Batches',
                  batches.length,
                  Icons.list_alt,
                ),
                const SizedBox(width: 12),
                statisticCard(
                  'Total Burgers',
                  totalBurgers,
                  Icons.lunch_dining,
                ),
              ],
            ),
            const SizedBox(height: 18),
            if (batches.isEmpty)
              const Padding(
                padding: EdgeInsets.all(12),
                child: Text(
                  'Add a burger batch to start your preparation plan.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.black54),
                ),
              ),
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Ingredients to Prepare',
                    style: TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF273C31),
                    ),
                  ),
                  const Divider(height: 25),
                  ingredientRow('Burger Buns', buns),
                  ingredientRow('Beef Patties', beefPatties),
                  ingredientRow(
                    'Chicken Fillets',
                    chickenFillets,
                  ),
                  ingredientRow(
                    'Lettuce Portions',
                    lettucePortions,
                  ),
                  ingredientRow('Cheese Slices', cheeseSlices),
                  const Divider(height: 25),
                  ingredientRow(
                    'Ketchup Portions',
                    ketchupPortions,
                  ),
                  ingredientRow(
                    'Mayonnaise Portions',
                    mayonnaisePortions,
                  ),
                  ingredientRow('BBQ Portions', bbqPortions),
                ],
              ),
            ),
            const SizedBox(height: 18),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF273C31),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Financial Summary',
                    style: TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 18),
                  financialRow('Selling Value', totalSelling),
                  const Divider(
                    color: Colors.white24,
                    height: 25,
                  ),
                  financialRow('Ingredient Cost', totalCost),
                ],
              ),
            ),
            const SizedBox(height: 18),
            OutlinedButton.icon(
              onPressed: () {
                Navigator.of(context).pop();
              },
              icon: const Icon(Icons.arrow_back),
              label: const Text('Back'),
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(0xFF273C31),
                padding: const EdgeInsets.all(15),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
