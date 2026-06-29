import 'package:adminbarber/Features/Drawer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/Models/ProductModel.dart';
import '../../../../core/Utilities/Styles.dart';
import '../../../../core/Utilities/TextStyles.dart';
import 'Manager/product_management_cubit.dart';
import 'Manager/product_management_state.dart';

class ProductManagementView extends StatelessWidget {
  const ProductManagementView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightBackground,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: AppColors.lightBackground,
        title: Text(
          "Product Management",
          style: AppTextStyles.heading(AppColors.primaryNavy),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: AppColors.primaryNavy),
            onPressed: () {
              context.read<ProductManagementCubit>().fetchProducts();
            },
          ),

        ],
      ),

      // Drawer with styles
      drawer: AdminDrawer(),

      body: BlocBuilder<ProductManagementCubit, ProductManagementState>(
        builder: (context, state) {
          if (state is ProductManagementLoading) {
            return const Center(child: CircularProgressIndicator(color: AppColors.accentyellow,));
          } else if (state is ProductManagementLoaded) {
            final products = state.products;

            if (products.isEmpty) {
              return Center(
                child: Text("No products found", style: AppTextStyles.subheading(AppColors.lightSecondaryText)),
              );
            }

            return ListView.builder(
              itemCount: products.length,
              itemBuilder: (context, index) {
                final ProductModel product = products[index];
                return Card(
                  color:  product.ProductStatus == "Not Available" ?
                  Colors.red :
                  AppColors.lightCard,
                  elevation: 3,
                  margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  child: GestureDetector(
                    onTap: () {
                      context.goNamed(
                        'edit-product',
                        extra: product,
                      );
                    },
                    child: ListTile(
                      leading: product.imgUrl.isNotEmpty
                          ? ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(
                          product.imgUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return const Icon(Icons.broken_image, color: AppColors.primaryNavy);
                          },
                        ),
                      )
                          : const Icon(Icons.image_not_supported, color: AppColors.primaryNavy),
                      title: Text(product.productName, style: AppTextStyles.subheading(AppColors.lightText)),
                      subtitle: Text(
                        "${product.ProductCategory}\n\$${product.productPrice}",
                        style: AppTextStyles.caption(AppColors.lightSecondaryText),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      trailing: IconButton(
                        icon: Icon(Icons.delete,
                            color: product.ProductStatus == "Not Available" ?
                            AppColors.primaryNavy :
                            Colors.red,),
                        onPressed: () {
                          context.read<ProductManagementCubit>().deleteProduct(product.productID);
                        },
                      ),
                      
                    ),
                  )
                  ,
                );
              },
            );
          } else if (state is ProductManagementError) {
            return Center(
              child: Text("Error: ${state.message}", style: AppTextStyles.caption(Colors.red)),
            );
          }

          return Center(
            child: Text("Press refresh to load products", style: AppTextStyles.body(AppColors.lightSecondaryText)),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
         context.go('/add-product');
        },
        backgroundColor: AppColors.accentyellow,
        label: Row(
          children: [
            const Icon(Icons.add, color: AppColors.primaryNavy),
            Text("Add Product", style: AppTextStyles.button(AppColors.primaryNavy)),
          ],
        ),
      ),
    );
  }
}
