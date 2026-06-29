import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../core/Models/offersModel.dart';
import '../../../core/Utilities/CustomTextField.dart';
import '../../../core/Utilities/Styles.dart';
import '../../../core/Utilities/TextStyles.dart';
import '../../../core/Utilities/get_it.dart';
import '../ViewModel/offers_cubit.dart';
import '../ViewModel/offers_state.dart';
import '../offerRepo.dart';

class AddOffersView extends StatefulWidget {
  const AddOffersView({super.key});

  @override
  State<AddOffersView> createState() => _AddOffersViewState();
}

class _AddOffersViewState extends State<AddOffersView> {
  final _formKey = GlobalKey<FormState>();

  final _titleController = TextEditingController();
  final _descController = TextEditingController();
  final _priceController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  void _showSnack(BuildContext context, String message, {bool error = false}) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: error ? Colors.red : Colors.green,
        ),
      );
      if (!error) context.go('/offers');
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => OffersCubit(sl<OffersRepo>()),
      child: Scaffold(
        backgroundColor: AppColors.lightBackground,
        appBar: AppBar(
          backgroundColor: AppColors.lightBackground,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: AppColors.primaryNavy),
            onPressed: () => context.go('/offers'),
          ),
          centerTitle: true,
          title: Text(
            "Add Offer",
            style: AppTextStyles.heading(AppColors.primaryNavy),
          ),
        ),
        body: BlocConsumer<OffersCubit, OffersState>(
          listener: (context, state) {
            if (state is OffersLoaded) {
              _showSnack(context, "✅ Offer added successfully!");
            } else if (state is OffersError) {
              _showSnack(context, "❌ ${state.message}", error: true);
            }
          },
          builder: (context, state) {
            if (state is OffersLoading) {
              return const Center(
                child: CircularProgressIndicator(color: AppColors.accentyellow),
              );
            }

            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    CustomTextField(
                      controller: _titleController,
                      label: "Offer Title",
                    ),
                    const SizedBox(height: 20),
                    CustomTextField(
                      controller: _descController,
                      label: "Description",
                      maxLines: 3,
                    ),
                    const SizedBox(height: 20),
                    CustomTextField(
                      controller: _priceController,
                      label: "Total Price",
                      keyboardType: TextInputType.number,
                    ),
                    const SizedBox(height: 40),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.accentyellow,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          final offer = OfferModel(
                            id: '',
                            title: _titleController.text.trim(),
                            description: _descController.text.trim(),
                            price:
                            double.tryParse(_priceController.text.trim()) ??
                                0,
                          );
                          context.read<OffersCubit>().addOffer(offer);
                          context.go('/offers');
                        }
                      },
                      child: Text(
                        "Save Offer",
                        style: AppTextStyles.body(AppColors.lightCard),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
