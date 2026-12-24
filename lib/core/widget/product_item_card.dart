import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shopping_app/core/theme/app_colors.dart';
import 'package:shopping_app/core/widget/fav-icon.dart';
import 'package:shopping_app/feature/home/data/model/model_producr.dart';

// ignore: must_be_immutable
class ProductItemCard extends StatelessWidget {
  ProductItemCard({
    super.key,
    required this.onTap,
    this.favoriteOnTap,

    required this.product,
  });

  final Widget? favoriteOnTap;

  final void Function()? onTap;
  Articles product;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: AppColors.orangeLight, width: 2),
        ),
        child: Column(
          children: [
            Stack(
              children: [
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: ClipRRect(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(18),
                      topRight: Radius.circular(18),
                    ),
                    child: SizedBox(
                      height: 150,
                      width: double.infinity,
                      child: CachedNetworkImage(
                        imageUrl: product.images?.firstOrNull ?? '',
                        placeholder: (context, url) =>
                            CircularProgressIndicator(
                              color: AppColors.primaryOrange,
                              padding: EdgeInsets.all(60),
                            ),
                        errorWidget: (context, url, error) => Icon(Icons.error),
                      ),
                    ),
                  ),
                ),

                Positioned(right: 4, child: FavoriteButton()),
              ],
            ),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.title ?? "",
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.labelMedium!
                        .copyWith(fontWeight: FontWeight.bold),
                  ),

                  SizedBox(height: 4),

                  Text(
                    "EGP ${product.price}",
                    maxLines: 2,
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),

                  Card(
                    color: Colors.grey.shade300,
                    child: Padding(
                      padding: EdgeInsets.all(4.0),
                      child: Text(
                        softWrap: true,
                        maxLines: 2,
                        "Disc:${product.discountPercentage ?? 0}%",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: AppColors.red,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ),

                  Row(
                    children: [
                      Icon(Icons.star, color: AppColors.orangeLight, size: 16),
                      SizedBox(width: 2),
                      Text(
                        "${product.rating}",
                        style: Theme.of(context).textTheme.labelMedium
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
