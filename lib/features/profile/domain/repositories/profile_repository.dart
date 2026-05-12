import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/profile_entity.dart';

abstract class ProfileRepository {
  Future<Either<Failure, ProfileEntity>> getProfile(String id);
  Future<Either<Failure, ProfileEntity>> updateProfile(ProfileEntity profile);
  Future<Either<Failure, void>> uploadIdentityDocument(
      String userId, String base64Data);
  Future<Either<Failure, void>> uploadExpertiseDocument(
      String userId, String skill, String type, String base64Data);
}
