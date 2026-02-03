import 'package:json_annotation/json_annotation.dart';
part 'categoriy_model.g.dart';

@JsonSerializable()
class CategoriyModel {
  final int id;
  final String name;
  final String slug;
  final String image;
  final DateTime creationAt;
  final DateTime updatedAt;

  CategoriyModel({
    required this.id,
    required this.name,
    required this.slug,
    required this.image,
    required this.creationAt,
    required this.updatedAt,
  });

  factory CategoriyModel.fromJson(Map<String, dynamic> json) =>
      _$CategoriyModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$CategoriyModelToJson(this);
}
