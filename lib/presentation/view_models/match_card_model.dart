import 'package:off_side/data/models/matches/matches_response.dart';

class MatchCardModel {
  final String? leagueName, leagueLogo;
  final String? homeName, homeLogo;
  final String? awayName, awayLogo;
  final String? matchStatus;
  final num? homeGoals, awayGoals;
  final String? matchDate;

  MatchCardModel({
    this.leagueName,
    this.leagueLogo,
    this.homeName,
    this.homeLogo,
    this.awayName,
    this.awayLogo,
    this.matchStatus,
    this.homeGoals,
    this.awayGoals,
    this.matchDate,
  });

  factory MatchCardModel.commonData(MatchesResponse match) {
    return MatchCardModel(
      leagueName: match.league!.name,
      leagueLogo: match.league!.logo,
      homeName: match.teams!.home!.name,
      homeLogo: match.teams!.home!.logo,
      awayName: match.teams!.away!.name,
      awayLogo: match.teams!.away!.logo,
      matchStatus: match.fixture!.status!.long,
    );
  }

  factory MatchCardModel.finished(MatchesResponse match) {
    final commonData = MatchCardModel.commonData(match);
    return MatchCardModel(
      leagueName: commonData.leagueName,
      leagueLogo: commonData.leagueLogo,
      homeName: commonData.homeName,
      homeLogo: commonData.homeLogo,
      awayName: commonData.awayName,
      awayLogo: commonData.awayLogo,
      matchStatus: commonData.matchStatus,
      homeGoals: match.goals?.home ?? 0,
      awayGoals: match.goals?.away ?? 0,
    );
  }

  factory MatchCardModel.noStarted(MatchesResponse match) {
    final commonData = MatchCardModel.commonData(match);
    return MatchCardModel(
      leagueName: commonData.leagueName,
      leagueLogo: commonData.leagueLogo,
      homeName: commonData.homeName,
      homeLogo: commonData.homeLogo,
      awayName: commonData.awayName,
      awayLogo: commonData.awayLogo,
      matchStatus: commonData.matchStatus,
      matchDate: match.fixture?.date ?? ' ',
    );
  }
}
