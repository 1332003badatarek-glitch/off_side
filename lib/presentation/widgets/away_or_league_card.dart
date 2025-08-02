import 'package:flutter/material.dart';
import 'package:off_side/presentation/widgets/team_or_league_logo.dart';
import 'package:off_side/presentation/widgets/team_or_league_name.dart';

class AwayTeamOrLeagueCard extends StatelessWidget {
  final String name;
  final String logo;

  const AwayTeamOrLeagueCard({
    super.key,
    required this.name,
    required this.logo,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: TeamOrLeagueLogo(image: logo),
        ),

        TeamOrLeagueName(teamOrLeagueName: name,textAlign: TextAlign.start,),
      ],
    );
  }
}
