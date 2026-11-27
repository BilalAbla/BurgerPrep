
import 'package:flutter/material.dart';
import 'burger.dart';

class BurgerBuilder extends StatefulWidget {
  final int? editIndex;
  final bool isHome;

  const BurgerBuilder({
    super.key,
    this.editIndex,
    this.isHome = false,
  });

  @override
  State<BurgerBuilder> createState() => _BurgerBuilderState();
}

class _BurgerBuilderState extends State<BurgerBuilder> {
  int selectedBurger = 0;
  int cheeseSlices = 0;
  bool ketchup = false;
  bool mayonnaise = false;
  bool bbq = false;
  int quantity = 1;

  @override
  void initState() {
    super.initState();

    if (widget.editIndex != null) {
      BurgerBatch batch = batches[widget.editIndex!];

      selectedBurger = batch.burgerIndex;
      cheeseSlices = batch.cheeseSlices;
      ketchup = batch.ketchup;
      mayonnaise = batch.mayonnaise;
      bbq = batch.bbq;
      quantity = batch.quantity;
    }
  }

  String get burgerType {
    return selectedBurger < 2 ? 'Beef' : 'Chicken';
  }

  String get burgerSize {
    return selectedBurger % 2 == 0 ? 'Single' : 'Double';
  }

  void selectBurger(String type, String size) {
    setState(() {
      if (type == 'Beef') {
        selectedBurger = size == 'Single' ? 0 : 1;
      } else {
        selectedBurger = size == 'Single' ? 2 : 3;
      }
    });
  }

  BurgerBatch currentBatch() {
    return BurgerBatch(
      selectedBurger,
      cheeseSlices,
      ketchup,
      mayonnaise,
      bbq,
      quantity,
    );
  }

  void resetForm() {
    setState(() {
      selectedBurger = 0;
      cheeseSlices = 0;
      ketchup = false;
      mayonnaise = false;
      bbq = false;
      quantity = 1;
    });
  }

  void saveBatch() {
    if (quantity < 1 || quantity > 20) {
      return;
    }

    if (widget.editIndex == null) {
      batches.add(currentBatch());
    } else {
      batches[widget.editIndex!] = currentBatch();
    }

    if (widget.isHome) {
      resetForm();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Batch added to preparation list'),
        ),
      );
    } else {
      Navigator.of(context).pop();
    }
  }

  Widget radioOption(
      String text,
      String selected,
      Function(String) update,
      ) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Radio<String>(
          value: text,
          groupValue: selected,
          activeColor: const Color(0xFF273C31),
          onChanged: (value) {
            if (value != null) {
              update(value);
            }
          },
        ),
        Text(text),
      ],
    );
  }

  Widget sauceOption(
      String text,
      bool selected,
      Function(bool) update,
      ) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Checkbox(
          value: selected,
          activeColor: const Color(0xFF273C31),
          onChanged: (value) {
            update(value ?? false);
          },
        ),
        Text(text),
      ],
    );
  }

  Widget priceRow(String label, double price) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(label),
        ),
        Text(
          '\$${price.toStringAsFixed(2)}',
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xFF273C31),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    BurgerBatch preview = currentBatch();

    Widget content = SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Build Your Burger',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF273C31),
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Select a burger and customize your batch.',
            style: TextStyle(color: Colors.black54),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 195,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: burgers.length,
              itemBuilder: (context, index) {
                Burger burger = burgers[index];

                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedBurger = index;
                    });
                  },
                  child: Container(
                    width: 155,
                    margin: const EdgeInsets.only(right: 10),
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: selectedBurger == index
                            ? const Color(0xFF273C31)
                            : Colors.transparent,
                        width: 2,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.asset(
                            burger.image,
                            width: double.infinity,
                            height: 115,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          burger.name,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '\$${burger.price.toStringAsFixed(2)}',
                          style: const TextStyle(
                            color: Color(0xFF273C31),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 20),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Customization',
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF273C31),
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Burger Type',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Wrap(
                  children: [
                    radioOption(
                      'Beef',
                      burgerType,
                          (value) {
                        selectBurger(value, burgerSize);
                      },
                    ),
                    radioOption(
                      'Chicken',
                      burgerType,
                          (value) {
                        selectBurger(value, burgerSize);
                      },
                    ),
                  ],
                ),
                const Text(
                  'Burger Size',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Wrap(
                  children: [
                    radioOption(
                      'Single',
                      burgerSize,
                          (value) {
                        selectBurger(burgerType, value);
                      },
                    ),
                    radioOption(
                      'Double',
                      burgerSize,
                          (value) {
                        selectBurger(burgerType, value);
                      },
                    ),
                  ],
                ),
                const Divider(),
                const SizedBox(height: 10),
                DropdownMenu<int>(
                  key: ValueKey(cheeseSlices),
                  initialSelection: cheeseSlices,
                  label: const Text('Cheese Slices'),
                  dropdownMenuEntries: const [
                    DropdownMenuEntry(
                      value: 0,
                      label: 'No cheese',
                    ),
                    DropdownMenuEntry(
                      value: 1,
                      label: '1 slice',
                    ),
                    DropdownMenuEntry(
                      value: 2,
                      label: '2 slices',
                    ),
                  ],
                  onSelected: (value) {
                    if (value != null) {
                      setState(() {
                        cheeseSlices = value;
                      });
                    }
                  },
                ),
                const SizedBox(height: 20),
                const Text(
                  'Sauces (Free)',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Wrap(
                  children: [
                    sauceOption(
                      'Ketchup',
                      ketchup,
                          (value) {
                        setState(() {
                          ketchup = value;
                        });
                      },
                    ),
                    sauceOption(
                      'Mayo',
                      mayonnaise,
                          (value) {
                        setState(() {
                          mayonnaise = value;
                        });
                      },
                    ),
                    sauceOption(
                      'BBQ',
                      bbq,
                          (value) {
                        setState(() {
                          bbq = value;
                        });
                      },
                    ),
                  ],
                ),
                const Divider(),
                Row(
                  mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Quantity',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Row(
                      children: [
                        IconButton(
                          onPressed: quantity > 1
                              ? () {
                            setState(() {
                              quantity--;
                            });
                          }
                              : null,
                          icon: const Icon(
                            Icons.remove_circle_outline,
                          ),
                        ),
                        Text(
                          '$quantity',
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        IconButton(
                          onPressed: quantity < 20
                              ? () {
                            setState(() {
                              quantity++;
                            });
                          }
                              : null,
                          icon: const Icon(
                            Icons.add_circle_outline,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFE7EFE6),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                priceRow(
                  'Selling Value',
                  preview.getSellingValue(),
                ),
                const Divider(),
                priceRow(
                  'Ingredient Cost',
                  preview.getIngredientCost(),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: saveBatch,
              icon: Icon(
                widget.editIndex == null
                    ? Icons.add
                    : Icons.save,
              ),
              label: Text(
                widget.editIndex == null
                    ? 'Add to Preparation List'
                    : 'Save Changes',
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF273C31),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.all(16),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Center(
            child: TextButton(
              onPressed: () {
                if (widget.isHome) {
                  resetForm();
                } else {
                  Navigator.of(context).pop();
                }
              },
              child: Text(
                widget.isHome ? 'Reset Form' : 'Cancel',
              ),
            ),
          ),
        ],
      ),
    );

    if (widget.isHome) {
      return content;
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF7F4EE),
      appBar: AppBar(
        title: Text(
          widget.editIndex == null
              ? 'Add Burger Batch'
              : 'Edit Burger Batch',
        ),
        backgroundColor: const Color(0xFF273C31),
        foregroundColor: Colors.white,
      ),
      body: content,
    );
  }
}
