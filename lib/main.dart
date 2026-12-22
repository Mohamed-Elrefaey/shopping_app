import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shopping_app/core/routes/app_routes.dart';
import 'package:shopping_app/core/theme/app_theme.dart';
import 'package:shopping_app/feature/home/data/repo/data_source/home_data_source_imp.dart';
import 'package:shopping_app/feature/home/data/repo/repo/home_repo_imp.dart';
import 'package:shopping_app/feature/home/presentation/view/home_screen.dart';
import 'package:shopping_app/feature/home/presentation/viewmodel/home_cubit.dart';
import 'package:shopping_app/feature/onboarding/presentation/view/screens/onboarding_screen.dart';
import 'package:shopping_app/feature/onboarding/presentation/view/screens/hello_screen.dart';

void main() {
  runApp(const ShoppingApp());
}

class ShoppingApp extends StatelessWidget {
  const ShoppingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Shopping App',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      initialRoute: AppRoutes.onBoarding,
      routes: {
        AppRoutes.hello: (context) => const HelloScreen(),
        AppRoutes.onBoarding: (context) => const OnboardingScreen(),
        AppRoutes.home: (context) => BlocProvider(
          create: (context) =>
              HomeCubit(HomeRepoImp(dataSource: HomeDataSourceImp()))
                ..intent(GetCategoryIntent())
                ..intent(GetProductIntent()),
          child: HomeScreen(),
        ),
      },
    );
  }
}
