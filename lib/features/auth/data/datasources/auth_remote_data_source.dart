import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import '../models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> login(String email, String password);
  Future<UserModel> signup(String email, String password, String name, {String? profileImageUrl});
  Future<void> sendPasswordResetEmail(String email);
  Future<void> logout();
  Future<UserModel?> getCurrentUser();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final FirebaseAuth _auth;
  final DatabaseReference _db;

  AuthRemoteDataSourceImpl({
    FirebaseAuth? auth,
    DatabaseReference? db,
  })  : _auth = auth ?? FirebaseAuth.instance,
        _db = db ?? FirebaseDatabase.instance.ref();

  @override
  Future<UserModel> login(String email, String password) async {
    final credential = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    return _getUserFromUid(credential.user!.uid);
  }

  @override
  Future<UserModel> signup(String email, String password, String name, {String? profileImageUrl}) async {
    final credential = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    final uid = credential.user!.uid;
    final userModel = UserModel(
      id: uid,
      email: email,
      name: name,
      profileImageUrl: profileImageUrl,
      trustLevel: 'New Member',
    );

    await _db.child('users/$uid').set(userModel.toJson());
    return userModel;
  }

  @override
  Future<void> sendPasswordResetEmail(String email) async {
    await _auth.sendPasswordResetEmail(email: email);
  }

  @override
  Future<void> logout() async {
    await _auth.signOut();
  }

  @override
  Future<UserModel?> getCurrentUser() async {
    final user = _auth.currentUser;
    if (user == null) return null;
    return _getUserFromUid(user.uid);
  }

  Future<UserModel> _getUserFromUid(String uid) async {
    final snapshot = await _db.child('users/$uid').get();
    if (snapshot.exists && snapshot.value is Map) {
      final data = Map<String, dynamic>.from(snapshot.value as Map);
      data['id'] = uid;
      return UserModel.fromJson(data);
    }
    // If the user record doesn't exist in RTDB yet, create it
    final user = _auth.currentUser!;
    final userModel = UserModel(
      id: uid,
      email: user.email ?? '',
      name: user.displayName ?? 'User',
      trustLevel: 'New Member',
    );
    await _db.child('users/$uid').set(userModel.toJson());
    return userModel;
  }
}
