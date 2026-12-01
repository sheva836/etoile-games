import 'package:flutter/foundation.dart';

import '../data/dummy_games.dart';
import '../models/game.dart';

class StoreProvider extends ChangeNotifier {
  final List<Game> _games = dummyGames;
  final Set<int> _wishlist = {};
  final Set<int> _cart = {};
  String _query = '';
  String _category = 'Semua';

  String get category => _category;

  List<String> get categories =>
      ['Semua', ..._games.map((g) => g.genre).toSet()];

  List<Game> get _byRating =>
      List<Game>.of(_games)..sort((a, b) => b.rating.compareTo(a.rating));

  List<Game> get featuredGames => _byRating.take(4).toList();

  List<Game> get popularGames => _byRating.skip(4).take(10).toList();

  List<Game> get filteredGames {
    return _games.where((g) {
      final matchCategory = _category == 'Semua' || g.genre == _category;
      final matchQuery =
          g.title.toLowerCase().contains(_query.toLowerCase().trim());
      return matchCategory && matchQuery;
    }).toList();
  }

  List<Game> get cartGames => _games.where((g) => _cart.contains(g.id)).toList();

  int get cartTotal => cartGames.fold(0, (sum, g) => sum + g.finalPrice);
  int get wishlistCount => _wishlist.length;
  int get cartCount => _cart.length;

  bool isWishlisted(int id) => _wishlist.contains(id);
  bool isInCart(int id) => _cart.contains(id);

  void setQuery(String value) {
    _query = value;
    notifyListeners();
  }

  void setCategory(String value) {
    _category = value;
    notifyListeners();
  }

  void toggleWishlist(int id) {
    _wishlist.contains(id) ? _wishlist.remove(id) : _wishlist.add(id);
    notifyListeners();
  }

  void toggleCart(int id) {
    _cart.contains(id) ? _cart.remove(id) : _cart.add(id);
    notifyListeners();
  }

  void clearCart() {
    _cart.clear();
    notifyListeners();
  }
}
