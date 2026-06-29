import 'package:adminbarber/Features/offers/widgets/offerCardr.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../core/Utilities/Styles.dart';
import '../../core/Utilities/TextStyles.dart';
import '../Drawer.dart';
import 'ViewModel/offers_cubit.dart';
import 'ViewModel/offers_state.dart';
import 'offerRepo.dart';

class OffersView extends StatelessWidget {
  const OffersView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => OffersCubit(OffersRepo())..fetchOffers(),
      child: Scaffold(
        backgroundColor: AppColors.lightBackground,
        appBar: AppBar(
          title: Text(
            "Manage Offers",
            style: AppTextStyles.heading(AppColors.primaryNavy),
          ),
          centerTitle: true,
          backgroundColor: AppColors.lightBackground,
          elevation: 0,
          leading: Builder(
            builder: (context) => IconButton(
              icon: const Icon(Icons.menu, color: AppColors.primaryNavy),
              onPressed: () {
                Scaffold.of(context).openDrawer();
              },
            ),
          ),
        ),
        drawer: const AdminDrawer(),
        floatingActionButton: FloatingActionButton.extended(
          backgroundColor: AppColors.accentyellow,
          onPressed: () {
                context.go('/AddOffer');
          },
          icon: const Icon(Icons.add, color: AppColors.primaryNavy),
          label: Text(
            "Add new offer",
            style: AppTextStyles.button(AppColors.primaryNavy),
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: BlocBuilder<OffersCubit, OffersState>(
            builder: (context, state) {
              if (state is OffersLoading) {
                return const Center(child: CircularProgressIndicator( color: AppColors.accentyellow,));
              } else if (state is OffersLoaded) {
                final offers = state.offers;
                if (offers.isEmpty) {
                  return const Center(child: Text("No offers found"));
                }

                return ListView.separated(
                  itemCount: offers.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 16),
                  itemBuilder: (context, index) {
                    final offer = offers[index];
                    return OfferCard(offer: offer);
                  },
                );
              } else if (state is OffersError) {
                return Center(child: Text(state.message));
              }
              return const SizedBox();
            },
          ),
        ),
      ),
    );
  }


}
