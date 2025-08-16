import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:off_side/core/utils/functions_utls.dart';
import 'package:off_side/cubits/matches_cubit.dart';
// import 'package:off_side/presentation/widgets/match_result_card.dart';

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

          final matchStatus = match.fixture!.status!.long!;

         return  FunctionsUtls.itemListBuilder(matchStatus, match);

   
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



       //           return isStarted
          //               ? FinishedMatchItem(
          // matchCardModel: ,
          //               )
          //               : NotStartedMatchItem(
          //                 leagueLogo: match.league!.logo!,
          //                 leagueName: match.league!.name!,
          //                 homeLogo: match.teams!.home!.logo!,
          //                 homeName: match.teams!.home!.name!,
          //                 awayLogo: match.teams!.away!.logo!,
          //                 awayName: match.teams!.away!.name!,
          //                 matchStatus: match.fixture!.status!.long!,
          //                 matchDate: match.fixture!.date!,
          //               );
