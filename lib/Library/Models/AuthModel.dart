class Authmodel {
  String message;
  bool statusCode;

  Authmodel({required this.message, required this.statusCode});

  factory Authmodel.fromJson(Map<String, dynamic> json) {
    return Authmodel(message: json['message'], statusCode: json['statusCode']);
  }
}
