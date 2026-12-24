import 'package:material_ui/material_ui.dart';
import 'package:shopping_app/core/theme/app_colors.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text('Cart', style: Theme.of(context).textTheme.bodyLarge),
      ),
      body: Center(
        child: Icon(
          Icons.shopping_cart_outlined,
          size: 300,
          color: AppColors.grey,
        ),
      ),
    );
  }
}
