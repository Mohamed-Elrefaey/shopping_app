import 'package:introduction_screen/introduction_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shopping_app/core/constants/app_assets.dart';
import 'package:shopping_app/core/routes/app_routes.dart';
import 'package:shopping_app/core/theme/app_colors.dart';
import 'package:shopping_app/feature/onboarding/presentation/view/widgets/button_style.dart';
import 'package:shopping_app/feature/onboarding/presentation/view/widgets/image_widget.dart';
import 'package:shopping_app/feature/onboarding/presentation/view/widgets/page_decoration.dart';

import 'hello_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});
  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final introKey = GlobalKey<IntroductionScreenState>();
  int currentIndex = 0;
  Future<void> goToHome() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('onboardingDone', true);
    if (!mounted) return;
    Navigator.pushReplacementNamed(context, AppRoutes.home);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return IntroductionScreen(
              key: introKey,
              globalBackgroundColor: AppColors.white,
              animationDuration: 350,
              onChange: (index) {
                setState(() {
                  currentIndex = index;
                });
              },
              globalHeader: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: SizedBox(
                  height: 55,
                  child: Row(
                    mainAxisAlignment: currentIndex == 0
                        ? MainAxisAlignment.end
                        : MainAxisAlignment.start,
                    children: [
                      if (currentIndex == 0)
                        TextButton(
                          onPressed: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => HelloScreen(),
                              ),
                            );
                          },
                          child: Text(
                            'Skip',
                            style: TextStyle(
                              color: AppColors.grey,
                              fontSize: 16,
                            ),
                          ),
                        )
                      else
                        IconButton(
                          onPressed: () {
                            introKey.currentState?.previous();
                          },
                          icon: Icon(Icons.arrow_back, color: AppColors.black),
                        ),
                    ],
                  ),
                ),
              ),
              pages: [
                PageViewModel(
                  title: 'Discover Trends',
                  body:
                      'Now we are here to provide\n'
                      'variety of the best fashion',
                  image: buildImage(
                    AppAssets.girlPhoto,
                    constraints.maxHeight * 0.43,
                  ),
                  decoration: pageDecoration(),
                  footer: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: ElevatedButton(
                      onPressed: () {
                        introKey.currentState?.next();
                      },
                      style: buttonStyle(),
                      child: Text('Next'),
                    ),
                  ),
                ),
                PageViewModel(
                  title: 'Latest out fit',
                  body:
                      'Express your self through\n'
                      'the art of the fashionism',
                  image: buildImage(
                    AppAssets.boyPhoto,
                    constraints.maxHeight * 0.43,
                  ),
                  decoration: pageDecoration(),
                  footer: Padding(
                    padding: EdgeInsetsGeometry.symmetric(horizontal: 20),
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => HelloScreen(),
                          ),
                        );
                      },
                      style: buttonStyle(),
                      child: Text('Get Started'),
                    ),
                  ),
                ),
              ],
              showSkipButton: false,
              showBackButton: false,
              showNextButton: false,
              showDoneButton: false,
              isProgress: true,
              isProgressTap: true,
              dotsDecorator: const DotsDecorator(
                size: Size(9, 9),
                activeSize: Size(9, 9),
                color: AppColors.lightGray,
                activeColor: AppColors.blackDark,
                spacing: EdgeInsets.symmetric(horizontal: 3),
              ),
              controlsPosition: Position(
                top: constraints.maxHeight * 0.52,
                left: 0,
                right: 0,
              ),
              controlsPadding: EdgeInsets.zero,
            );
          },
        ),
      ),
    );
  }
}
