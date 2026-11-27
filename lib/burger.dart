
class Burger {
  final String _name;
  final double _price;
  final String _image;
  final int _beefPatties;
  final int _chickenFillets;

  Burger(
      this._name,
      this._price,
      this._image,
      this._beefPatties,
      this._chickenFillets,
      );

  String get name => _name;
  double get price => _price;
  String get image => _image;
  int get beefPatties => _beefPatties;
  int get chickenFillets => _chickenFillets;

  @override
  String toString() {
    return '$_name - \$${_price.toStringAsFixed(2)}';
  }
}

List<Burger> burgers = [
  Burger(
    'Single Beef',
    5.00,
    'assets/images/single_beef.jpg',
    1,
    0,
  ),
  Burger(
    'Double Beef',
    7.00,
    'assets/images/double_beef.jpg',
    2,
    0,
  ),
  Burger(
    'Single Chicken',
    5.50,
    'assets/images/single_chicken.jpg',
    0,
    1,
  ),
  Burger(
    'Double Chicken',
    7.90,
    'assets/images/double_chicken.jpg',
    0,
    2,
  ),
];

class BurgerBatch {
  final int _burgerIndex;
  final int _cheeseSlices;
  final bool _ketchup;
  final bool _mayonnaise;
  final bool _bbq;
  final int _quantity;

  BurgerBatch(
      this._burgerIndex,
      this._cheeseSlices,
      this._ketchup,
      this._mayonnaise,
      this._bbq,
      this._quantity,
      );

  int get burgerIndex => _burgerIndex;
  int get cheeseSlices => _cheeseSlices;
  bool get ketchup => _ketchup;
  bool get mayonnaise => _mayonnaise;
  bool get bbq => _bbq;
  int get quantity => _quantity;

  Burger get burger => burgers[_burgerIndex];

  String get name => burger.name;
  String get image => burger.image;

  double getSellingValue() {
    double price = burger.price;

    price += _cheeseSlices * 0.50;

    return price * _quantity;
  }

  double getIngredientCost() {
    double cost = 0.50 + 0.20;

    cost += burger.beefPatties * 1.40;
    cost += burger.chickenFillets * 1.65;
    cost += _cheeseSlices * 0.30;

    if (_ketchup) {
      cost += 0.10;
    }

    if (_mayonnaise) {
      cost += 0.10;
    }

    if (_bbq) {
      cost += 0.10;
    }

    return cost * _quantity;
  }

  int getBeefPatties() {
    return burger.beefPatties * _quantity;
  }

  int getChickenFillets() {
    return burger.chickenFillets * _quantity;
  }

  int getCheeseSlices() {
    return _cheeseSlices * _quantity;
  }

  int getKetchupPortions() {
    return _ketchup ? _quantity : 0;
  }

  int getMayonnaisePortions() {
    return _mayonnaise ? _quantity : 0;
  }

  int getBbqPortions() {
    return _bbq ? _quantity : 0;
  }

  String getSaucesText() {
    List<String> sauces = [];

    if (_ketchup) {
      sauces.add('Ketchup');
    }

    if (_mayonnaise) {
      sauces.add('Mayonnaise');
    }

    if (_bbq) {
      sauces.add('BBQ');
    }

    if (sauces.isEmpty) {
      return 'No sauces';
    }

    return sauces.join(', ');
  }

  @override
  String toString() {
    return '$_quantity x $name';
  }
}

List<BurgerBatch> batches = [];
