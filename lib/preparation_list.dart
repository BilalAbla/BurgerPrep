
import 'package:flutter/material.dart';
import 'burger.dart';
import 'burger_builder.dart';
import 'kitchen_summary.dart';

class PreparationList extends StatefulWidget {
  const PreparationList({super.key});

  @override
  State<PreparationList> createState() =>
      _PreparationListState();
}

class _PreparationListState extends State<PreparationList> {
  void openBuilder(int? index) {
    Navigator.of(context)
        .push(
      MaterialPageRoute(
        builder: (context) =>
            BurgerBuilder(editIndex: index),
      ),
    )
        .then((value) {
      if (mounted) {
        setState(() {});
      }
    });
  }

  void removeBatch(int index) {
    setState(() {
      batches.removeAt(index);
    });
  }

  void clearAll() {
    showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Clear Preparation List?'),
          content: const Text(
            'All saved burger batches will be removed.',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(false);
              },
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(true);
              },
              child: const Text('Clear All'),
            ),
          ],
        );
      },
    ).then((confirmed) {
      if (confirmed == true && mounted) {
        setState(() {
          batches.clear();
        });
      }
    });
  }

  Widget totalRow(String title, double value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title),
          Text(
            '\$${value.toStringAsFixed(2)}',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 17,
              color: Color(0xFF273C31),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    int totalBurgers = 0;
    double totalSelling = 0;
    double totalCost = 0;

    for (var batch in batches) {
      totalBurgers += batch.quantity;
      totalSelling += batch.getSellingValue();
      totalCost += batch.getIngredientCost();
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF7F4EE),
      appBar: AppBar(
        title: const Text('Preparation List'),
        backgroundColor: const Color(0xFF273C31),
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            tooltip: 'Add Batch',
            icon: const Icon(Icons.add),
            onPressed: () {
              openBuilder(null);
            },
          ),
          IconButton(
            tooltip: 'Clear All',
            icon: const Icon(Icons.delete_sweep_outlined),
            onPressed: batches.isEmpty ? null : clearAll,
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                const Icon(
                  Icons.list_alt,
                  color: Color(0xFF273C31),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    '${batches.length} batches • $totalBurgers burgers',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF273C31),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: batches.isEmpty
                ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.list_alt,
                    size: 65,
                    color: Colors.grey,
                  ),
                  const SizedBox(height: 15),
                  const Text(
                    'No preparation batches yet',
                    style: TextStyle(fontSize: 17),
                  ),
                  const SizedBox(height: 10),
                  TextButton.icon(
                    onPressed: () {
                      openBuilder(null);
                    },
                    icon: const Icon(Icons.add),
                    label: const Text('Add your first batch'),
                  ),
                ],
              ),
            )
                : ListView.builder(
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
              ),
              itemCount: batches.length,
              itemBuilder: (context, index) {
                BurgerBatch batch = batches[index];

                return Card(
                  color: Colors.white,
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment:
                          CrossAxisAlignment.start,
                          children: [
                            ClipRRect(
                              borderRadius:
                              BorderRadius.circular(12),
                              child: Image.asset(
                                batch.image,
                                width: 90,
                                height: 90,
                                fit: BoxFit.cover,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment:
                                CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '${batch.quantity} × ${batch.name}',
                                    style: const TextStyle(
                                      fontSize: 17,
                                      fontWeight:
                                      FontWeight.bold,
                                      color: Color(0xFF273C31),
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    'Cheese: ${batch.cheeseSlices} per burger',
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    batch.getSaucesText(),
                                    style: const TextStyle(
                                      color: Colors.black54,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const Divider(height: 25),
                        totalRow(
                          'Selling Value',
                          batch.getSellingValue(),
                        ),
                        totalRow(
                          'Ingredient Cost',
                          batch.getIngredientCost(),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          mainAxisAlignment:
                          MainAxisAlignment.end,
                          children: [
                            TextButton.icon(
                              onPressed: () {
                                openBuilder(index);
                              },
                              icon: const Icon(
                                Icons.edit_outlined,
                                color: Color(0xFF273C31),
                              ),
                              label: const Text(
                                'Edit',
                                style: TextStyle(
                                  color: Color(0xFF273C31),
                                ),
                              ),
                            ),
                            TextButton.icon(
                              onPressed: () {
                                removeBatch(index);
                              },
                              icon: const Icon(
                                Icons.delete_outline,
                                color: Colors.redAccent,
                              ),
                              label: const Text(
                                'Remove',
                                style: TextStyle(
                                  color: Colors.redAccent,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          SafeArea(
            top: false,
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                color: Color(0xFFE7EFE6),
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(20),
                ),
              ),
              child: Column(
                children: [
                  totalRow(
                    'Total Selling Value',
                    totalSelling,
                  ),
                  totalRow(
                    'Total Ingredient Cost',
                    totalCost,
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) =>
                            const KitchenSummary(),
                          ),
                        );
                      },
                      icon: const Icon(Icons.calculate_outlined),
                      label: const Text('View Kitchen Summary'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF273C31),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.all(16),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
