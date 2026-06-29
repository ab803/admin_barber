import 'package:equatable/equatable.dart';

abstract class EditProductState extends Equatable {
  @override
  List<Object?> get props => [];
}

class EditProductInitial extends EditProductState {}

class EditProductLoading extends EditProductState {}

class EditProductSuccess extends EditProductState {}

class EditProductFailure extends EditProductState {
  final String error;
  EditProductFailure(this.error);

  @override
  List<Object?> get props => [error];
}
