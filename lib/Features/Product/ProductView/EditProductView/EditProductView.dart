import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../../core/Models/ProductModel.dart';
import '../../../../core/Utilities/CustomTextField.dart';
import '../../../../core/Utilities/Styles.dart';
import 'Manager/edit_product_cubit.dart';
import 'Manager/edit_product_state.dart';

class EditProductView extends StatefulWidget {
  final ProductModel product;

  const EditProductView({super.key, required this.product});

  @override
  State<EditProductView> createState() => _EditProductViewState();
}

class _EditProductViewState extends State<EditProductView> {
  late TextEditingController nameController;
  late TextEditingController priceController;
  late TextEditingController descriptionController;
  late TextEditingController imgurlController;
  late TextEditingController categoryController;

  String selectedStatus = "Available";
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.product.productName);
    priceController = TextEditingController(text: widget.product.productPrice.toString());
    descriptionController = TextEditingController(text: widget.product.productDescription);
    imgurlController = TextEditingController(text: widget.product.imgUrl);
    categoryController = TextEditingController(text: widget.product.ProductCategory);
    selectedStatus = widget.product.ProductStatus == "Not Available"
        ? "Not Available"
        : "Available";
  }

  @override
  void dispose() {
    nameController.dispose();
    priceController.dispose();
    descriptionController.dispose();
    imgurlController.dispose();
    categoryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => EditProductCubit(
        productsCollection: FirebaseFirestore.instance.collection('products'),
      ),
      child: Scaffold(
        backgroundColor: AppColors.lightBackground,
        appBar: AppBar(
          title: const Text("Edit Product"),
          centerTitle: true,
          backgroundColor: AppColors.lightBackground,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: AppColors.primaryNavy),
            onPressed: () => context.go('/'),
          ),
        ),
        body: BlocConsumer<EditProductCubit, EditProductState>(
          listener: (context, state) {
            if (state is EditProductSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Product updated successfully!')),
              );
              context.go('/products');
            } else if (state is EditProductFailure) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Error: ${state.error}')),
              );
            }
          },
          builder: (context, state) {
            return Form(
              key: _formKey,
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  CustomTextField(controller: nameController, label: "Product Name"),
                  const SizedBox(height: 16),
                  CustomTextField(
                    controller: priceController,
                    label: "Product Price",
                    keyboardType: TextInputType.number,
                  ),
                  const SizedBox(height: 16),
                  CustomTextField(
                    controller: descriptionController,
                    label: "Product Description",
                    maxLines: 3,
                  ),
                  const SizedBox(height: 16),
                  CustomTextField(controller: imgurlController, label: "Image URL"),
                  const SizedBox(height: 16),
                  CustomTextField(controller: categoryController, label: "Category"),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    value: selectedStatus,
                    decoration: InputDecoration(
                      labelText: "Status",
                      filled: true,
                      fillColor: AppColors.lightCard,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    items: ["Available", "Not Available"].map((status) {
                      return DropdownMenuItem(value: status, child: Text(status));
                    }).toList(),
                    onChanged: (value) => setState(() => selectedStatus = value!),
                  ),
                  const SizedBox(height: 32),

                  /// Action buttons
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.accentyellow,
                          ),
                          onPressed: () => context.go('/'),
                          child: const Text(
                            "Cancel",
                            style: TextStyle(color: AppColors.primaryNavy),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.accentyellow,
                          ),
                          onPressed: state is EditProductLoading
                              ? null
                              : () {
                            if (_formKey.currentState!.validate()) {
                              final price = double.tryParse(priceController.text.trim());
                              if (price == null) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text("Invalid price")),
                                );
                                return;
                              }

                              final updatedProduct = ProductModel(
                                productID: widget.product.productID,
                                productName: nameController.text.trim(),
                                productPrice: price,
                                productDescription: descriptionController.text.trim(),
                                imgUrl: imgurlController.text.trim(),
                                ProductCategory: categoryController.text.trim(),
                                ProductStatus: selectedStatus,
                              );

                              context.read<EditProductCubit>().updateProduct(updatedProduct);
                              context.go('/');
                            }
                          },
                          child: state is EditProductLoading
                              ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              color: AppColors.primaryNavy,
                            ),
                          )
                              : const Text(
                            "Save",
                            style: TextStyle(color: AppColors.primaryNavy),
                          ),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
