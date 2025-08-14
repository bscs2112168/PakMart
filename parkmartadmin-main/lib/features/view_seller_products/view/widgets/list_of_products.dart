import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pakmartadmin/config/components/container_with_image.dart';
import 'package:pakmartadmin/config/components/loading_indicator_component.dart';
import 'package:pakmartadmin/config/components/onError_component.dart';
import 'package:pakmartadmin/features/view_seller_products/controller/view_seller_product_controller.dart';
import 'package:pakmartadmin/features/view_seller_products/view/widgets/product_details_bottom_sheet.dart';
import 'package:pakmartadmin/utils/utils.dart';

class ListOfProducts extends ConsumerWidget {
  const ListOfProducts({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final products = ref.watch(sellerProducts);

    return products.when(
      data: (data) {
        if (data.isEmpty) {
          return const Center(child: Text("No Products"));
        }
        return ListView.builder(
          itemCount: data.length,
          itemBuilder: (context, index) {
            final product = data[index];
            return ContainerWithImage(
              onPressed: () {
                Utils.showbottomSheet(
                  context,
                  ProductDetailsBottomSheet(
                    name: product.name,
                    category: product.category,
                    price: product.price,
                    stock: product.stock,
                    description: product.description,
                    seller: product.seller,
                    images: product.images,
                    specifications: product.specifications,
                  ),
                );
              },
              title: product.name,
              image_url: product.images[0],
            );
          },
        );
      },

      error: (error, stackTrace) => Center(child: Text(error.toString())),
      loading: () => LoadingIndicator(msg: "Loading products ..."),
    );
  }
}
