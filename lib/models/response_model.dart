import 'package:json_annotation/json_annotation.dart';
part 'response_model.g.dart';

@JsonSerializable()
class ResponseModel {
  final String message;
  final Data data;
  final bool status;
  final int code;

  ResponseModel({
    required this.message,
    required this.data,
    required this.status,
    required this.code,
  });

  factory ResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ResponseModelFromJson(json);
}

@JsonSerializable()
class Data {
  final String token;
  final String username;

  Data({required this.token, required this.username});

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);
}
