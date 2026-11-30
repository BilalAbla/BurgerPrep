
import 'package:flutter/material.dart';
import 'burger.dart';
import 'preparation.dart';
import 'summary.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  String type = 'Beef';
  String size = 'Single';
  int cheese = 0;
  bool ketchup = false;
  bool mayonnaise = false;
  bool bbq = false;

  final TextEditingController controllerQuantity =
  TextEditingController(text: '1');

  void updateType(String value) {
    setState(() {
      type = value;
    });
  }

  void updateSize(String value) {
    setState(() {
      size = value;
    });
  }

  Burger getBurger() {
    if (type == 'Beef') {
      if (size == 'Single') {
        return burgers[0];
      } else {
        return burgers[1];
      }
    } else {
      if (size == 'Single') {
        return burgers[2];
      } else {
        return burgers[3];
      }
    }
  }

  BurgerBatch createBatch() {
    return BurgerBatch(
      getBurger(),
      cheese,
      ketchup,
      mayonnaise,
      bbq,
      int.parse(controllerQuantity.text, radix: 10),
    );
  }

  void addBatch() {
    try {
      BurgerBatch batch = createBatch();

      batches.add(batch);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Batch added successfully'),
        ),
      );
    } catch (ex) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(ex.toString())),
      );
    }
  }

  void openPreparation() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const Preparation(),
      ),
    );
  }

  void openSummary() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const Summary(),
      ),
    );
  }

  @override
  void dispose() {
    controllerQuantity.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    int? quantity = int.tryParse(
      controllerQuantity.text,
      radix: 10,
    );

    BurgerBatch? preview;

    if (quantity != null &&
        quantity >= 1 &&
        quantity <= 20) {
      preview = createBatch();
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('BurgerPrep'),
        actions: [
          IconButton(
            tooltip: 'Preparation List',
            icon: const Icon(Icons.list),
            onPressed: openPreparation,
          ),
          IconButton(
            tooltip: 'Kitchen Summary',
            icon: const Icon(Icons.calculate),
            onPressed: openSummary,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            const SizedBox(height: 10),
            const Text(
              'Build Your Burger',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 15),
            Image.asset(
              getBurger().image,
              width: 200,
              height: 150,
              fit: BoxFit.cover,
            ),
            const SizedBox(height: 15),
            const Text('Burger Type',
                style: TextStyle(fontSize: 18)),

            RadioGroup<String>(
              groupValue: type,
              onChanged: (value) {
                if (value != null) {
                  updateType(value);
                }
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Radio(value: 'Beef'),
                  const Text('Beef'),
                  Radio(value: 'Chicken'),
                  const Text('Chicken'),
                ],
              ),
            ),

            const SizedBox(height: 15),
            const Text('Burger Size',
                style: TextStyle(fontSize: 18)),

            RadioGroup<String>(
              groupValue: size,
              onChanged: (value) {
                if (value != null) {
                  updateSize(value);
                }
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Radio(value: 'Single'),
                  const Text('Single'),
                  Radio(value: 'Double'),
                  const Text('Double'),
                ],
              ),
            ),

            Text(
              getBurger().name,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),
            DropdownMenu<int>(
              width: 200,
              initialSelection: cheese,
              label: const Text('Cheese Slices'),
              dropdownMenuEntries: const [
                DropdownMenuEntry(value: 0, label: 'No cheese'),
                DropdownMenuEntry(value: 1, label: '1 slice'),
                DropdownMenuEntry(value: 2, label: '2 slices'),
              ],
              onSelected: (value) {
                if (value != null) {
                  setState(() {
                    cheese = value;
                  });
                }
              },
            ),

            const SizedBox(height: 15),
            const Text('Sauces (Free)',
                style: TextStyle(fontSize: 18)),

            Wrap(
              alignment: WrapAlignment.center,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Checkbox(
                  value: ketchup,
                  onChanged: (value) {
                    setState(() {
                      ketchup = value ?? false;
                    });
                  },
                ),
                const Text('Ketchup'),
                Checkbox(
                  value: mayonnaise,
                  onChanged: (value) {
                    setState(() {
                      mayonnaise = value ?? false;
                    });
                  },
                ),
                const Text('Mayo'),
                Checkbox(
                  value: bbq,
                  onChanged: (value) {
                    setState(() {
                      bbq = value ?? false;
                    });
                  },
                ),
                const Text('BBQ'),
              ],
            ),

            const SizedBox(height: 15),
            SizedBox(
              width: 200,
              child: TextField(
                controller: controllerQuantity,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Quantity',
                ),
                onChanged: (value) {
                  setState(() {});
                },
              ),
            ),

            const Divider(),

            if (preview != null) ...[
              Text(
                'Selling Value: \$${preview.getSellingPrice().toStringAsFixed(2)}',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),
              Text(
                'Ingredient Cost: \$${preview.getIngredientCost().toStringAsFixed(2)}',
                style: const TextStyle(fontSize: 20),
              ),
            ] else
              const Text(
                'Enter a valid quantity',
                style: TextStyle(color: Colors.red),
              ),

            const SizedBox(height: 15),
            ElevatedButton(
              onPressed: addBatch,
              child: const Text('Add Batch'),
            ),
          ],
        ),
      ),
    );
  }
}
