import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/profile_entity.dart';
import '../../domain/repositories/profile_repository.dart';
import '../datasources/profile_remote_data_source.dart';
import '../models/profile_model.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileRemoteDataSource remoteDataSource;

  ProfileRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, ProfileEntity>> getProfile(String id) async {
    try {
      final profile = await remoteDataSource.getProfile(id);
      return Right(profile);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, ProfileEntity>> updateProfile(ProfileEntity profile) async {
    try {
      final model = ProfileModel(
        id: profile.id,
        name: profile.name,
        profileImageUrl: profile.profileImageUrl,
        trustLevel: profile.trustLevel,
        bio: profile.bio,
        skills: profile.skills,
        impactScore: profile.impactScore,
        collaborativeHours: profile.collaborativeHours,
        credibilityScore: profile.credibilityScore,
      );
      final updated = await remoteDataSource.updateProfile(model);
      return Right(updated);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> uploadIdentityDocument(
      String userId, String base64Data) async {
    try {
      await remoteDataSource.uploadIdentityDocument(userId, base64Data);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> uploadExpertiseDocument(
      String userId, String skill, String type, String base64Data) async {
    try {
      await remoteDataSource.uploadExpertiseDocument(
          userId, skill, type, base64Data);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
