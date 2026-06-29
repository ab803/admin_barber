import 'package:adminbarber/Features/Service/ViewModel/service_cubit.dart';
import 'package:adminbarber/Features/Service/Widgets/AddService.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_core/firebase_core.dart';
import 'Features/BookingSchedule/Repo/bookingRepo.dart';
import 'Features/BookingSchedule/ViewModel/booking_cubit.dart';
import 'Features/Product/ProductView/ProductManagement/Manager/product_management_cubit.dart';
import 'Features/Product/ProductView/ProductManagement/Widgets/AddProductView/Manager/add_product_cubit.dart';
import 'Features/Product/ProductView/Repos/productRepo.dart';
import 'Features/Users/ViewModel/users_cubit.dart';
import 'core/Utilities/get_it.dart';
import 'core/Utilities/App_routre.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  setupServiceLocator();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => ProductManagementCubit()..fetchProducts(),
        ),
        BlocProvider(
          create: (_) => AddProductCubit(
            productRepository: sl<ProductRepository>(),  // inject repository here
          ),
        ),
        BlocProvider(
          create: (_) => ServiceCubit(sl())..loadServices(),
        ),

        BlocProvider<BookingCubit>(
          create: (context) => BookingCubit(sl<BookingRepository>())..fetchBookings(),
        ),
        
        BlocProvider(create: (context) => UserCubit(sl())..streamUsers())
      ],
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        routerConfig: router,
      ),
    );
  }
}
