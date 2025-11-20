import 'package:dummy_game/models/game.dart';

class GameController {
  final List<GameModel> _games = [
    GameModel(
      id: 1,
      title: "Grand Theft Auto V",
      description: "An action-adventure game developed by Rockstar North.",
      rating: 4.5,
      price: 29.99,
      posterPath: "assets/img_game1.jpg",
      isOnSale: true,
      salePrice: 14.99,
    ),

    GameModel(
      id: 2,
      title: "The Witcher 3: Wild Hunt",
      description: "A role-playing game developed by CD Projekt Red.",
      rating: 4.8,
      price: 39.99,
      posterPath: "assets/img_game2.jpg",
    ),

    GameModel(
      id: 3,
      title: "Cyberpunk 2077",
      description: "An open-world, action-adventure story developed by CD Projekt.",
      rating: 3.9,
      price: 59.99,
      posterPath: "assets/img_game3.jpg",
      isOnSale: true,
      salePrice: 29.99,
    ),

    GameModel(
      id: 4,
      title: "Red Dead Redemption 2",
      description: "An epic tale of life in America’s unforgiving heartland.",
      rating: 4.7,
      price: 49.99,
      posterPath: "assets/img_game4.jpg",
    ),

    GameModel(
      id: 5,
      title: "Assassin's Creed III",
      description: "An action-adventure game developed by Ubisoft.",
      rating: 4.2,
      price: 19.99,
      posterPath: "assets/img_game5.jpg",
    )
  ];

  List<GameModel> get games => List.unmodifiable(_games);

  void addGame(GameModel g) {
    // auto id
    final newId = (_games.isEmpty) ? 1 : _games.map((e) => e.id).reduce((a, b) => a > b ? a : b) + 1;
    g.id = newId;
    _games.add(g);
  }

  void updateGame(int id, GameModel updated) {
    final idx = _games.indexWhere((g) => g.id == id);
    if (idx != -1) {
      _games[idx] = updated;
    }
  }

  void deleteGame(int id) {
    _games.removeWhere((g) => g.id == id);
  }

  GameModel? findById(int id) {
    return _games.firstWhere((g) => g.id == id, orElse: () => _games.first);
  }
}
