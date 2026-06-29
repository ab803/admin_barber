import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/Utilities/Styles.dart';
import '../../core/Utilities/TextStyles.dart';
import '../Drawer.dart';
import 'ViewModel/booking_cubit.dart';
import 'ViewModel/booking_state.dart';

import 'bookingCard.dart';
import 'bookingDetials.dart';


class BookingScheduleView extends StatelessWidget {
  const BookingScheduleView({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor:
      isDark ? AppColors.darkBackground : AppColors.lightBackground,
      appBar: AppBar(
        title: Text(
          "booking schedule",
          style: AppTextStyles.heading(
              isDark ? AppColors.darkText : AppColors.primaryNavy),
        ),
        backgroundColor:
        isDark ? AppColors.darkBackground : AppColors.lightBackground,
        elevation: 0,
        iconTheme: IconThemeData(
          color: isDark ? AppColors.accentyellow : AppColors.primaryNavy,
        ),
        centerTitle: true,
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(
              Icons.refresh,
              color: isDark ? AppColors.accentyellow : AppColors.primaryNavy,
            ),
            onPressed: () {
              context.read<BookingCubit>().fetchBookings();
            },
          ),
        ],
      ),
      drawer: const AdminDrawer(),
      body: BlocBuilder<BookingCubit, BookingState>(
        builder: (context, state) {
          if (state is BookingLoading) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.accentyellow),
            );
          } else if (state is BookingLoaded) {
            final bookings = state.bookings;
            if (bookings.isEmpty) {
              return Center(
                child: Text(
                  "noBookings",
                  style: AppTextStyles.body(
                    isDark ? AppColors.darkSecondaryText : AppColors.lightText,
                  ),
                ),
              );
            }
            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: bookings.length,
              itemBuilder: (context, index) {
                final booking = bookings[index];
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            BookingDetailsView(booking: booking),
                      ),
                    );
                  },
                  child: BookingCard(booking: booking),
                );
              },
            );
          } else if (state is BookingError) {
            return Center(
              child: Text(
                "error ${state.message}",
                style: AppTextStyles.body(Colors.red),
              ),
            );
          }
          return const SizedBox();
        },
      ),
    );
  }
}

