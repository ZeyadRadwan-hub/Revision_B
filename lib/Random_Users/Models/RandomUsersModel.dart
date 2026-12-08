class Randomusersmodel {
  dynamic results;
  Randomusersmodel({required this.results});
  factory Randomusersmodel.fromJson(Map<String, dynamic> json) {
    return Randomusersmodel(results: json['results']);
  }
}
