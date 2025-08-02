
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:off_side/cubits/matches_cubit.dart';
import 'package:off_side/presentation/widgets/custom_error_widget.dart';
import 'package:off_side/presentation/widgets/custom_loading_widget.dart';
import 'package:off_side/presentation/widgets/matches_list_view.dart';

class CustomBlocBuilder extends StatelessWidget {
  const CustomBlocBuilder({
    super.key,
    required this.scrollController,
  });

  final ScrollController scrollController;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MatchesCubit, MatchesState>(
      builder: (context, state) {
        if (state is MatchesLoading) {
          return const CustomLoadingWidget();
        }
        if (state is MatchesSuccess) {
          return MatchesListView(
            state: state,
            scrollController: scrollController,
          );
        }
        if (state is MatchesFailure) {
          return CustomErrorWidget(errorMessage: state.errorMessage);
        }
        return const Center(child: Text('Unexpected state'));
      },
    );
  }
}
