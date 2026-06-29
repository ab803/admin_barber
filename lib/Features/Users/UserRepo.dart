import '../../core/Models/UserModel.dart';
import '../../core/Service/Firebase_Store/FireStoreForUsers.dart';


class UserRepo {
  final FireStoreServiceForUsers _fireStoreService = FireStoreServiceForUsers();

  Future<void> addUser(UserModel user) {
    return _fireStoreService.addUser(user);
  }

  Future<UserModel?> getUser(String userId) {
    return _fireStoreService.getUser(userId);
  }
  Stream<List<UserModel>> streamUsers() {
    return _fireStoreService.streamUsers();
  }

  Future<void> updateUser(UserModel user) {
    return _fireStoreService.updateUser(user);
  }

  Future<void> deleteUser(String userId) {
    return _fireStoreService.deleteUser(userId);
  }
}