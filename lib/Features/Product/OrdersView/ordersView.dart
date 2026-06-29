import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../core/Utilities/Styles.dart';
import '../../../core/Utilities/TextStyles.dart';
import '../../Drawer.dart';
import 'Manager/order_cubit.dart';
import 'Manager/order_state.dart';
import 'orderDetials.dart';
import 'orderRepo.dart';


class OrdersView extends StatefulWidget {
  OrdersView({super.key});

  @override
  State<OrdersView> createState() => _OrdersViewState();
}

class _OrdersViewState extends State<OrdersView> {
  late OrderCubit orderCubit;

  @override
  void initState() {
    super.initState();
    orderCubit = OrderCubit(OrderRepository());
    orderCubit.loadOrders();
  }

  Color _statusColor(String status) {
    switch (status) {
      case "completed":
        return Colors.green;
      case "pending":
        return Colors.orange;
      case "cancelled":
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => orderCubit,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: AppColors.lightBackground,
          title: Text(
            "My Orders",
            style: AppTextStyles.heading(AppColors.primaryNavy),
          ),
          centerTitle: true,
          leading: Builder(
            builder: (context) => IconButton(
              icon: Icon(Icons.menu, color: AppColors.primaryNavy),
              onPressed: () {
                Scaffold.of(context).openDrawer();
              },
            ),
          ),
          actions: [
            IconButton(
              icon: Icon(Icons.refresh, color: AppColors.primaryNavy),
              onPressed: () => orderCubit.loadOrders(),
            ),
          ],
        ),
        drawer: const AdminDrawer(),
        body: Padding(
          padding: EdgeInsets.all(16),
          child: BlocBuilder<OrderCubit, OrderState>(
            builder: (context, state) {
              if (state is OrderLoading) {
                return Center(child: CircularProgressIndicator(color: AppColors.accentyellow,));
              } else if (state is OrderError) {
                return Center(child: Text(state.message, style: TextStyle(color: Colors.red)));
              } else if (state is OrderLoaded) {
                final orders = state.orders;
                if (orders.isEmpty) {
                  return Center(child: Text('No orders found.'));
                }
                return ListView.separated(
                  itemCount: orders.length,
                  separatorBuilder: (_, __) => SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final order = orders[index];
                    return GestureDetector(
                      onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => (OrderDetailsScreen(order: order))),
                      );
                      },
                      child: Container(
                        padding: EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 4,
                              offset: Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Order ${order.orderNumber}",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  order.orderDate,
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 8),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Icon(Icons.circle,
                                        color: _statusColor(order.status), size: 12),
                                    SizedBox(width: 6),
                                    Text(
                                      order.status,
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                        color: _statusColor(order.status),
                                      ),
                                    ),
                                  ],
                                ),
                                Text(
                                  "\$${order.totalPrice.toStringAsFixed(2)}",
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              }
              return SizedBox.shrink();
            },
          ),
        ),
        backgroundColor: Colors.grey[100],
      ),
    );
  }
}