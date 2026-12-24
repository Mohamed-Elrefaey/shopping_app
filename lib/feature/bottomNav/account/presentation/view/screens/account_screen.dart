import 'package:material_ui/material_ui.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text('Account', style: Theme.of(context).textTheme.bodyLarge),
      ),
      body: const Center(child: Text('Account Screen')),
    );
  }
}
