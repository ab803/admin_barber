import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';
import '../../../core/Models/OrderModel.dart';
import '../../../core/Utilities/Styles.dart';
import '../../../core/Utilities/TextStyles.dart';
import 'Manager/order_cubit.dart';
import 'Manager/order_state.dart';
import 'orderRepo.dart';

class OrderDetailsScreen extends StatelessWidget {
  final OrderModel order;

  const OrderDetailsScreen({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<OrderCubit>(
      create: (_) => OrderCubit(OrderRepository()),
      child: OrderDetailsView(order: order),
    );
  }
}

class OrderDetailsView extends StatelessWidget {
  final OrderModel order;

  const OrderDetailsView({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightBackground,
      appBar: AppBar(
        backgroundColor: AppColors.lightBackground,
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: AppColors.primaryNavy),
          onPressed: () => context.pop(),
        ),
        title: Text(
          "Order ${order.orderNumber}",
          style: AppTextStyles.heading(AppColors.primaryNavy),
        ),
      ),
      body: BlocConsumer<OrderCubit, OrderState>(
        listener: (context, state) {
          // ✅ Handle status update
          if (state is OrderStatusUpdated) {
            Fluttertoast.showToast(
              backgroundColor: Colors.green,
              textColor: AppColors.primaryNavy,
              msg: "Order marked as completed ✅",
              toastLength: Toast.LENGTH_SHORT,
              gravity: ToastGravity.TOP,
              timeInSecForIosWeb: 1,
            );
            context.pop();
          }

          // ✅ Handle delete success
          else if (state is OrderLoaded) {
            Fluttertoast.showToast(
              backgroundColor: Colors.green,
              textColor: AppColors.primaryNavy,
              msg: "Order canceled successfully ❌",
              toastLength: Toast.LENGTH_SHORT,
              gravity: ToastGravity.TOP,
              timeInSecForIosWeb: 1,
            );
            context.pop();
          }

          // ✅ Handle errors
          else if (state is OrderError) {
            Fluttertoast.showToast(
              backgroundColor: Colors.red,
              textColor: AppColors.primaryNavy,
              msg: "Error: ${state.message}",
              toastLength: Toast.LENGTH_SHORT,
              gravity: ToastGravity.TOP,
              timeInSecForIosWeb: 1,
            );
          }
        },
        builder: (context, state) {
          if (state is OrderLoading) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.accentyellow),
            );
          }

          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Order ID: ${order.orderID}",
                    style: AppTextStyles.body(AppColors.primaryNavy)),
                const SizedBox(height: 8),
                Text("Status: ${order.status}",
                    style: AppTextStyles.body(AppColors.primaryNavy)),
                const SizedBox(height: 8),
                Text("Total Price: \$${order.totalPrice}",
                    style: AppTextStyles.body(AppColors.primaryNavy)),
                const SizedBox(height: 8),
                Text("Date: ${order.orderDate}",
                    style: AppTextStyles.body(AppColors.primaryNavy)),
                const SizedBox(height: 16),
                Text("Items:",
                    style: AppTextStyles.subheading(AppColors.primaryNavy)),
                const SizedBox(height: 10),
                Expanded(
                  child: ListView.builder(
                    itemCount: order.items.length,
                    itemBuilder: (context, index) {
                      final item = order.items[index];
                      return Card(
                        color: AppColors.lightBackground,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        child: ListTile(
                          leading: Image.network(
                            item.product.imgUrl,
                            width: 50,
                            height: 50,
                            fit: BoxFit.cover,
                          ),
                          title: Text(
                            item.product.productName,
                            style: AppTextStyles.body(AppColors.accentyellow),
                          ),
                          subtitle: Text("Qty: ${item.quantity}"),
                          trailing: Text("\$${item.product.productPrice}",
                              style:
                              AppTextStyles.body(AppColors.primaryNavy)),
                        ),
                      );
                    },
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red),
                      onPressed: () {
                        context.read<OrderCubit>().deleteOrder(order.orderID);
                      },
                      icon: const Icon(Icons.cancel,
                          color: AppColors.primaryNavy),
                      label: Text("Cancel",
                          style: AppTextStyles.button(AppColors.primaryNavy)),
                    ),
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.accentyellow),
                      onPressed: () {
                        context
                            .read<OrderCubit>()
                            .updateOrderStatus(order.orderID, "completed");
                      },
                      icon: const Icon(Icons.check_circle, color: Colors.green),
                      label: Text("Complete",
                          style: AppTextStyles.button(AppColors.primaryNavy)),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
