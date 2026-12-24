import 'package:material_ui/material_ui.dart';

class FavouriteScreen extends StatelessWidget {
  const FavouriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favorite')),
      body: const Center(
        child: Text('Favorite Screen'),
      ),
    );
  }
}