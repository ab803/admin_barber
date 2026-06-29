import 'package:equatable/equatable.dart';
import '../../../core/Models/offersModel.dart';


abstract class OffersState extends Equatable {
  @override
  List<Object?> get props => [];
}

class OffersInitial extends OffersState {}

class OffersLoading extends OffersState {}

class OffersLoaded extends OffersState {
  final List<OfferModel> offers;
  OffersLoaded(this.offers);

  @override
  List<Object?> get props => [offers];
}

class OffersError extends OffersState {
  final String message;
  OffersError(this.message);

  @override
  List<Object?> get props => [message];
}
