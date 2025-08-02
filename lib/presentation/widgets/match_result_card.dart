import 'package:flutter/material.dart';

class MatchResultCard extends StatelessWidget {
 final num homeGoals, awayGoals;
  const MatchResultCard({super.key, required this.homeGoals, required this.awayGoals});

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        style: TextStyle(
          color: Colors.white,
          fontSize: 22,
          fontWeight: FontWeight.bold,
        ),
        children: [
          TextSpan(text: '$homeGoals'),
          TextSpan(text: ':'),
          TextSpan(text: '$awayGoals'),
        ],
      ),
    );
  }
}

class MatchStatus extends StatelessWidget {
  final String status;
  const MatchStatus({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    return Text(status, style: TextStyle(color: Colors.grey));
  }
}
