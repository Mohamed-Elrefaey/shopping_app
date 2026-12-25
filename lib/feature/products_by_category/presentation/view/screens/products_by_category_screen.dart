
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shopping_app/core/di/service_locator.dart';
import 'package:shopping_app/core/widget/product_item_card.dart';
import 'package:shopping_app/feature/products_by_category/presentation/view_model/products_by_category_cubit.dart';
import 'package:shopping_app/feature/products_by_category/presentation/view_model/products_by_category_state.dart';

class ProductsByCategoryScreen extends StatelessWidget {
  final String slug;
  final String categoryName;

  const ProductsByCategoryScreen({
    super.key,
    required this.slug,
    required this.categoryName,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => serviceLocator<ProductsByCategoryCubit>()
        ..getProductsByCategory(slug),
      child: Scaffold(
        appBar: AppBar(
          title: Text(categoryName),
        ),
        body: BlocBuilder<ProductsByCategoryCubit,
            ProductsByCategoryState>(
          builder: (context, state) {
            if (state is ProductsByCategoryLoading) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            if (state is ProductsByCategoryError) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(state.message),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: () {
                        context
                            .read<ProductsByCategoryCubit>()
                            .getProductsByCategory(slug);
                      },
                      child: const Text('Try Again'),
                    ),
                  ],
                ),
              );
            }

            if (state is ProductsByCategoryEmpty) {
              return const Center(
                child: Text('No products found'),
              );
            }

            if (state is ProductsByCategorySuccess) {
              final products = state.products.articles ?? [];

              return GridView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: products.length,
                gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.52,
                ),
                itemBuilder: (context, index) {
                  return ProductItemCard(
                    product: products[index],
                    onTap: null,
                  );
                },
              );
            }

            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
