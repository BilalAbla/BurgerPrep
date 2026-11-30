
class Burger {
  final String name;
  final double price;
  final String image;
  final int beefPatties;
  final int chickenFillets;

  Burger(this.name, this.price, this.image,
      this.beefPatties, this.chickenFillets);

  @override
  String toString() {
    return name;
  }
}

List<Burger> burgers = [
  Burger('Single Beef', 5,
      'assets/images/single_beef.jpg', 1, 0),

  Burger('Double Beef', 7,
      'assets/images/double_beef.jpg', 2, 0),

  Burger('Single Chicken', 5.5,
      'assets/images/single_chicken.jpg', 0, 1),

  Burger('Double Chicken', 7.9,
      'assets/images/double_chicken.jpg', 0, 2),
];

class BurgerBatch {
  final Burger burger;
  final int cheese;
  final bool ketchup;
  final bool mayonnaise;
  final bool bbq;

  int _quantity = 1;

  BurgerBatch(this.burger, this.cheese,
      this.ketchup, this.mayonnaise,
      this.bbq, int quantity) {
    this.quantity = quantity;
  }

  int get quantity => _quantity;

  set quantity(int value) {
    if (value < 1 || value > 20) {
      throw Exception('Quantity must be between 1 and 20');
    }

    _quantity = value;
  }

  double getSellingPrice() {
    return (burger.price + cheese * 0.5) * quantity;
  }

  double getIngredientCost() {
    double cost = 0.5 + 0.2;

    cost += burger.beefPatties * 1.4;
    cost += burger.chickenFillets * 1.65;
    cost += cheese * 0.3;

    if (ketchup) {
      cost += 0.1;
    }

    if (mayonnaise) {
      cost += 0.1;
    }

    if (bbq) {
      cost += 0.1;
    }

    return cost * quantity;
  }
}

List<BurgerBatch> batches = [];
