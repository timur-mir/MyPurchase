import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';
import '../adapters/purchase_adapter.dart';
import '../models/purchase.dart';

class PurchaseProvider with ChangeNotifier {
  List<Purchase> _purchases = [];
  DateTimeRange? _selectedPeriod;
  double _budget = 0.0;

  Future<void> initHive() async {
    await Hive.initFlutter();
    Hive.registerAdapter(PurchaseAdapter());
    await Hive.openBox<Purchase>('purchases');
    _purchases = Hive.box<Purchase>('purchases').values.toList();
    notifyListeners();
  }

  void addPurchase(Purchase purchase) {
    Hive.box<Purchase>('purchases').put(purchase.id, purchase);
    _purchases.add(purchase);
    notifyListeners();
  }

  void deletePurchase(String id) {
    Hive.box<Purchase>('purchases').delete(id);
    _purchases.removeWhere((p) => p.id == id);
    notifyListeners();
  }

  List<Purchase> get purchases => _purchases;

  get filteredPurchases => null;

  List<Purchase> filterByPeriod(DateTimeRange range) {
    return _purchases.where((p) =>
    p.date.isAfter(range.start) &&
        p.date.isBefore(range.end)
    ).toList();
  }

  Map<String, double> getCategoryTotals() {
    final totals = <String, double>{};
    for (var purchase in _purchases) {
      totals[purchase.category] =
          (totals[purchase.category] ?? 0) + purchase.amount;
    }
    return totals;
  }

  set budget(double value) {
    _budget = value;
    notifyListeners();
  }
}