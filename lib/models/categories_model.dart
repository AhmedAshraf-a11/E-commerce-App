// To parse this JSON data, do
//     final categoriesModel = categoriesModelFromJson(jsonString);
List<String> categoriesModelFromJson(str) =>
    List<String>.from(str.map((x) => x));
