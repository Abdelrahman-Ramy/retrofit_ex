import 'package:json_annotation/json_annotation.dart';
part 'request_model.g.dart';

@JsonSerializable()
class RequestModel {
  final String name;
  final String email;
  final String phone;
  final int gender;
  final String password;
  final String password_confirmation;

  RequestModel({
    required this.name,
    required this.email,
    required this.phone,
    required this.gender,
    required this.password,
    required this.password_confirmation,
  });
  Map<String, dynamic> toJson() => _$RequestModelToJson(this);
}
