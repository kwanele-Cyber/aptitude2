import 'package:firebase_database/firebase_database.dart';
import '../models/skill_model.dart';

abstract class ExchangeRemoteDataSource {
  Future<List<SkillModel>> getSkills({String? category, String? query});
  Future<SkillModel> getSkillDetails(String id);
}

class ExchangeRemoteDataSourceImpl implements ExchangeRemoteDataSource {
  final DatabaseReference _db;

  ExchangeRemoteDataSourceImpl({DatabaseReference? db})
      : _db = db ?? FirebaseDatabase.instance.ref();

  @override
  Future<List<SkillModel>> getSkills({String? category, String? query}) async {
    final snapshot = await _db.child('skills').get();
    if (!snapshot.exists || snapshot.value == null) return [];

    var skills = <SkillModel>[];
    final data = Map<String, dynamic>.from(snapshot.value as Map);
    data.forEach((key, value) {
      final skillMap = Map<String, dynamic>.from(value as Map);
      skillMap['id'] = key;
      skills.add(SkillModel.fromJson(skillMap));
    });

    if (category != null && category != 'All') {
      skills = skills.where((s) => s.category == category).toList();
    }

    if (query != null && query.isNotEmpty) {
      skills = skills.where((s) =>
        s.title.toLowerCase().contains(query.toLowerCase()) ||
        s.mentorName.toLowerCase().contains(query.toLowerCase())
      ).toList();
    }

    return skills;
  }

  @override
  Future<SkillModel> getSkillDetails(String id) async {
    final snapshot = await _db.child('skills/$id').get();
    if (!snapshot.exists || snapshot.value == null) {
      throw Exception('Skill not found');
    }
    final data = Map<String, dynamic>.from(snapshot.value as Map);
    data['id'] = id;
    return SkillModel.fromJson(data);
  }
}
