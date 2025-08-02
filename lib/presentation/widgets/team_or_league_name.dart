import 'package:flutter/material.dart';

class TeamOrLeagueName extends StatelessWidget {
  final String teamOrLeagueName;
  final TextAlign textAlign;
  const TeamOrLeagueName({
    super.key,
    required this.teamOrLeagueName,
    required this.textAlign,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Text(
        (teamOrLeagueName.length >= 20)
            ? '${teamOrLeagueName.substring(0, 14)}...'
            : teamOrLeagueName,
        overflow: TextOverflow.ellipsis,
        textAlign: textAlign,
        maxLines: 1,
        style: TextStyle(
          fontSize: 12,
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
