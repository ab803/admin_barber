import 'package:flutter/material.dart';
import '../../core/Models/BookingModel.dart';
import '../../core/Utilities/Styles.dart';
import '../../core/Utilities/TextStyles.dart';

class BookingDetailsView extends StatelessWidget {
  final BookingModel booking;

  const BookingDetailsView({super.key, required this.booking});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final formattedDate = booking.date != null
        ? "${booking.date!.day}/${booking.date!.month}/${booking.date!.year}"
        : "N/A";
    final formattedTime = booking.timeSlot != null
        ? booking.timeSlot!.format(context)
        : "N/A";

    return Scaffold(
      backgroundColor:
      isDark ? AppColors.darkBackground : AppColors.lightBackground,
      appBar: AppBar(
        title: Text(
          "Booking Details",
          style: AppTextStyles.heading(
              isDark ? AppColors.darkText : AppColors.primaryNavy),
        ),
        backgroundColor:
        isDark ? AppColors.darkBackground : AppColors.lightBackground,
        elevation: 0,
        iconTheme: IconThemeData(
            color: isDark ? AppColors.accentyellow : AppColors.primaryNavy),
        centerTitle: true,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_ios),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkCard : Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isDark ? AppColors.darkSecondaryText : AppColors.accentyellow,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Booking ${booking.bookingNumber}",
                style: AppTextStyles.subheading(
                    isDark ? AppColors.accentyellow : AppColors.primaryNavy),
              ),
              const SizedBox(height: 12),

              _buildDetailRow("Total Price:",
                  "${booking.totalPrice.toStringAsFixed(2)}", isDark),
              _buildDetailRow("Date:", formattedDate, isDark),
              _buildDetailRow("Time:", formattedTime, isDark),

              const SizedBox(height: 16),
              Text(
                "Services",
                style: AppTextStyles.subheading(
                    isDark ? AppColors.accentyellow : AppColors.primaryNavy),
              ),
              const SizedBox(height: 8),
              ...booking.services.map(
                    (service) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Text(
                    "• $service",
                    style: AppTextStyles.body(
                        isDark ? AppColors.darkText : AppColors.lightText),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value, bool isDark) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Text(
              label,
              style: AppTextStyles.body(
                  isDark ? AppColors.accentyellow : AppColors.primaryNavy),
            ),
          ),
          Expanded(
            flex: 5,
            child: Text(
              value,
              style: AppTextStyles.body(
                  isDark ? AppColors.darkText : AppColors.lightText),
            ),
          ),
        ],
      ),
    );
  }
}
