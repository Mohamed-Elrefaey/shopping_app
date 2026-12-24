import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../view_model/bottom_nav_cubit.dart';
import '../view_model/bottom_nav_state.dart';

import 'package:shopping_app/feature/home/presentation/view/home_screen.dart';

import '../../cart/presentation/view/screens/cart_screen.dart';
import '../../favourite/presentation/view/screens/favourite_screen.dart';
import '../../account/presentation/view/screens/account_screen.dart';

class BottomNavScreen extends StatelessWidget {
  const BottomNavScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final pages = [
      const HomeScreen(),
      const CartScreen(),
      const FavouriteScreen(),
      const AccountScreen(),
    ];

    return BlocBuilder<BottomNavCubit, BottomNavState>(
      builder: (context, state) {
        return Scaffold(
          body: IndexedStack(index: state.currentIndex, children: pages),
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: state.currentIndex,
            onTap: (index) {
              context.read<BottomNavCubit>().changeTab(index);
            },
            type: BottomNavigationBarType.fixed,
            selectedItemColor: const Color(0xFFFFA800),
            unselectedItemColor: Colors.grey,
            items: const [
              BottomNavigationBarItem(
                icon: ImageIcon(AssetImage("assets/icon/home_icon.png")),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: ImageIcon(AssetImage("assets/icon/cart_icon.png")),
                label: 'Cart',
              ),
              BottomNavigationBarItem(
                icon: ImageIcon(AssetImage("assets/icon/favorite_icon.png")),
                label: 'Favorite',
              ),
              BottomNavigationBarItem(
                icon: ImageIcon(AssetImage("assets/icon/profile_icon.png")),
                label: 'Account',
              ),
            ],
          ),
        );
      },
    );
  }
}
