import 'package:equatable/equatable.dart';

class ProfileEntity extends Equatable {
  final String id;
  final String name;
  final String? profileImageUrl;
  final String trustLevel;
  final String bio;
  final List<String> skills;
  final int impactScore;
  final int collaborativeHours;
  final double credibilityScore;
  final String? headline;
  final bool isVerified;
  final bool identityVerified;
  final bool expertiseVerified;
  final String? location;

  const ProfileEntity({
    required this.id,
    required this.name,
    this.profileImageUrl,
    required this.trustLevel,
    required this.bio,
    required this.skills,
    required this.impactScore,
    required this.collaborativeHours,
    required this.credibilityScore,
    this.headline,
    this.isVerified = false,
    this.identityVerified = false,
    this.expertiseVerified = false,
    this.location,
  });

  @override
  List<Object?> get props => [id, name, profileImageUrl, trustLevel, bio, skills, impactScore, collaborativeHours, credibilityScore, headline, isVerified, identityVerified, expertiseVerified, location];
}
