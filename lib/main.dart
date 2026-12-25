import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shopping_app/core/routes/app_routes.dart';
import 'package:shopping_app/core/theme/app_theme.dart';
import 'package:shopping_app/feature/bottomNav/app_section/view/bottom_nav_screen.dart';
import 'package:shopping_app/feature/bottomNav/app_section/view_model/bottom_nav_cubit.dart';
import 'package:shopping_app/feature/home/data/repo/data_source/home_data_source_imp.dart';
import 'package:shopping_app/feature/home/data/repo/repo/home_repo_imp.dart';
import 'package:shopping_app/feature/home/presentation/viewmodel/home_cubit.dart';
import 'package:shopping_app/feature/onboarding/presentation/view/screens/onboarding_screen.dart';
import 'package:shopping_app/feature/onboarding/presentation/view/screens/hello_screen.dart';
import 'package:shopping_app/core/di/service_locator.dart';
import 'package:shopping_app/core/helper/startup_helper.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  configureDependencies();

  await serviceLocator<StartupHelper>().startupAppInit();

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
      initialRoute: serviceLocator<StartupHelper>().initialRoute(),
      routes: {
        AppRoutes.hello: (context) => const HelloScreen(),
        AppRoutes.onBoarding: (context) => const OnboardingScreen(),
        AppRoutes.home: (context) => MultiBlocProvider(
          providers: [
            BlocProvider(create: (_) => BottomNavCubit()),
            BlocProvider(
              create: (_) =>
                  HomeCubit(HomeRepoImp(dataSource: HomeDataSourceImp()))
                    ..intent(GetCategoryIntent())
                    ..intent(GetProductIntent()),
            ),
          ],
          child: const BottomNavScreen(),
        ),
      },
    );
  }
}
