class ListModel {
  int id;
  String name;
  int age;
  int distance;
  String? img;

  ListModel({
    required this.id,
    required this.name,
    required this.age,
    required this.distance,
    this.img,
  });

  factory ListModel.fromJson(Map<String, dynamic> json) {
    return ListModel(
      id: json["id"],
      name: json["name"],
      age: json["age"],
      distance: json["distance"],
      img: json["img"],
    );
  }
}
