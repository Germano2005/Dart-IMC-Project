class Pessoa {
  String? _name;
  double? _height;
  double? _weight;

  //Setters
  void setName(String name) => _name = name;
  void setHeight(double height) => _height = height;
  void setWeight(double weight) => _weight = weight;

  //Getters
  String get name => _name ?? "";
  double get height => _height ?? 0;
  double get weight => _weight ?? 0.0;
}
