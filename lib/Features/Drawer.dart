import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../core/Utilities/Styles.dart';
import '../core/Utilities/TextStyles.dart';
import '../core/Utilities/get_it.dart';
import 'Service/ServiceRepo.dart';
import 'Service/ServiceView.dart';
import 'Users/UserRepo.dart';
import 'Users/UsersView.dart';
import 'Users/ViewModel/users_cubit.dart';

class AdminDrawer extends StatelessWidget {
  const AdminDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.lightBackground,
      child: SafeArea(
        child: Column(
          children: [
            // Optional Admin Info
              Container(
                  width: 150,
                  height: 150,
                  child: Image.asset("assets/images/Logo.png")),

            // Drawer Items
            ListTile(
              leading: const Icon(Icons.person,color: AppColors.accentyellow,),
              title:  Text("Users",style: AppTextStyles.button(AppColors.primaryNavy)),
              onTap: () {
                context.go('/users');

              },
            ),


            ListTile(
              leading: const Icon(Icons.inventory,color: AppColors.accentyellow,),
              title:  Text("Product Management",style: AppTextStyles.button(AppColors.primaryNavy)),
              onTap: () {
                context.go('/'); // or context.goNamed('product-management');
              },
            ),
            ListTile(
              leading: const Icon(Icons.cut,color: AppColors.accentyellow,),
              title:  Text("Service Management",style: AppTextStyles.button(AppColors.primaryNavy)),
              onTap: () {
                context.go('/services');
              },
            ),
        ListTile(
          leading:  Image.asset("assets/images/orders.png",width: 30,height: 30,color: AppColors.accentyellow,),
          title:  Text("Orders", style: AppTextStyles.button(AppColors.primaryNavy),),
          onTap: () {
            context.go('/orders');
          },
        ),
            ListTile(
              leading: const Icon(Icons.calendar_month,color: AppColors.accentyellow,),
              title:  Text("Booking Schedule", style: AppTextStyles.button(AppColors.primaryNavy),),
              onTap: () {
                context.go('/booking-schedule');
              },
            ),
            ListTile(
              leading: const Icon(Icons.local_offer,color: AppColors.accentyellow,),
              title:  Text("Offers",style: AppTextStyles.button(AppColors.primaryNavy)),
              onTap: () {
                context.go('/offers');
              },
            ),



            const Spacer(),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text("Logout", style: TextStyle(color: Colors.red)),
              onTap: () {
                // Handle logout
              },
            ),
          ],
        ),
      ),
    );
  }
}
