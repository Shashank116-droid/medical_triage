import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../models/triage_response.dart';

part 'api_service.g.dart';

@RestApi(baseUrl: "https://mock.api/")
abstract class ApiService {
  factory ApiService(Dio dio, {String baseUrl}) = _ApiService;

  @GET("/triage")
  Future<TriageResponse> getTriageData();
}
