class Bookmodel {
  int id;
  String? imageUrl;
  num? price;
  String? title;
  String? author;
  String? description;
  num? rate;
  Bookmodel({
    required this.id,
    required this.author,
    required this.description,
    required this.imageUrl,
    required this.price,
    required this.rate,
    required this.title,
  });
  factory Bookmodel.fromJson(Map<String, dynamic> json) {
    return Bookmodel(
      id: json['id'],
      author: json['author'],
      description: json['description'],
      imageUrl: json['imageUrl'],
      price: json['price'],
      rate: json['rate'],
      title: json['title'],
    );
  }
}
