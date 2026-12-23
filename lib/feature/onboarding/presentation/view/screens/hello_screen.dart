import 'package:material_ui/material_ui.dart';
import 'package:shopping_app/core/routes/app_routes.dart';
import 'package:shopping_app/core/theme/app_colors.dart';
import 'package:shopping_app/feature/onboarding/presentation/view/widgets/button_style.dart';

class HelloScreen extends StatelessWidget {
  const HelloScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.sizeOf(context).height;

    return Scaffold(
      backgroundColor: AppColors.backGroundGrey,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: screenHeight * 0.08),
              Image.asset(
                'assets/image/hello.png',
                height: screenHeight * 0.28,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 40),
              const Text(
                'Hello!',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 48, color: AppColors.black),
              ),
              const Spacer(),
              ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context, AppRoutes.home);
                },
                style: buttonStyle(),
                child: const Text('Sign up'),
              ),
              const SizedBox(height: 16),
              OutlinedButton(
                onPressed: () {
                  Navigator.pushNamed(context, AppRoutes.home);
                },
                style: buttonStyle().copyWith(
                  backgroundColor: const WidgetStatePropertyAll(
                    Colors.transparent,
                  ),
                  foregroundColor: const WidgetStatePropertyAll(
                    AppColors.primaryOrange,
                  ),
                  overlayColor: WidgetStatePropertyAll(
                    AppColors.primaryOrange.withValues(alpha: 0.15),
                  ),
                  side: const WidgetStatePropertyAll(
                    BorderSide(color: AppColors.primaryOrange, width: 1.5),
                  ),
                ),
                child: const Text('Login'),
              ),
              SizedBox(height: screenHeight * 0.09),
            ],
          ),
        ),
      ),
    );
  }
}
