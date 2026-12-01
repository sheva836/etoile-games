class Game {
  final int id;
  final String title;
  final String genre;
  final String developer;
  final int price;
  final int discount;
  final double rating;
  final String imageUrl;

  const Game({
    required this.id,
    required this.title,
    required this.genre,
    required this.developer,
    required this.price,
    required this.discount,
    required this.rating,
    required this.imageUrl,
  });

  bool get hasDiscount => discount > 0 && price > 0;

  int get finalPrice => price - (price * discount ~/ 100);
}
