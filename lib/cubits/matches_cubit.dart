// import 'dart:developer';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:off_side/core/errors/app_exceptions.dart';
import 'package:off_side/data/models/matches/matches_response.dart';
import 'package:off_side/data/repo/matches_repo.dart';

part 'matches_state.dart';

class MatchesCubit extends Cubit<MatchesState> {
  MatchesCubit(this.matchesRepo) : super(MatchesInitial());

  final MatchesRepo matchesRepo;

  List<MatchesResponse> allMatches = [];
  List<MatchesResponse> _visibleMatches = [];
  final int _itemPerPage = 10;
  int _currentpage = 0;
  List<MatchesResponse> searchedList = [];

  bool hasMore = true;

  void searchForMatches(String query) {
    final lowerQuery = query.toLowerCase();

    searchedList = allMatches.where((match) {
      final home = match.teams?.home?.name?.toLowerCase() ?? '';
      final away = match.teams?.away?.name?.toLowerCase() ?? '';
      return home.startsWith(lowerQuery) || away.startsWith(lowerQuery);
    }).toList();

    emit(MatchesSearch(isSearching: query.isNotEmpty));
  }
  void resetSearch() {
  emit(MatchesSuccess(matches: List.from(_visibleMatches)));
}

  Future<void> getMatchesByDate(DateTime date) async {
    emit(MatchesLoading());
    try {
      _currentpage = 0;
      _visibleMatches = [];
      allMatches = await matchesRepo.getMatchesByDate(date);
      _loadNextPage();
    } on AppExceptions catch (e) {
      emit(MatchesFailure(errorMessage: e.message));
    }
  }

  void loadMore() {
    if (state is MatchesSuccess) {
      _loadNextPage();
    }
  }

  void _loadNextPage() {
    final start = _currentpage * _itemPerPage;
    final end = start + _itemPerPage;
    if (start < allMatches.length) {
      final nextItem = allMatches.sublist(
        start,
        end > allMatches.length ? allMatches.length : end,
      );
      _visibleMatches.addAll(nextItem);

      _currentpage++;
      hasMore = _visibleMatches.length < allMatches.length;
      emit(MatchesSuccess(matches: List.from(_visibleMatches)));
    }
  }
}
