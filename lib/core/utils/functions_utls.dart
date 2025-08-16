import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:off_side/core/constants/app_route_names.dart';
import 'package:off_side/cubits/matches_cubit.dart';
import 'package:off_side/data/models/matches/matches_response.dart';
import 'package:off_side/presentation/view_models/match_card_model.dart';
import 'package:off_side/presentation/widgets/finished_match_item.dart';
import 'package:off_side/presentation/widgets/not_started_match_item.dart';

class FunctionsUtls {
  static Future<void> handleTabNavigation(
    int index,
    BuildContext context,
  ) async {
    switch (index) {
      case 0:
        await Navigator.pushNamed(context, AppRoutesName.yesterdayMatches);

        break;
      case 1:
        await Navigator.pushNamed(context, AppRoutesName.toDayMatches);

        break;
      case 2:
        await Navigator.pushNamed(context, AppRoutesName.tomorrowMatches);
        break;
    }
  }

  static settingsOfScrollController(BuildContext context) {
    ScrollController scrollController;
    scrollController = ScrollController();
    scrollController.addListener(() {
      if (scrollController.position.pixels >=
          scrollController.position.maxScrollExtent - 100) {
        log('load more');
        context.read<MatchesCubit>().loadMore();
      }
    });
    return scrollController;
  }

   static itemListBuilder(String matchStatus, MatchesResponse match) {
    if (matchStatus == 'Not Started') {
      final notStartedMatch = MatchCardModel.noStarted(match);
      return NotStartedMatchItem(matchCardModel: notStartedMatch);
    } else {
      final finishedMatch = MatchCardModel.finished(match);
      FinishedMatchItem(matchCardModel: finishedMatch);
    }
  }


}
