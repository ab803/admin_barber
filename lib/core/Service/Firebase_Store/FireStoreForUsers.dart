import 'package:cloud_firestore/cloud_firestore.dart';
import '../../Models/UserModel.dart';


class FireStoreServiceForUsers {
  final CollectionReference usersCollection =
  FirebaseFirestore.instance.collection('users');

  Future<void> addUser(UserModel user) async {
    await usersCollection.doc(user.uid).set(user.toMap());
  }

  Future<UserModel?> getUser(String userId) async {
    final doc = await usersCollection.doc(userId).get();
    if (doc.exists && doc.data() != null) {
      return UserModel.fromMap(doc.id, doc.data() as Map<String, dynamic>);
    }
    return null;
  }
  Stream<List<UserModel>> streamUsers() {
    return usersCollection.snapshots().map((snapshot) {
      return snapshot.docs
          .map((doc) => UserModel.fromMap(doc.id, doc.data() as Map<String, dynamic>))
          .toList();
    });
  }

  Future<void> updateUser(UserModel user) async {
    await usersCollection.doc(user.uid).update(user.toMap());
  }

  Future<void> deleteUser(String userId) async {
    await usersCollection.doc(userId).delete();
  }
}