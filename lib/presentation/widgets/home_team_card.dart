import 'package:flutter/material.dart';
import 'package:off_side/presentation/widgets/team_or_league_logo.dart';
import 'package:off_side/presentation/widgets/team_or_league_name.dart';

class HomeTeamCard extends StatelessWidget {
  final String name;
  final String image;

  const HomeTeamCard({super.key, required this.name, required this.image});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      // crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        TeamOrLeagueName(teamOrLeagueName: name,textAlign: TextAlign.end,),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: TeamOrLeagueLogo(image: image),
        ),
      ],
    );
  }
}
