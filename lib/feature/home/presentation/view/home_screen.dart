import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shopping_app/core/theme/app_colors.dart';
import 'package:shopping_app/core/widget/product_item_card.dart';
import 'package:shopping_app/feature/home/presentation/viewmodel/home_cubit.dart';
import 'package:shopping_app/feature/home/presentation/viewmodel/home_cubit_state.dart';
import 'package:shopping_app/feature/products_by_category/presentation/view/screens/products_by_category_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: .start,
        children: [
          SizedBox(height: 60),
          Container(
            margin: EdgeInsets.only(left: 17),
            child: Text('Hi !,', style: Theme.of(context).textTheme.bodySmall),
          ),
          SizedBox(height: 4),
          Container(
            margin: EdgeInsets.only(left: 17),
            child: Text(
              'Let’s Start Your Day',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ),
          SizedBox(
            height: 60,
            child: BlocBuilder<HomeCubit, HomeState>(
              buildWhen: (previous, current) =>
                  current is CategoryLoading ||
                  current is CategorySuccess ||
                  current is CategoryError,
              builder: (context, state) {
                if (state is CategorySuccess) {
                  return ListView.separated(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.all(8),
                    itemCount: state.categories.length,
                    separatorBuilder: (_, _) => const SizedBox(width: 8),
                    itemBuilder: (context, index) {
                      final category = state.categories[index];

                      return ActionChip(
                        backgroundColor: AppColors.backGroundGrey,
                        label: Text(category.name ?? ''),
                        onPressed: () {
                          if (category.slug == null || category.slug!.isEmpty) {
                            return;
                          }

                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ProductsByCategoryScreen(
                                slug: category.slug!,
                                categoryName: category.name ?? 'Products',
                              ),
                            ),
                          );
                        },
                      );
                    },
                  );
                }

                if (state is CategoryError) {
                  return Center(child: Text(state.errormessage));
                }

                return const Center(child: CircularProgressIndicator());
              },
            ),
          ),
          Expanded(
            child: BlocBuilder<HomeCubit, HomeState>(
              buildWhen: (previous, current) =>
                  current is HomeLoading ||
                  current is HomeSuccess ||
                  current is HomeError,
              builder: (context, state) {
                if (state is HomeSuccess) {
                  return GridView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: state.data.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 0.65,
                        ),
                    itemBuilder: (context, index) {
                      return ProductItemCard(
                        onTap: () {},
                        product: state.data[index],
                      );
                    },
                  );
                }

                if (state is HomeError) {
                  return Center(child: Text(state.errormessage));
                }

                return const Center(child: CircularProgressIndicator());
              },
            ),
          ),
        ],
      ),
    );
  }
}
