import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:off_side/core/services/service_locator.dart';
import 'package:off_side/cubits/matches_cubit.dart';
import 'package:off_side/routes/app_routers.dart';

void main() {
  runApp(const OffSide());
  setupServiceLocator();

}

class OffSide extends StatelessWidget {
  const OffSide({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<MatchesCubit>(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        onGenerateRoute: AppRouter.generateRoute,
        
      ),
    );
  }
}
