import 'package:adminbarber/core/Utilities/CustomTextField.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:adminbarber/core/Utilities/Styles.dart';
import 'package:adminbarber/core/Utilities/TextStyles.dart';
import 'Manager/add_product_cubit.dart';
import 'Manager/add_product_state.dart';

class AddProductView extends StatefulWidget {
  const AddProductView({super.key});

  @override
  State<AddProductView> createState() => _AddProductViewState();
}

class _AddProductViewState extends State<AddProductView> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _imageUrlController = TextEditingController();
  final TextEditingController _categoryController = TextEditingController();
  String selectedStatus = "Available";

  void _clearFields() {
    _nameController.clear();
    _priceController.clear();
    _descriptionController.clear();
    _imageUrlController.clear();
    _categoryController.clear();
    setState(() => selectedStatus = "Available");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightBackground,
      appBar: AppBar(
        backgroundColor: AppColors.lightBackground,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.primaryNavy),
          onPressed: () {
            if (GoRouter.of(context).canPop()) {
              context.pop();
            } else {
              context.go('/');
            }
          },
        ),
        centerTitle: true,
        title: Text("Add Product", style: AppTextStyles.heading(AppColors.primaryNavy)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: BlocConsumer<AddProductCubit, AddProductState>(
          listener: (context, state) {
            if (state is AddProductSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("✅ Product added successfully!")),
              );
              _clearFields();
              if (GoRouter.of(context).canPop()) {
                context.pop();
              } else {
                context.go('/');
              }
            } else if (state is AddProductFailure) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("❌ ${state.error}")),
              );
            }
          },
          builder: (context, state) {
            if (state is AddProductLoading) {
              return const Center(child: CircularProgressIndicator(color: AppColors.accentyellow));
            }

            return Form(
              key: _formKey,
              child: ListView(
                children: [
                  CustomTextField(controller: _nameController, label: "Product Name"),
                  const SizedBox(height: 20),
                  CustomTextField(
                    controller: _priceController,
                    label: "Price",
                    keyboardType: TextInputType.number,
                  ),
                  const SizedBox(height: 20),
                  CustomTextField(
                    controller: _descriptionController,
                    label: "Description",
                    maxLines: 3,
                  ),
                  const SizedBox(height: 20),
                  CustomTextField(controller: _imageUrlController, label: "Image URL"),
                  const SizedBox(height: 20),
                  CustomTextField(controller: _categoryController, label: "Category"),
                  const SizedBox(height: 20),
                  // Status Dropdown
                  DropdownButtonFormField<String>(
                    value: selectedStatus,
                    decoration: InputDecoration(
                      labelText: "Status",
                      filled: true,
                      fillColor: AppColors.lightCard,
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
                    ),
                    items: ["Available", "Not Available"].map((status) {
                      return DropdownMenuItem(value: status, child: Text(status));
                    }).toList(),
                    onChanged: (value) => setState(() => selectedStatus = value!),
                  ),
                  const SizedBox(height: 20),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.accentyellow,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          final price = double.tryParse(_priceController.text.trim()) ?? 0.0;
                          context.read<AddProductCubit>().addProduct(
                            name: _nameController.text.trim(),
                            price: price,
                            description: _descriptionController.text.trim(),
                            imgUrl: _imageUrlController.text.trim(),
                            Category: _categoryController.text.trim(),
                            status: selectedStatus,
                          );
                        }
                      },
                      child: Text("Add Product", style: AppTextStyles.button(AppColors.lightText)),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }


}
