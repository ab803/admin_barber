import 'package:adminbarber/Features/offers/offerRepo.dart';
import 'package:get_it/get_it.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../Features/BookingSchedule/Repo/bookingRepo.dart';
import '../../Features/Product/ProductView/Repos/productRepo.dart';
import '../../Features/Service/ServiceRepo.dart';
import '../../Features/Users/UserRepo.dart';
import '../Service/Firebase_Store/FireStoreForBooking.dart';
import '../Service/Firebase_Store/FireStoreForOffers.dart';
import '../Service/Firebase_Store/FireStoreForOrders.dart';
import '../Service/Firebase_Store/FireStoreForServices.dart';
import '../Service/Firebase_Store/FireStoreService.dart';

final sl = GetIt.instance;

void setupServiceLocator() {
  // Register FirebaseFirestore instance
  sl.registerLazySingleton<FirebaseFirestore>(() => FirebaseFirestore.instance);

  // Now FirestoreService can use it internally if needed
  sl.registerLazySingleton<FirestoreService>(() => FirestoreService());

  // Register FirestoreForBooking if needed
  sl.registerLazySingleton<FirestoreForBooking>(() => FirestoreForBooking());

  // ProductRepository depends on FirebaseFirestore, inject it here
  sl.registerLazySingleton<ProductRepository>(
        () => ProductRepository(firestore: sl()),
  );

  // FireStoreForOrdersService depends on FirebaseFirestore, inject it here
  sl.registerLazySingleton<FireStoreForOrdersService>(
        () => FireStoreForOrdersService(firestore: sl()),
  );

  // BookingRepository registration
  sl.registerLazySingleton<BookingRepository>(
        () => BookingRepository(sl<FirestoreForBooking>()),
  );
  // Register FireStoreForService
  sl.registerLazySingleton<FireStoreForService>(()=> FireStoreForService());
//  Service repository
  sl.registerLazySingleton<ServiceRepo>(()=> ServiceRepo(sl()));

// Register FireStoreForOffers
  sl.registerLazySingleton<FireStoreForOffers>(()=> FireStoreForOffers());

// Offers repository
  sl.registerLazySingleton<OffersRepo>(()=> OffersRepo());

  sl.registerLazySingleton<UserRepo>(() => UserRepo());


}
