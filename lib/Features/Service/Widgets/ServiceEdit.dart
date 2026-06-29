import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../core/Models/ServiceModel.dart';
import '../../../core/Utilities/CustomTextField.dart';
import '../../../core/Utilities/Styles.dart';
import '../../../core/Utilities/TextStyles.dart';
import '../ViewModel/service_cubit.dart';

class ServiceEditView extends StatefulWidget {
  final ServiceModel service;

  const ServiceEditView({super.key, required this.service});

  @override
  State<ServiceEditView> createState() => _ServiceEditViewState();
}

class _ServiceEditViewState extends State<ServiceEditView> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _descriptionController;
  late TextEditingController _priceController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.service.name);
    _descriptionController = TextEditingController(text: widget.service.description);
    _priceController = TextEditingController(text: widget.service.price.toString());
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightBackground,
      appBar: AppBar(
        centerTitle: true,
        title: const Text("Edit Service"),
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
                        final updatedService = ServiceModel(
                          id: widget.service.id, // keep same id
                          name: _nameController.text.trim(),
                          description: _descriptionController.text.trim(),
                          price: double.tryParse(_priceController.text) ?? 0,
                        );

                        /// 🔥 Call Cubit update
                        context.read<ServiceCubit>().updateService(updatedService);

                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Service Updated Successfully")),
                        );
                        context.pop();
                      }
                    },
                    child: const Text("Update"),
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
                      context.pop();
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


}
