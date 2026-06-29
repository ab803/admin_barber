import 'package:flutter/material.dart';
import '../../core/Models/BookingModel.dart';
import '../../core/Utilities/Styles.dart';
import '../../core/Utilities/TextStyles.dart';

class BookingCard extends StatelessWidget {
  final BookingModel booking;
  final VoidCallback? onTap;

  const BookingCard({
    super.key,
    required this.booking,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final formattedDate = booking.date != null
        ? "${booking.date!.day}/${booking.date!.month}/${booking.date!.year}"
        : "N/A";

    final formattedTime = booking.timeSlot != null
        ? "${booking.timeSlot?.hour}:${booking.timeSlot?.minute}"
        : "N/A";

    return Card(
      color: isDark ? AppColors.darkCard : Colors.white,
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: isDark ? AppColors.darkSecondaryText : AppColors.accentyellow,
          width: 1,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Booking number
              Text(
                "Booking ${booking.bookingNumber}",
                style: AppTextStyles.subheading(
                    isDark ? AppColors.accentyellow : AppColors.primaryNavy),
              ),
              const SizedBox(height: 8),

              // Date & Time
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildInfoItem("Date", formattedDate, isDark),
                  _buildInfoItem("Time", formattedTime, isDark),
                ],
              ),
              const SizedBox(height: 8),

              // Price
              _buildInfoItem("Total Price",
                  "${booking.totalPrice.toStringAsFixed(2)}", isDark),

              const SizedBox(height: 8),

              // Services preview
              if (booking.services.isNotEmpty)
                Text(
                  "Services: ${booking.services.take(2).join(", ")}",
                  style: AppTextStyles.body(
                      isDark ? AppColors.darkText : AppColors.lightText),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoItem(String label, String value, bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyles.body(
              isDark ? AppColors.accentyellow : AppColors.primaryNavy),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: AppTextStyles.body(
              isDark ? AppColors.darkText : AppColors.lightText),
        ),
      ],
    );
  }
}
