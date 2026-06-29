import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:adminbarber/Features/Product/ProductView/ProductManagement/ProductManagementView.dart';
import 'package:adminbarber/Features/Product/ProductView/EditProductView/EditProductView.dart';
import '../../Features/BookingSchedule/BookingScheduleView.dart';
import '../../Features/Product/OrdersView/ordersView.dart';
import '../../Features/Product/ProductView/ProductManagement/Widgets/AddProductView/AddProductView.dart';
import '../../Features/Service/ServiceRepo.dart';
import '../../Features/Service/ServiceView.dart';
import '../../Features/Service/ViewModel/service_cubit.dart';
import '../../Features/Service/Widgets/AddService.dart';
import '../../Features/Service/Widgets/ServiceEdit.dart';
import '../../Features/Users/UsersView.dart';
import '../../Features/Users/ViewModel/users_cubit.dart';
import '../../Features/offers/offersView.dart';
import '../../Features/offers/widgets/AddOffers.dart';
import '../../Features/offers/widgets/EditOffer.dart';
import '../Models/OrderModel.dart';
import '../Models/ProductModel.dart';
import '../Models/ServiceModel.dart';
import '../Models/offersModel.dart';

final GoRouter router = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      name: 'product-management',
      builder: (context, state) => const ProductManagementView(),
    ),
    GoRoute(
      path: '/edit-product',
      name: 'edit-product',
      builder: (context, state) {
        final product = state.extra as ProductModel;
        return EditProductView(product: product);
      },
    ),
    GoRoute(
      path: '/orders',
      name: 'orders',
      builder: (context, state) =>  OrdersView(),
    ),
    GoRoute(
      path: '/booking-schedule',
      name: 'booking-schedule',
      builder: (context, state) =>  BookingScheduleView(),
    ),
    GoRoute(
      path: '/offers',
      name: 'offers',
      builder: (context, state) =>  OffersView(),
    ),

    GoRoute(
      path: '/add-product',
      name: 'add-product',
      builder: (context, state) =>  AddProductView(),
    ),

    GoRoute(
      path: '/services',
      name: 'services',
      builder: (context, state) {
        return ServiceView(serviceRepo: GetIt.I<ServiceRepo>()); // 👈 new instance
      },
    ),
GoRoute(
path: '/add-service',
name: 'add-service',
builder: (context, state) {
// 👇 Reuse the cubit provided in /services
return BlocProvider.value(
value: BlocProvider.of<ServiceCubit>(context),
child: const AddServiceView(),
);
},
),
    GoRoute(
      path: '/editService',
      builder: (context, state) {
        final service = state.extra as ServiceModel;
        return ServiceEditView(service: service);
      },
    ),
    GoRoute(
        path: '/AddOffer',
        builder: (context, state) => const AddOffersView(),
    ),
    GoRoute(
      path: '/edit-offer',
      builder: (context, state) {
        final offer = state.extra as OfferModel;
        return EditOfferView(offer: offer);
      },
    ),


    GoRoute(
      path: '/users',
      builder: (context, state) => const UserView(),
    ),
  ],
);
