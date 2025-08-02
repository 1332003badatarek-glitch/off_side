import 'package:dio/dio.dart';
import 'package:off_side/core/constants/api_constants.dart';
import 'package:off_side/data/models/matches/matches.dart';
import 'package:retrofit/retrofit.dart';

part 'api_service.g.dart';

@RestApi(baseUrl: baseUrl)
abstract class ApiService {
  factory ApiService(Dio dio, {String? baseUrl}) = _ApiService;

  @GET('/fixtures')
  Future<Matches> getMatchesByDate(@Query('date') String date, );
}
