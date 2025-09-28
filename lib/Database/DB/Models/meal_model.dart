class Meal {
  final String mealName;
  final String? photoLocation;
  final String description;
  final String rate;
  final String time;
  Meal({
    required this.mealName,
    required this.photoLocation,
    required this.rate,
    required this.time,
    required this.description,
  });

  factory Meal.fromMap(Map<String, dynamic> map) {
    return Meal(
      mealName: map["mealName"] ?? "",
      photoLocation: map["imageUrl"] ?? "assets/Images/Error.png",
      rate: map["rate"] ?? "",
      time: map["time"] ?? "",
      description: map["descreption"] ?? ""
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "mealName": mealName,
      "imageUrl": photoLocation,
      "descreption": description,
      "rate": rate,
      "time": time,
    };
  }
}
