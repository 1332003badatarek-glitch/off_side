import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

dateReformat(String date) {
  final dateTime = DateTime.parse(date);
  final formatedDate = DateFormat.Hm().format(dateTime.toLocal());
  return formatedDate;
}

class MatchDateCard extends StatelessWidget {
  final String matchDate;

  const MatchDateCard({super.key, required this.matchDate});

  @override
  Widget build(BuildContext context) {
    return Text(
      dateReformat(matchDate),
      style: TextStyle(
        color: Colors.grey,
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}
