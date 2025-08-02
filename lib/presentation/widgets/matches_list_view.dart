import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:off_side/cubits/matches_cubit.dart';
import 'package:off_side/presentation/widgets/finished_match_item.dart';
import 'package:off_side/presentation/widgets/not_started_match_item.dart';

class MatchesListView extends StatelessWidget {
  final MatchesSuccess state;
  final ScrollController scrollController;
  const MatchesListView({
    super.key,
    required this.state,
    required this.scrollController,
  });

  @override
  Widget build(BuildContext context) {
    final matches = state.matches;
    final hasMore = context.read<MatchesCubit>().hasMore;
    return ListView.builder(
      controller: scrollController,
      itemCount: matches.length + (hasMore ? 1 : 0),
      itemBuilder: (context, index) {
        if (index < matches.length) {
          final match = matches[index];
          final isStarted = match.fixture!.status!.long != 'Not Started';

          return isStarted
              ? FinishedMatchItem(
                leagueLogo: match.league!.logo!,
                leagueName: match.league!.name!,
                homeLogo: match.teams!.home!.logo!,
                homeName: match.teams!.home!.name!,
                awayLogo: match.teams!.away!.logo!,
                awayName: match.teams!.away!.name!,
                matchStatus: match.fixture!.status!.long!,
                homeGoals: match.goals!.home ?? 0,
                awayGoals: match.goals!.away ?? 0,
              )
              : NotStartedMatchItem(
                leagueLogo: match.league!.logo!,
                leagueName: match.league!.name!,
                homeLogo: match.teams!.home!.logo!,
                homeName: match.teams!.home!.name!,
                awayLogo: match.teams!.away!.logo!,
                awayName: match.teams!.away!.name!,
                matchStatus: match.fixture!.status!.long!,
                matchDate: match.fixture!.date!,
              );
        } else {
          return hasMore
              ? const Padding(
                padding: EdgeInsets.all(16),
                child: Center(
                  child: CircularProgressIndicator(color: Colors.white),
                ),
              )
              : const SizedBox.shrink();
        }
      },
    );
  }
}
