import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/Models/offersModel.dart';
import '../offerRepo.dart';
import 'offers_state.dart';


class OffersCubit extends Cubit<OffersState> {
  final OffersRepo _offersRepo;
  OffersCubit(this._offersRepo) : super(OffersInitial());

  /// ✅ Fetch offers (listen to stream)
  void fetchOffers() {
    emit(OffersLoading());
    try {
      _offersRepo.getOffers().listen((offers) {
        emit(OffersLoaded(offers));
      }, onError: (e) {
        emit(OffersError("❌ Failed to load offers: $e"));
      });
    } catch (e) {
      emit(OffersError("❌ Error: $e"));
    }
  }

  /// ✅ Add new offer
  Future<void> addOffer(OfferModel offer) async {
    try {
      await _offersRepo.addOffer(offer);
    } catch (e) {
      emit(OffersError("❌ Failed to add offer: $e"));
    }
  }

  /// ✅ Update offer
  Future<void> updateOffer(String id, OfferModel offer) async {
    try {
      await _offersRepo.updateOffer(id, offer);
    } catch (e) {
      emit(OffersError("❌ Failed to update offer: $e"));
    }
  }

  /// ✅ Delete offer
  Future<void> deleteOffer(String id) async {
    try {
      await _offersRepo.deleteOffer(id);
    } catch (e) {
      emit(OffersError("❌ Failed to delete offer: $e"));
    }
  }
}
