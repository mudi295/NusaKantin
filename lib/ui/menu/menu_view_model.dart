import 'package:flutter/foundation.dart';
import '../../data/repositories/menu_repository.dart';
import '../../domain/models/menu_item.dart';

class MenuViewModel extends ChangeNotifier {
  MenuViewModel({MenuRepository repository = const MenuRepository()})
      : _menu = repository.getMenu();

  final List<MenuItem> _menu;
  final Map<String, int> _cart = {};
  String _selectedCategory = 'Semua';
  MenuItem? _selectedItem;

  List<MenuItem> get menu => List.unmodifiable(_menu);
  String get selectedCategory => _selectedCategory;
  MenuItem? get selectedItem => _selectedItem;
  Map<String, int> get cart => Map.unmodifiable(_cart);
  List<String> get categories => const ['Semua', 'Makanan', 'Snack', 'Minuman'];

  List<MenuItem> get filteredMenu => _selectedCategory == 'Semua'
      ? _menu
      : _menu.where((item) => item.kategori == _selectedCategory).toList();

  int get totalItems => _cart.values.fold(0, (sum, qty) => sum + qty);
  int get totalPrice =>
      _menu.fold(0, (sum, item) => sum + item.harga * (_cart[item.id] ?? 0));

  int quantityOf(MenuItem item) => _cart[item.id] ?? 0;

  void selectCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  void selectItem(MenuItem item) {
    _selectedItem = item;
    notifyListeners();
  }

  void add(MenuItem item) {
    _cart[item.id] = (_cart[item.id] ?? 0) + 1;
    _selectedItem = item;
    notifyListeners();
  }

  void remove(MenuItem item) {
    final quantity = _cart[item.id] ?? 0;
    if (quantity <= 1) {
      _cart.remove(item.id);
    } else {
      _cart[item.id] = quantity - 1;
    }
    notifyListeners();
  }

  void clearCart() {
    _cart.clear();
    notifyListeners();
  }
}
