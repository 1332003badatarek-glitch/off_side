import 'package:flutter/material.dart';
import 'package:off_side/core/utils/app_colors_utls.dart';
import 'package:off_side/presentation/widgets/away_or_league_card.dart';
import 'package:off_side/presentation/widgets/home_team_card.dart';
import 'package:off_side/presentation/widgets/match_date_card.dart';
import 'package:off_side/presentation/widgets/match_result_card.dart';

class NotStartedMatchItem extends StatelessWidget {
  final String leagueName, leagueLogo;
  final String homeName, homeLogo;
  final String awayName, awayLogo;
  final String matchStatus;
  final String matchDate;

  const NotStartedMatchItem({
    super.key,
    required this.leagueName,
    required this.leagueLogo,
    required this.homeName,
    required this.homeLogo,
    required this.awayName,
    required this.awayLogo,
    required this.matchStatus,
    required this.matchDate,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        height: MediaQuery.sizeOf(context).height * 1 / 6,
        width: MediaQuery.sizeOf(context).width,
        decoration: BoxDecoration(
          color: AppColorsUtls.primaryColor,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Padding(
              padding: const EdgeInsets.only(right: 8, left: 8, top: 8),
              child: AwayTeamOrLeagueCard(logo: leagueLogo, name: leagueName),
            ),
            Divider(color: AppColorsUtls.backgroundColor),
            MatchStatus(status: matchStatus),

            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      width: MediaQuery.sizeOf(context).width * 1 / 3,
                      child: HomeTeamCard(name: homeName, image: homeLogo),
                    ),

                    MatchDateCard(matchDate: matchDate),

                    SizedBox(
                      width: MediaQuery.sizeOf(context).width * 1 / 3,
                      child: AwayTeamOrLeagueCard(
                        name: awayName,
                        logo: awayLogo,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
