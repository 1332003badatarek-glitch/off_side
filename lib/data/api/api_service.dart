import 'package:dio/dio.dart';
import 'package:off_side/core/utils/networking.dart';
import 'package:off_side/data/models/matches/matches.dart';
import 'package:retrofit/retrofit.dart';

part 'api_service.g.dart';

@RestApi(baseUrl: Networking.baseUrl)
abstract class ApiService {
  factory ApiService(Dio dio, {String? baseUrl}) = _ApiService;

  @GET('/fixtures')
  Future<Matches> getMatchesByDate(@Query('date') String date, );
}
