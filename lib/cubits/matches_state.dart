part of 'matches_cubit.dart';


abstract class MatchesState extends Equatable {
  const MatchesState();
  @override
  List<Object?> get props => [];
}

class MatchesInitial extends MatchesState {}

class MatchesLoading extends MatchesState {
  const MatchesLoading();
}

class MatchesSuccess extends MatchesState {
  final List<MatchesResponse> matches;

  const MatchesSuccess({required this.matches});

  @override
  List<Object?> get props => [matches];
}

class MatchesFailure extends MatchesState {
  final String errorMessage;
  const MatchesFailure({required this.errorMessage});
  @override
  List<Object?> get props => [errorMessage];
}
// ignore: must_be_immutable
class MatchesSearch extends MatchesState {
    bool isSearching = false;
    MatchesSearch({required this.isSearching });
  @override
  List<Object?> get props => [isSearching];
}
