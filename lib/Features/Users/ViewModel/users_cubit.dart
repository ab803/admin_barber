import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/Models/UserModel.dart';
import '../UserRepo.dart';
import 'users_state.dart';

class UserCubit extends Cubit<UserState> {
  final UserRepo userRepo;

  UserCubit(this.userRepo) : super(UserInitial());

  Future<void> getUser(String userId) async {
    emit(UserLoading());
    try {
      final user = await userRepo.getUser(userId);
      if (user != null) {
        emit(UserLoaded(user));
      } else {
        emit(UserError('User not found'));
      }
    } catch (e) {
      emit(UserError(e.toString()));
    }
  }
  void refreshUsers() {
    emit(UserLoading());
    userRepo.streamUsers().listen(
          (users) => emit(UserLoaded(users as UserModel)),
      onError: (error) => emit(UserError(error.toString())),
    );
  }


  Stream<List<UserModel>> streamUsers() {
    try {
      return userRepo.streamUsers();
    } catch (e) {
      emit(UserError(e.toString()));
      return const Stream.empty();
    }
  }

  Future<void> addUser(UserModel user) async {
    emit(UserLoading());
    try {
      await userRepo.addUser(user);
      emit(UserInitial());
    } catch (e) {
      emit(UserError(e.toString()));
    }
  }

  Future<void> updateUser(UserModel user) async {
    emit(UserLoading());
    try {
      await userRepo.updateUser(user);
      emit(UserInitial());
    } catch (e) {
      emit(UserError(e.toString()));
    }
  }

  Future<void> deleteUser(String userId) async {
    emit(UserLoading());
    try {
      await userRepo.deleteUser(userId);
      emit(UserInitial());
    } catch (e) {
      emit(UserError(e.toString()));
    }
  }
}