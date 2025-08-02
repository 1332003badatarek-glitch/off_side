// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:developer';

import 'package:intl/intl.dart';
import 'package:off_side/core/errors/exception_handler.dart';
import 'package:off_side/data/api/api_service.dart';
import 'package:off_side/data/models/matches/matches_response.dart';

class MatchesRepo {
  ApiService apiService;
  MatchesRepo({required this.apiService});

  Future<List<MatchesResponse>> getMatchesByDate(DateTime date) async {
    try {
      final formattedDate = DateFormat('yyyy-MM-dd').format(date);
      final response = await apiService.getMatchesByDate(formattedDate);

      log('${response.results}');

      return response.matchesResponse!;
    } catch (e) {
      log(e.toString());
      final exception = ExceptionHandler.exceptionHandler(e);
      log(exception.toString());

      throw exception;
    }
  }
}
