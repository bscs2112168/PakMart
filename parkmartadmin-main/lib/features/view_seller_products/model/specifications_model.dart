class Specifications {
  Specifications({required this.key, required this.value});
  String key;
  String value;

  factory Specifications.fromJson(Map<String, dynamic> json) {
    return Specifications(key: json['key'] ?? "", value: json['value'] ?? "");
  }
}
