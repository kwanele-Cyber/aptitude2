import 'package:firebase_database/firebase_database.dart';
import '../models/profile_model.dart';

abstract class ProfileRemoteDataSource {
  Future<ProfileModel> getProfile(String id);
  Future<ProfileModel> updateProfile(ProfileModel profile);
  Future<void> uploadIdentityDocument(String userId, String base64Data);
  Future<void> uploadExpertiseDocument(
      String userId, String skill, String type, String base64Data);
}

class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  final DatabaseReference _db;

  ProfileRemoteDataSourceImpl({DatabaseReference? db})
      : _db = db ?? FirebaseDatabase.instance.ref();

  @override
  Future<ProfileModel> getProfile(String id) async {
    final snapshot = await _db.child('profiles/$id').get();
    if (!snapshot.exists || snapshot.value == null) {
      throw Exception('Profile not found for id: $id');
    }
    final data = Map<String, dynamic>.from(snapshot.value as Map);
    data['id'] = id;
    return ProfileModel.fromJson(data);
  }

  @override
  Future<ProfileModel> updateProfile(ProfileModel profile) async {
    await _db.child('profiles/${profile.id}').update(profile.toJson());
    return profile;
  }

  @override
  Future<void> uploadIdentityDocument(String userId, String base64Data) async {
    await _db.child('users/$userId/identityDocument').set(base64Data);
  }

  @override
  Future<void> uploadExpertiseDocument(
      String userId, String skill, String type, String base64Data) async {
    await _db.child('users/$userId/expertise/$skill/$type').set(base64Data);
  }
}
