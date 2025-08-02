import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:off_side/core/utils/app_colors_utls.dart';
import 'package:off_side/cubits/matches_cubit.dart';
import 'package:off_side/data/models/matches/matches_response.dart';
import 'package:off_side/presentation/widgets/app_bar_actions.dart';
import 'package:off_side/presentation/widgets/app_bar_logo.dart';
import 'package:off_side/presentation/widgets/app_bar_title.dart';
import 'package:off_side/presentation/widgets/search_field_widget.dart';
import 'package:off_side/presentation/widgets/today_matches_view_body.dart';
import 'package:off_side/presentation/widgets/tomorrow_view_body.dart';
import 'package:off_side/presentation/widgets/yasterday_view_body.dart';

class TodayMatchesView extends StatefulWidget {
  const TodayMatchesView({super.key});

  @override
  State<TodayMatchesView> createState() => _TodayMatchesViewState();
}

class _TodayMatchesViewState extends State<TodayMatchesView>
    with SingleTickerProviderStateMixin {
  bool isSearching = false;
  List<MatchesResponse> searchedList = [];
  final TextEditingController searchController = TextEditingController();
  late TabController tabController;

  final List<String> tabTitles = ["Tomorrow", "Today", "Yasterday"];

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: tabTitles.length, vsync: this, initialIndex: 1);
  }

  @override
  void dispose() {
    tabController.dispose();
    searchController.dispose();
    super.dispose();
  }

  void startSearch() {
    ModalRoute.of(context)?.addLocalHistoryEntry(LocalHistoryEntry(onRemove: stopSearch));
    setState(() => isSearching = true);
  }

  void stopSearch() {
    clearSearch();
    context.read<MatchesCubit>().resetSearch();
    setState(() => isSearching = false);
  }

  void clearSearch() {
    searchController.clear();
    context.read<MatchesCubit>().searchForMatches('');
  }

  List<Widget> _buildTabViews() {
    return [
      TomorrowViewBody(isSearching: isSearching, searchedList: searchedList),
      TodayMatchesViewBody(isSearching: isSearching, searchedList: searchedList),
      YasterdayViewBody(isSearching: isSearching, searchedList: searchedList),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<MatchesCubit, MatchesState>(
      listener: (context, state) {
        if (state is MatchesSearch) {
          setState(() {
            searchedList = context.read<MatchesCubit>().searchedList;
            isSearching = state.isSearching;
          });
        }
      },
      child: Scaffold(
        backgroundColor: AppColorsUtls.backgroundColor,
        appBar: AppBar(
          backgroundColor: AppColorsUtls.primaryColor,
          leading: isSearching
              ? const BackButton(color: Colors.white)
              : const AppLogo(),
          title: isSearching
              ? SearchField(
                  controller: searchController,
                  onChanged: (query) => context.read<MatchesCubit>().searchForMatches(query),
                )
              : const AppBarTitle(),
          actions: [
            AppBarActions(
              isSearching: isSearching,
              onSearchPressed: startSearch,
              onClearPressed: () {
                clearSearch();
                Navigator.pop(context);
              },
            ),
          ],
          bottom: TabBar(
            controller: tabController,
            labelColor: Colors.white,
            indicatorColor: Colors.white,
            overlayColor: WidgetStateColor.resolveWith((states) => Colors.white.withAlpha(20)),
            tabs: tabTitles.map((title) => Tab(text: title)).toList(),
          ),
        ),
        body: TabBarView(
          controller: tabController,
          children: _buildTabViews(),
        ),
      ),
    );
  }
}





