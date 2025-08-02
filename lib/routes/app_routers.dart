import 'package:flutter/material.dart';
import 'package:off_side/core/constants/app_route_names.dart';
import 'package:off_side/presentation/views/today_matches_view.dart';

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutesName.toDayMatches:
        return MaterialPageRoute(builder: (_) => TodayMatchesView());

      // case AppRoutesName.yesterdayMatches:
        // return MaterialPageRoute(builder: (_) => YasterdayMatchesView());

      // case AppRoutesName.tomorrowMatches:
        // return MaterialPageRoute(builder: (_) => YasterdayMatchesView());

      default:
        return MaterialPageRoute(
          builder:
              (_) => Scaffold(
                body: Center(
                  child: Text('No route defined for ${settings.name}'),
                ),
              ),
        );
    }
  }
}
