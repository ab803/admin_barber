import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../core/Models/offersModel.dart';
import '../../../core/Utilities/Styles.dart';
import '../../../core/Utilities/TextStyles.dart';
import '../ViewModel/offers_cubit.dart';

class OfferCard extends StatelessWidget {
  final OfferModel offer;

  const OfferCard({super.key, required this.offer});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 5,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Price badge
          Align(
            alignment: Alignment.topRight,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.accentyellow,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                "${offer.price} EGP",
                style: AppTextStyles.caption(Colors.white),
              ),
            ),
          ),
          const SizedBox(height: 8),

          // Title & description
          Text(
            offer.title,
            style: AppTextStyles.subheading(Colors.black),
          ),
          const SizedBox(height: 6),
          Text(
            offer.description,
            style: AppTextStyles.body(Colors.grey[700]!),
          ),
          const SizedBox(height: 12),

          // Actions
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton.icon(
                onPressed: () {
                  context.go('/edit-offer', extra: offer);
                },
                icon: const Icon(Icons.edit, color: AppColors.accentyellow),
                label: Text(
                  "Edit",
                  style: AppTextStyles.button(AppColors.accentyellow),
                ),
              ),
              const SizedBox(width: 8),
              TextButton.icon(
                onPressed: () {
                  context.read<OffersCubit>().deleteOffer(offer.id);
                },
                icon: const Icon(Icons.delete, color: Colors.red),
                label: Text(
                  "Delete",
                  style: AppTextStyles.button(Colors.red),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
