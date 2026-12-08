class Newsmodel {
  String status;
  int totalResults;
  dynamic articles;
  Newsmodel({
    required this.totalResults,
    required this.articles,
    required this.status,
  });
  factory Newsmodel.fromJson(Map<String, dynamic> json) {
    return Newsmodel(
      totalResults: json['totalResults'],
      articles: json['articles'],
      status: json['status'],
    );
  }
}
