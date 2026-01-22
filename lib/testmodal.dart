import 'package:flutter/foundation.dart';

class TestModel{
  int id;
  String name;
  String url;
  String dec;

  TestModel({
    required this.id,
    required this.url,
    required this.dec,
    required this.name,
});
  factory TestModel.fromJson(Map<String, dynamic> json) {
    return TestModel(
        id: json["id"],
        url: json["url"],
        dec: json["dec"],
        name: json["name"],
    );
  }

  Map<String, dynamic> toJson () {
    return {
      "id": id,
      "name": name,
      "url": url,
      "dec": dec
    };
  }
}
