import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:off_side/core/constants/app_constants.dart';
import 'package:off_side/core/utils/functions_utls.dart';
import 'package:off_side/cubits/matches_cubit.dart';
import 'package:off_side/data/models/matches/matches_response.dart';
import 'package:off_side/presentation/widgets/custom_bloc_builder.dart';

class YasterdayViewBody extends StatefulWidget {
  final bool isSearching;
  final List<MatchesResponse> searchedList;
  const YasterdayViewBody({
    super.key,
    required this.isSearching,
    required this.searchedList,
  });

  @override
  State<YasterdayViewBody> createState() => _YasterdayViewBodyState();
}

class _YasterdayViewBodyState extends State<YasterdayViewBody> {
  // with AutomaticKeepAliveClientMixin
  late ScrollController scrollController;
  final duraton = yasterDayDuration;
  @override
  void initState() {
    super.initState();
    BlocProvider.of<MatchesCubit>(context).getMatchesByDate(duraton);

    scrollController = FunctionsUtls.settingsOfScrollController(context);
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // super.build(context);

    if (widget.isSearching) {
      return ListView.builder(
        controller: scrollController,
        itemCount: widget.searchedList.length,
        itemBuilder: (context, index) {
          final match = widget.searchedList[index];
          final matchStatus = match.fixture!.status!.long!;

          return FunctionsUtls.itemListBuilder(matchStatus, match);
        },
      );
    }

    return MatchesBlocBuilder(scrollController: scrollController);
  }

  // @override
  // bool get wantKeepAlive => true;
}
