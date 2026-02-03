import 'package:a/models/request_model.dart';
import 'package:a/models/response_model.dart';

import 'package:dio/dio.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';
part 'api.g.dart';

@RestApi(baseUrl: 'https://vcare.integration25.com/api')
abstract class ApiServices {
  factory ApiServices(Dio dio) = _ApiServices;

  @POST('/auth/register')
  Future<ResponseModel> getData(@Body() RequestModel r);
}
