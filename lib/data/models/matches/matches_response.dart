import 'package:collection/collection.dart';

import 'fixture.dart';
import 'goals.dart';
import 'league.dart';
import 'score.dart';
import 'teams.dart';

class MatchesResponse {
  Fixture? fixture;
  League? league;
  Teams? teams;
  Goals? goals;
  Score? score;

  MatchesResponse({
    this.fixture,
    this.league,
    this.teams,
    this.goals,
    this.score,
  });

  factory MatchesResponse.fromJson(Map<String, dynamic> json) =>
      MatchesResponse(
        fixture:
            json['fixture'] == null
                ? null
                : Fixture.fromJson(Map<String, dynamic>.from(json['fixture'])),
        league:
            json['league'] == null
                ? null
                : League.fromJson(Map<String, dynamic>.from(json['league'])),
        teams:
            json['teams'] == null
                ? null
                : Teams.fromJson(Map<String, dynamic>.from(json['teams'])),
        goals:
            json['goals'] == null
                ? null
                : Goals.fromJson(Map<String, dynamic>.from(json['goals'])),
        score:
            json['score'] == null
                ? null
                : Score.fromJson(Map<String, dynamic>.from(json['score'])),
      );

  Map<String, dynamic> toJson() => {
    if (fixture != null) 'fixture': fixture?.toJson(),
    if (league != null) 'league': league?.toJson(),
    if (teams != null) 'teams': teams?.toJson(),
    if (goals != null) 'goals': goals?.toJson(),
    if (score != null) 'score': score?.toJson(),
  };

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    if (other is! MatchesResponse) return false;
    final mapEquals = const DeepCollectionEquality().equals;
    return mapEquals(other.toJson(), toJson());
  }

  @override
  int get hashCode =>
      fixture.hashCode ^
      league.hashCode ^
      teams.hashCode ^
      goals.hashCode ^
      score.hashCode;
}
