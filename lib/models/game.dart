class GameModel {
  int id;
  String title;
  String description;
  double? rating;
  double price;
  String posterPath;
  bool isOnSale;
  double? salePrice;

  GameModel({
    required this.id,
    required this.title,
    required this.description,
    this.rating,
    required this.price,
    required this.posterPath,
    this.isOnSale = false,
    this.salePrice,
  });
}
