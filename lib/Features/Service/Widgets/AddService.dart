import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../core/Models/ServiceModel.dart';
import '../../../core/Utilities/CustomTextField.dart';
import '../../../core/Utilities/Styles.dart';
import '../../../core/Utilities/TextStyles.dart';
import '../ViewModel/service_cubit.dart';

class AddServiceView extends StatefulWidget {
  const AddServiceView({super.key});

  @override
  State<AddServiceView> createState() => _AddServiceViewState();
}

class _AddServiceViewState extends State<AddServiceView> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightBackground,
      appBar: AppBar(
        centerTitle: true,
        title: const Text("Add Service"),
        backgroundColor: AppColors.lightBackground,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              /// Service Name
              CustomTextField(controller: _nameController, label: "Service Name"),
              const SizedBox(height: 16),
              /// Service Description
              CustomTextField(
                maxLines: 3,
                controller: _descriptionController,
                label: "Service Description",
              ),
              const SizedBox(height: 16),
              /// Price
              CustomTextField(
                controller: _priceController,
                label: "Price",
                keyboardType: TextInputType.number,
              ),
              const Spacer(),
              /// Save & Cancel buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.accentyellow,
                      foregroundColor: AppColors.primaryNavy,
                      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        final name = _nameController.text.trim();
                        final description = _descriptionController.text.trim();
                        final price = double.tryParse(_priceController.text) ?? 0;

                        final newService = ServiceModel(
                          name: name,
                          description: description,
                          price: price,
                          id: '',
                        );

                        /// 🔥 Call Cubit
                        context.read<ServiceCubit>().addService(newService);

                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Service Added Successfully")),
                        );
                        context.go("/services");
                      }
                    },
                    child: const Text("Save"),
                  ),
                  const SizedBox(width: 25),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.accentyellow,
                      foregroundColor: AppColors.primaryNavy,
                      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      context.go("/services");
                    },
                    child: const Text("Cancel"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Reusable input field

}
