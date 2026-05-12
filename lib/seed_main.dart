import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import 'firebase_options.dart';

/// Seed the Firebase Realtime Database with test data.
///
/// Run with: flutter run -t lib/seed_main.dart
/// Or import and call seedDatabase() from main.dart temporarily.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  final ref = FirebaseDatabase.instance.ref();

  // Clear existing data
  // await ref.set(null);
  // print('Cleared existing data');

  // Seed all nodes
  await ref.child('skills').set(_skills);
  await ref.child('users').set(_users);
  await ref.child('profiles').set(_profiles);
  await ref.child('matches').set(_matches);
  await ref.child('agreements').set(_agreements);
  await ref.child('sessions').set(_sessions);
  await ref.child('notifications').set(_notifications);
  await ref.child('reviews').set(_reviews);
  await ref.child('progress').set(_progress);
  await ref.child('milestones').set(_milestones);
  await ref.child('endorsements').set(_endorsements);
  await ref.child('chat').set(_chat);
  await ref.child('reports').set(_reports);
  await ref.child('auditLogs').set(_auditLogs);
  await ref.child('config').set(_config);

  print('Database seeded successfully!');
  print('All nodes populated with test data.');
}

// ---------------------------------------------------------------------------
// Skills
// ---------------------------------------------------------------------------
final Map<String, dynamic> _skills = {
  '-Os5JrmjyAlKJLpN2MMU': {
    'title': 'System Architecture Consulting',
    'mentorName': 'Alex Admin',
    'category': 'Technology',
    'rating': 4.9,
    'reviews': 42,
    'trustLevel': 'Verified Expert',
    'credibilityBoost': 0.95,
    'description': 'Expert system architecture consulting for scalable applications',
    'imageUrl': 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=400',
    'duration': 'Monthly',
    'benefits': ['Scalable design', 'Best practices', 'Code review'],
  },
  '-Os5Js301pM5suJ31bvF': {
    'title': 'Code Review Mentorship',
    'mentorName': 'Alex Admin',
    'category': 'Technology',
    'rating': 4.8,
    'reviews': 36,
    'trustLevel': 'Verified Expert',
    'credibilityBoost': 0.92,
    'description': 'Get your code reviewed by an experienced architect',
    'imageUrl': 'https://images.unsplash.com/photo-1517694712202-14dd9538aa97?w=400',
    'duration': 'Weekly',
    'benefits': ['Clean code', 'Best practices', 'Performance tips'],
  },
  '-Os5JsIr-ti_VxYxTqxp': {
    'title': 'Flutter Development Workshop',
    'mentorName': 'Alice Chen',
    'category': 'Coding',
    'rating': 4.7,
    'reviews': 28,
    'trustLevel': 'Expert',
    'credibilityBoost': 0.88,
    'description': 'Hands-on Flutter development workshop for all levels',
    'imageUrl': 'https://images.unsplash.com/photo-1516116216624-53e697fedbea?w=400',
    'duration': 'Per Session',
    'benefits': ['Flutter mastery', 'State management', 'UI/UX skills'],
  },
  '-Os5JsWOM_OOejRxfJXI': {
    'title': 'Spanish Conversation Practice',
    'mentorName': 'Alice Chen',
    'category': 'Languages',
    'rating': 4.6,
    'reviews': 31,
    'trustLevel': 'Expert',
    'credibilityBoost': 0.85,
    'description': 'Practice Spanish conversation with a native-level speaker',
    'imageUrl': 'https://images.unsplash.com/photo-1546410531-bb4caa6b424d?w=400',
    'duration': 'Per Session',
    'benefits': ['Fluency', 'Pronunciation', 'Cultural insights'],
  },
  '-Os5JsoT1fPE50TF7fmb': {
    'title': 'Guitar for Beginners',
    'mentorName': 'Bob Martinez',
    'category': 'Music',
    'rating': 4.5,
    'reviews': 19,
    'trustLevel': 'Intermediate',
    'credibilityBoost': 0.75,
    'description': 'Learn guitar from scratch with easy-to-follow lessons',
    'imageUrl': 'https://images.unsplash.com/photo-1510915361894-db8b60106cb1?w=400',
    'duration': 'Weekly',
    'benefits': ['Play your first song', 'Music theory basics', 'Chord progressions'],
  },
  '-Os5Jt6dOJ6Atcq_JdtT': {
    'title': 'Music Theory 101',
    'mentorName': 'Bob Martinez',
    'category': 'Music',
    'rating': 4.3,
    'reviews': 15,
    'trustLevel': 'Intermediate',
    'credibilityBoost': 0.72,
    'description': 'Understand the fundamentals of music theory',
    'imageUrl': 'https://images.unsplash.com/photo-1507838153414-b4b713384a76?w=400',
    'duration': 'Per Session',
    'benefits': ['Read sheet music', 'Understand harmony', 'Composition basics'],
  },
  '-Os5JtRqmkLXVAcrjVa3': {
    'title': 'Learn Python for Data Science',
    'mentorName': 'Bob Martinez',
    'category': 'Coding',
    'rating': 4.4,
    'reviews': 23,
    'trustLevel': 'Intermediate',
    'credibilityBoost': 0.78,
    'description': 'Python programming focused on data science applications',
    'imageUrl': 'https://images.unsplash.com/photo-1526379095098-d400fd0bf935?w=400',
    'duration': 'Monthly',
    'benefits': ['Python proficiency', 'Data analysis', 'Visualization'],
  },
  '-Os5Jtnz9n-2WhKjO4F3': {
    'title': 'Watercolor Painting Fundamentals',
    'mentorName': 'Carol Williams',
    'category': 'Art & Design',
    'rating': 4.8,
    'reviews': 33,
    'trustLevel': 'Expert',
    'credibilityBoost': 0.9,
    'description': 'Master watercolor painting techniques from basics to advanced',
    'imageUrl': 'https://images.unsplash.com/photo-1513364776144-60967b0f800f?w=400',
    'duration': 'Weekly',
    'benefits': ['Color theory', 'Brush techniques', 'Create your own art'],
  },
  '-Os5Ju8v5bqM7-Mj4hBL': {
    'title': 'Morning Yoga Flow',
    'mentorName': 'Carol Williams',
    'category': 'Sports & Fitness',
    'rating': 4.6,
    'reviews': 27,
    'trustLevel': 'Expert',
    'credibilityBoost': 0.86,
    'description': 'Energizing morning yoga routine for all fitness levels',
    'imageUrl': 'https://images.unsplash.com/photo-1544367567-0f2fcb009e0b?w=400',
    'duration': 'Per Session',
    'benefits': ['Flexibility', 'Mindfulness', 'Strength building'],
  },
  '-Os5JuK55S7DhyC3vPEW': {
    'title': 'Advanced Digital Illustration',
    'mentorName': 'Carol Williams',
    'category': 'Design',
    'rating': 4.9,
    'reviews': 41,
    'trustLevel': 'Expert',
    'credibilityBoost': 0.93,
    'description': 'Take your digital illustration skills to the next level',
    'imageUrl': 'https://images.unsplash.com/photo-1567095761054-7a02e69e5c43?w=400',
    'duration': 'Monthly',
    'benefits': ['Procreate mastery', 'Digital techniques', 'Portfolio building'],
  },
  '-Os5JuWop0p5Q66Ye2pH': {
    'title': 'Photography Composition',
    'mentorName': 'Dave Kim',
    'category': 'Photography',
    'rating': 4.2,
    'reviews': 14,
    'trustLevel': 'Intermediate',
    'credibilityBoost': 0.7,
    'description': 'Learn the art of photographic composition',
    'imageUrl': 'https://images.unsplash.com/photo-1452587925148-ce544e77e70d?w=400',
    'duration': 'Per Session',
    'benefits': ['Rule of thirds', 'Lighting', 'Editing skills'],
  },
  '-Os5JucHkqyfxKPivb0h': {
    'title': 'Japanese Language Basics',
    'mentorName': 'Dave Kim',
    'category': 'Languages',
    'rating': 4.1,
    'reviews': 11,
    'trustLevel': 'Intermediate',
    'credibilityBoost': 0.68,
    'description': 'Start your Japanese language learning journey',
    'imageUrl': 'https://images.unsplash.com/photo-1528164344705-47542687000d?w=400',
    'duration': 'Weekly',
    'benefits': ['Hiragana & Katakana', 'Basic conversation', 'Cultural understanding'],
  },
  '-Os5JuS1NMCoT1Cp5jhb': {
    'title': 'Home Cooking Techniques',
    'mentorName': 'Dave Kim',
    'category': 'Cooking',
    'rating': 4.3,
    'reviews': 17,
    'trustLevel': 'Intermediate',
    'credibilityBoost': 0.74,
    'description': 'Master essential home cooking techniques',
    'imageUrl': 'https://images.unsplash.com/photo-1556909114-f6e7ad7d3136?w=400',
    'duration': 'Per Session',
    'benefits': ['Knife skills', 'Flavor pairing', 'Meal prep'],
  },
  '-Os5JumJsdhYhYmbn8u8': {
    'title': 'Startup Growth Strategy',
    'mentorName': 'Eve Johnson',
    'category': 'Business',
    'rating': 4.7,
    'reviews': 29,
    'trustLevel': 'Expert',
    'credibilityBoost': 0.89,
    'description': 'Strategic growth planning for early-stage startups',
    'imageUrl': 'https://images.unsplash.com/photo-1559136555-9303baea8ebd?w=400',
    'duration': 'Monthly',
    'benefits': ['Market strategy', 'Growth hacking', 'Fundraising prep'],
  },
  '-Os5JutWt5nuihTMJ9M4': {
    'title': 'Mindfulness Meditation',
    'mentorName': 'Eve Johnson',
    'category': 'Health & Wellness',
    'rating': 4.5,
    'reviews': 22,
    'trustLevel': 'Expert',
    'credibilityBoost': 0.82,
    'description': 'Guided mindfulness meditation for everyday peace',
    'imageUrl': 'https://images.unsplash.com/photo-1506126613408-eca07ce68773?w=400',
    'duration': 'Per Session',
    'benefits': ['Stress reduction', 'Focus', 'Emotional balance'],
  },
  '-Os5JuyvEYQlJfjVynei': {
    'title': 'Advanced Excel & Data Analytics',
    'mentorName': 'Eve Johnson',
    'category': 'Business',
    'rating': 4.6,
    'reviews': 35,
    'trustLevel': 'Expert',
    'credibilityBoost': 0.87,
    'description': 'Master Excel for business data analytics',
    'imageUrl': 'https://images.unsplash.com/photo-1551288049-bebda4e38f71?w=400',
    'duration': 'Weekly',
    'benefits': ['Advanced formulas', 'Pivot tables', 'Data visualization'],
  },
  '-OsOoU83dMZpq4fDsBhl': {
    'title': 'Flutter',
    'mentorName': 'Msweli',
    'category': 'Coding',
    'rating': 4.5,
    'reviews': 10,
    'trustLevel': 'Expert',
    'credibilityBoost': 0.8,
    'description': 'Flutter mobile app development from basics to advanced',
    'imageUrl': 'https://images.unsplash.com/photo-1551650975-87deedd944c3?w=400',
    'duration': 'Weekly',
    'benefits': ['Cross-platform apps', 'Widget mastery', 'State management'],
  },
  '-OsNEZt1S6Qxvw4lZAKl': {
    'title': 'Photography Masterclass',
    'mentorName': 'CreativeArtist',
    'category': 'Photography',
    'rating': 4.0,
    'reviews': 5,
    'trustLevel': 'Intermediate',
    'credibilityBoost': 0.65,
    'description': 'Advanced photography techniques and creative composition',
    'imageUrl': 'https://images.unsplash.com/photo-1516035069371-29a1b244cc32?w=400',
    'duration': 'Monthly',
    'benefits': ['Advanced techniques', 'Portfolio review', 'Editing workflow'],
  },
};

// ---------------------------------------------------------------------------
// Users
// ---------------------------------------------------------------------------
final Map<String, dynamic> _users = {
  'u1': {
    'email': 'user@example.com',
    'name': 'Demo User',
    'profileImageUrl': 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=400',
    'trustLevel': 'Expert',
    'isAdmin': false,
  },
  'mmEtAGS4UrU9yuOn9IGHcPlLGgZ2': {
    'email': 'alex@example.com',
    'name': 'Alex Admin',
    'profileImageUrl': 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=400',
    'trustLevel': 'Verified Expert',
    'isAdmin': true,
  },
  'NtELvOEIUycp2zG3XylB3gVYWXH2': {
    'email': 'alice@example.com',
    'name': 'Alice Chen',
    'profileImageUrl': 'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=400',
    'trustLevel': 'Expert',
    'isAdmin': false,
  },
  'r0yuiZRDued7RWUhalIKgujCxRr1': {
    'email': 'bob@example.com',
    'name': 'Bob Martinez',
    'profileImageUrl': 'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=400',
    'trustLevel': 'Intermediate',
    'isAdmin': false,
  },
  'CUEt3sk1QTSNihq9WFDdrvLOGLb2': {
    'email': 'carol@example.com',
    'name': 'Carol Williams',
    'profileImageUrl': 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=400',
    'trustLevel': 'Expert',
    'isAdmin': false,
  },
  '7tpcSNL0GtdIaopWoPjOMd8uace2': {
    'email': 'dave@example.com',
    'name': 'Dave Kim',
    'profileImageUrl': 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=400',
    'trustLevel': 'Intermediate',
    'isAdmin': false,
  },
  'koqIizs8q4ZBg0roc7EKuFwqTW12': {
    'email': 'eve@example.com',
    'name': 'Eve Johnson',
    'profileImageUrl': 'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=400',
    'trustLevel': 'Expert',
    'isAdmin': false,
  },
  'gqz3sMlbnJWs2OUaf5j9cOOtoBA2': {
    'email': 'nkululeko@example.com',
    'name': 'Nkululeko Ngxongo',
    'profileImageUrl': 'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?w=400',
    'trustLevel': 'Expert',
    'isAdmin': false,
  },
  'EvPOH7pHV3bpN1kLa7sitGMpOfh2': {
    'email': 'msweli@example.com',
    'name': 'Msweli',
    'profileImageUrl': 'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?w=400',
    'trustLevel': 'Expert',
    'isAdmin': false,
  },
  'rf5byo25MeWLVQaQQcA1rrSFaJ23': {
    'email': 'creator@example.com',
    'name': 'CreativeArtist',
    'profileImageUrl': 'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?w=400',
    'trustLevel': 'Intermediate',
    'isAdmin': false,
  },
};

// ---------------------------------------------------------------------------
// Profiles
// ---------------------------------------------------------------------------
final Map<String, dynamic> _profiles = {
  'u1': {
    'name': 'Demo User',
    'profileImageUrl': 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=400',
    'trustLevel': 'Expert',
    'bio': 'Passionate Full Stack Developer & Mentor. I love sharing knowledge and helping others grow in tech.',
    'skills': ['Flutter', 'Python', 'System Architecture', 'UI/UX Design'],
    'impactScore': 85,
    'collaborativeHours': 240,
    'credibilityScore': 92.5,
    'headline': 'Full Stack Developer & Mentor',
    'isVerified': true,
    'location': 'Remote',
  },
};

// ---------------------------------------------------------------------------
// Matches
// ---------------------------------------------------------------------------
final Map<String, dynamic> _matches = {
  '-Os5JrmjyAlKJLpN2MMU_-Os5JsWOM_OOejRxfJXI': {
    'matchedSkillId': '-Os5JrmjyAlKJLpN2MMU',
    'targetSkillId': '-Os5JsWOM_OOejRxfJXI',
    'targetUserId': 'NtELvOEIUycp2zG3XylB3gVYWXH2',
    'targetUserName': 'Alice Chen',
    'targetSkillTitle': 'Spanish Conversation Practice',
    'targetSkillCategory': 'Languages',
    'targetSkillLevel': 'intermediate',
    'targetSkillFormat': 'inPerson',
    'targetTrustScore': 82,
    'targetIsVerified': true,
    'distance': 1.88,
    'score': 25,
    'status': 'pending',
    'createdAt': '2026-05-08T06:43:09.188Z',
  },
  '-Os5JrmjyAlKJLpN2MMU_-Os5JtRqmkLXVAcrjVa3': {
    'matchedSkillId': '-Os5JrmjyAlKJLpN2MMU',
    'targetSkillId': '-Os5JtRqmkLXVAcrjVa3',
    'targetUserId': 'r0yuiZRDued7RWUhalIKgujCxRr1',
    'targetUserName': 'Bob Martinez',
    'targetSkillTitle': 'Learn Python for Data Science',
    'targetSkillCategory': 'Technology',
    'targetSkillLevel': 'beginner',
    'targetSkillFormat': 'both',
    'targetTrustScore': 65,
    'targetIsVerified': true,
    'distance': 2.4,
    'score': 55,
    'status': 'pending',
    'createdAt': '2026-05-08T06:43:09.188Z',
  },
  '-Os5JrmjyAlKJLpN2MMU_-Os5JuK55S7DhyC3vPEW': {
    'matchedSkillId': '-Os5JrmjyAlKJLpN2MMU',
    'targetSkillId': '-Os5JuK55S7DhyC3vPEW',
    'targetUserId': 'CUEt3sk1QTSNihq9WFDdrvLOGLb2',
    'targetUserName': 'Carol Williams',
    'targetSkillTitle': 'Advanced Digital Illustration',
    'targetSkillCategory': 'Art & Design',
    'targetSkillLevel': 'advanced',
    'targetSkillFormat': 'online',
    'targetTrustScore': 78,
    'targetIsVerified': true,
    'distance': 1.49,
    'score': 55,
    'status': 'pending',
    'createdAt': '2026-05-08T06:43:09.188Z',
  },
  '-Os5JrmjyAlKJLpN2MMU_-Os5JuWop0p5Q66Ye2pH': {
    'matchedSkillId': '-Os5JrmjyAlKJLpN2MMU',
    'targetSkillId': '-Os5JuWop0p5Q66Ye2pH',
    'targetUserId': '7tpcSNL0GtdIaopWoPjOMd8uace2',
    'targetUserName': 'Dave Kim',
    'targetSkillTitle': 'Photography Composition',
    'targetSkillCategory': 'Photography',
    'targetSkillLevel': 'beginner',
    'targetSkillFormat': 'online',
    'targetTrustScore': 60,
    'targetIsVerified': true,
    'distance': 1.95,
    'score': 35,
    'status': 'pending',
    'createdAt': '2026-05-08T06:43:09.188Z',
  },
  '-Os5JrmjyAlKJLpN2MMU_-Os5JucHkqyfxKPivb0h': {
    'matchedSkillId': '-Os5JrmjyAlKJLpN2MMU',
    'targetSkillId': '-Os5JucHkqyfxKPivb0h',
    'targetUserId': '7tpcSNL0GtdIaopWoPjOMd8uace2',
    'targetUserName': 'Dave Kim',
    'targetSkillTitle': 'Japanese Language Basics',
    'targetSkillCategory': 'Languages',
    'targetSkillLevel': 'beginner',
    'targetSkillFormat': 'online',
    'targetTrustScore': 60,
    'targetIsVerified': true,
    'distance': 1.87,
    'score': 35,
    'status': 'pending',
    'createdAt': '2026-05-08T06:43:09.188Z',
  },
  '-Os5JrmjyAlKJLpN2MMU_-Os5JuyvEYQlJfjVynei': {
    'matchedSkillId': '-Os5JrmjyAlKJLpN2MMU',
    'targetSkillId': '-Os5JuyvEYQlJfjVynei',
    'targetUserId': 'koqIizs8q4ZBg0roc7EKuFwqTW12',
    'targetUserName': 'Eve Johnson',
    'targetSkillTitle': 'Advanced Excel & Data Analytics',
    'targetSkillCategory': 'Technology',
    'targetSkillLevel': 'intermediate',
    'targetSkillFormat': 'online',
    'targetTrustScore': 72,
    'targetIsVerified': true,
    'distance': 0.48,
    'score': 75,
    'status': 'pending',
    'createdAt': '2026-05-08T06:43:09.188Z',
  },
  '-Os5Js301pM5suJ31bvF_-Os5JsWOM_OOejRxfJXI': {
    'matchedSkillId': '-Os5Js301pM5suJ31bvF',
    'targetSkillId': '-Os5JsWOM_OOejRxfJXI',
    'targetUserId': 'NtELvOEIUycp2zG3XylB3gVYWXH2',
    'targetUserName': 'Alice Chen',
    'targetSkillTitle': 'Spanish Conversation Practice',
    'targetSkillCategory': 'Languages',
    'targetSkillLevel': 'intermediate',
    'targetSkillFormat': 'inPerson',
    'targetTrustScore': 82,
    'targetIsVerified': true,
    'distance': 2.34,
    'score': 25,
    'status': 'pending',
    'createdAt': '2026-05-08T06:43:09.188Z',
  },
  '-Os5Js301pM5suJ31bvF_-Os5JtRqmkLXVAcrjVa3': {
    'matchedSkillId': '-Os5Js301pM5suJ31bvF',
    'targetSkillId': '-Os5JtRqmkLXVAcrjVa3',
    'targetUserId': 'r0yuiZRDued7RWUhalIKgujCxRr1',
    'targetUserName': 'Bob Martinez',
    'targetSkillTitle': 'Learn Python for Data Science',
    'targetSkillCategory': 'Technology',
    'targetSkillLevel': 'beginner',
    'targetSkillFormat': 'both',
    'targetTrustScore': 65,
    'targetIsVerified': true,
    'distance': 1.15,
    'score': 55,
    'status': 'accepted',
    'createdAt': '2026-05-08T06:43:09.188Z',
  },
  '-Os5JsWOM_OOejRxfJXI_-Os5JrmjyAlKJLpN2MMU': {
    'matchedSkillId': '-Os5JsWOM_OOejRxfJXI',
    'targetSkillId': '-Os5JrmjyAlKJLpN2MMU',
    'targetUserId': 'mmEtAGS4UrU9yuOn9IGHcPlLGgZ2',
    'targetUserName': 'Alex Admin',
    'targetSkillTitle': 'System Architecture Consulting',
    'targetSkillCategory': 'Technology',
    'targetSkillLevel': 'advanced',
    'targetSkillFormat': 'online',
    'targetTrustScore': 85,
    'targetIsVerified': true,
    'distance': 1.88,
    'score': 25,
    'status': 'pending',
    'createdAt': '2026-05-08T06:43:09.188Z',
  },
  '-Os5JsWOM_OOejRxfJXI_-Os5JsoT1fPE50TF7fmb': {
    'matchedSkillId': '-Os5JsWOM_OOejRxfJXI',
    'targetSkillId': '-Os5JsoT1fPE50TF7fmb',
    'targetUserId': 'r0yuiZRDued7RWUhalIKgujCxRr1',
    'targetUserName': 'Bob Martinez',
    'targetSkillTitle': 'Guitar for Beginners',
    'targetSkillCategory': 'Music',
    'targetSkillLevel': 'beginner',
    'targetSkillFormat': 'inPerson',
    'targetTrustScore': 65,
    'targetIsVerified': true,
    'distance': 0.56,
    'score': 47,
    'status': 'pending',
    'createdAt': '2026-05-08T06:43:09.188Z',
  },
};

// ---------------------------------------------------------------------------
// Agreements
// ---------------------------------------------------------------------------
final Map<String, dynamic> _agreements = {
  '5cd36063-2821-4f49-ba1b-2188a225c3e4': {
    'createdAt': '2026-05-12T03:43:18.898',
    'duration': '2 months',
    'frequency': '2',
    'initiatorId': 'gqz3sMlbnJWs2OUaf5j9cOOtoBA2',
    'initiatorName': 'Nkululeko Ngxongo',
    'initiatorSkillId': '',
    'initiatorSkillTitle': 'Architecture',
    'notes': 'sdafdfsdfsdfsdfsdf',
    'partnerId': 'gqz3sMlbnJWs2OUaf5j9cOOtoBA2',
    'partnerName': 'Msweli',
    'partnerSkillId': '-OsOoU83dMZpq4fDsBhl',
    'partnerSkillTitle': 'Flutter',
    'sessionsCount': 1,
    'status': 'accepted',
    'updatedAt': '2026-05-12T03:43:29.705',
  },
};

// ---------------------------------------------------------------------------
// Sessions
// ---------------------------------------------------------------------------
final Map<String, dynamic> _sessions = {
  '-OsOoW7sP-jnz65WwBrB': {
    'agreementId': '5cd36063-2821-4f49-ba1b-2188a225c3e4',
    'startTime': '2026-05-12T10:00:00.000',
    'endTime': '2026-05-12T11:00:00.000',
    'location': 'Online',
    'format': 'online',
    'status': 'completed',
    'attendanceVerified': true,
    'notes': 'First session went well',
    'materials': ['Flutter documentation', 'Sample project'],
    'participants': ['gqz3sMlbnJWs2OUaf5j9cOOtoBA2', 'gqz3sMlbnJWs2OUaf5j9cOOtoBA2'],
    'participantReadiness': {'gqz3sMlbnJWs2OUaf5j9cOOtoBA2': true},
  },
  '-OsOoX7sP-jnz65WwBrC': {
    'agreementId': '5cd36063-2821-4f49-ba1b-2188a225c3e4',
    'startTime': '2026-05-19T10:00:00.000',
    'endTime': '2026-05-19T11:00:00.000',
    'location': 'Online',
    'format': 'online',
    'status': 'pending_start',
    'attendanceVerified': false,
    'notes': 'Second session - review progress',
    'materials': [],
    'participants': ['gqz3sMlbnJWs2OUaf5j9cOOtoBA2', 'gqz3sMlbnJWs2OUaf5j9cOOtoBA2'],
    'participantReadiness': {'gqz3sMlbnJWs2OUaf5j9cOOtoBA2': false},
  },
};

// ---------------------------------------------------------------------------
// Notifications (keyed by userId)
// ---------------------------------------------------------------------------
final Map<String, dynamic> _notifications = {
  'u1': {
    '-On1': {
      'userId': 'u1',
      'title': 'New Match Found',
      'body': 'You have a new match with Alice Chen for System Architecture',
      'type': 'match',
      'createdAt': '2026-05-11T08:00:00.000',
      'isRead': false,
      'actionUrl': '/daily-matches',
    },
    '-On2': {
      'userId': 'u1',
      'title': 'Skill Request',
      'body': 'Carol Williams sent you a skill exchange request for Watercolor Painting',
      'type': 'request',
      'createdAt': '2026-05-10T14:30:00.000',
      'isRead': false,
      'actionUrl': '/match-requests',
    },
    '-On3': {
      'userId': 'u1',
      'title': 'Session Reminder',
      'body': 'Your Python session with Bob Martinez starts in 1 hour',
      'type': 'reminder',
      'createdAt': '2026-05-09T09:00:00.000',
      'isRead': true,
      'actionUrl': '/sessions',
    },
    '-On4': {
      'userId': 'u1',
      'title': 'New Review',
      'body': 'Eve Johnson left you a 5-star review!',
      'type': 'review',
      'createdAt': '2026-05-08T16:45:00.000',
      'isRead': false,
      'actionUrl': '/profile',
    },
  },
};

// ---------------------------------------------------------------------------
// Reviews
// ---------------------------------------------------------------------------
final Map<String, dynamic> _reviews = {
  '-Or1': {
    'reviewerId': 'koqIizs8q4ZBg0roc7EKuFwqTW12',
    'reviewerName': 'Eve Johnson',
    'reviewerImageUrl': 'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=400',
    'revieweeId': 'u1',
    'skillId': '-Os5JuyvEYQlJfjVynei',
    'rating': 5.0,
    'comment': 'Excellent mentor! Very patient and knowledgeable about Excel analytics.',
    'createdAt': '2026-05-08T16:00:00.000',
    'response': 'Thank you Eve! It was a pleasure working with you.',
  },
  '-Or2': {
    'reviewerId': 'r0yuiZRDued7RWUhalIKgujCxRr1',
    'reviewerName': 'Bob Martinez',
    'reviewerImageUrl': 'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=400',
    'revieweeId': 'u1',
    'skillId': '-Os5JtRqmkLXVAcrjVa3',
    'rating': 4.5,
    'comment': 'Great Python mentor! Helped me understand data structures clearly.',
    'createdAt': '2026-05-06T10:30:00.000',
  },
  '-Or3': {
    'reviewerId': 'NtELvOEIUycp2zG3XylB3gVYWXH2',
    'reviewerName': 'Alice Chen',
    'reviewerImageUrl': 'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=400',
    'revieweeId': 'u1',
    'skillId': '-Os5JsIr-ti_VxYxTqxp',
    'rating': 5.0,
    'comment': 'Amazing Flutter workshop! Learned so much about state management.',
    'createdAt': '2026-05-04T14:00:00.000',
    'response': 'Thanks Alice! You are a great student.',
  },
};

// ---------------------------------------------------------------------------
// Progress (keyed by userId)
// ---------------------------------------------------------------------------
final Map<String, dynamic> _progress = {
  'u1': {
    '-Op1': {
      'userId': 'u1',
      'skillId': '-Os5JtRqmkLXVAcrjVa3',
      'status': 'learning',
      'hoursSpent': 12,
      'sessionsCompleted': 4,
      'goals': ['Complete Python basics', 'Build a data analysis project', 'Master pandas'],
      'lastActivityAt': '2026-05-11T09:00:00.000',
    },
    '-Op2': {
      'userId': 'u1',
      'skillId': '-Os5JsIr-ti_VxYxTqxp',
      'status': 'mentoring',
      'hoursSpent': 8,
      'sessionsCompleted': 3,
      'goals': ['Teach Flutter navigation', 'Cover state management', 'Build a sample app'],
      'lastActivityAt': '2026-05-10T15:00:00.000',
    },
  },
};

// ---------------------------------------------------------------------------
// Milestones (keyed by userId)
// ---------------------------------------------------------------------------
final Map<String, dynamic> _milestones = {
  'u1': {
    '-Om1': {
      'userId': 'u1',
      'skillId': '-Os5JtRqmkLXVAcrjVa3',
      'title': 'First Python Script',
      'description': 'Wrote and executed my first Python script',
      'achievedAt': '2026-05-01T10:00:00.000',
      'type': 'achievement',
    },
    '-Om2': {
      'userId': 'u1',
      'skillId': '-Os5JtRqmkLXVAcrjVa3',
      'title': '5 Sessions Completed',
      'description': 'Completed 5 learning sessions in Python',
      'achievedAt': '2026-05-08T11:00:00.000',
      'type': 'milestone',
    },
    '-Om3': {
      'userId': 'u1',
      'skillId': '-Os5JsIr-ti_VxYxTqxp',
      'title': 'First Mentoring Session',
      'description': 'Completed first mentoring session as a Flutter teacher',
      'achievedAt': '2026-05-05T14:00:00.000',
      'type': 'achievement',
    },
  },
};

// ---------------------------------------------------------------------------
// Endorsements (keyed by skillId)
// ---------------------------------------------------------------------------
final Map<String, dynamic> _endorsements = {
  '-Os5JrmjyAlKJLpN2MMU': {
    '-Oe1': {
      'id': '-Oe1',
      'skillId': '-Os5JrmjyAlKJLpN2MMU',
      'voucherId': 'NtELvOEIUycp2zG3XylB3gVYWXH2',
      'voucherName': 'Alice Chen',
      'comment': 'Alex is an incredible system architect. His designs are always scalable and well-documented.',
      'date': '2026-05-01T10:00:00.000',
    },
    '-Oe2': {
      'id': '-Oe2',
      'skillId': '-Os5JrmjyAlKJLpN2MMU',
      'voucherId': 'koqIizs8q4ZBg0roc7EKuFwqTW12',
      'voucherName': 'Eve Johnson',
      'comment': 'Worked with Alex on multiple projects. Always delivers top-notch architecture.',
      'date': '2026-04-28T08:30:00.000',
    },
  },
  '-Os5JuK55S7DhyC3vPEW': {
    '-Oe3': {
      'id': '-Oe3',
      'skillId': '-Os5JuK55S7DhyC3vPEW',
      'voucherId': 'mmEtAGS4UrU9yuOn9IGHcPlLGgZ2',
      'voucherName': 'Alex Admin',
      'comment': 'Carol\'s digital illustrations are museum-quality. Highly recommend!',
      'date': '2026-05-02T14:00:00.000',
    },
  },
};

// ---------------------------------------------------------------------------
// Chat conversations
// ---------------------------------------------------------------------------
final Map<String, dynamic> _chat = {
  'NtELvOEIUycp2zG3XylB3gVYWXH2_u1': {
    'metadata': {
      'lastMessage': 'Thanks for the session! See you next week.',
      'timestamp': '2026-05-11T15:30:00.000',
    },
    'messages': {
      '-Oc1': {
        'senderId': 'NtELvOEIUycp2zG3XylB3gVYWXH2',
        'receiverId': 'u1',
        'content': 'Hi! I saw your Flutter Development Workshop. I\'m very interested!',
        'timestamp': '2026-05-08T09:00:00.000',
        'isRead': true,
        'type': 'text',
      },
      '-Oc2': {
        'senderId': 'u1',
        'receiverId': 'NtELvOEIUycp2zG3XylB3gVYWXH2',
        'content': 'Hey Alice! Great to hear. I have availability this week. When works for you?',
        'timestamp': '2026-05-08T09:15:00.000',
        'isRead': true,
        'type': 'text',
      },
      '-Oc3': {
        'senderId': 'NtELvOEIUycp2zG3XylB3gVYWXH2',
        'receiverId': 'u1',
        'content': 'Thursday afternoon works great for me!',
        'timestamp': '2026-05-08T09:30:00.000',
        'isRead': true,
        'type': 'text',
      },
      '-Oc4': {
        'senderId': 'u1',
        'receiverId': 'NtELvOEIUycp2zG3XylB3gVYWXH2',
        'content': 'Perfect, see you Thursday at 2pm!',
        'timestamp': '2026-05-08T09:45:00.000',
        'isRead': true,
        'type': 'text',
      },
      '-Oc5': {
        'senderId': 'NtELvOEIUycp2zG3XylB3gVYWXH2',
        'receiverId': 'u1',
        'content': 'Thanks for the session! See you next week.',
        'timestamp': '2026-05-11T15:30:00.000',
        'isRead': true,
        'type': 'text',
      },
    },
  },
};

// ---------------------------------------------------------------------------
// Reports
// ---------------------------------------------------------------------------
final Map<String, dynamic> _reports = {
  '-Orep1': {
    'reporterId': 'u1',
    'reportedUserId': '7tpcSNL0GtdIaopWoPjOMd8uace2',
    'relatedId': '',
    'reason': 'Inappropriate behavior',
    'description': 'User was rude during our exchange session.',
    'createdAt': '2026-05-09T12:00:00.000',
    'status': 'pending',
  },
};

// ---------------------------------------------------------------------------
// Audit Logs
// ---------------------------------------------------------------------------
final Map<String, dynamic> _auditLogs = {
  '-OsNEZzAyGsMH8NTHxxH': {
    'action': 'Created Skill',
    'actorId': 'rf5byo25MeWLVQaQQcA1rrSFaJ23',
    'actorName': 'rf5byo25MeWLVQaQQcA1rrSFaJ23',
    'actorRole': 'User',
    'detail': 'Skill ID: -OsNEZt1S6Qxvw4lZAKl',
    'severity': 'info',
    'timestamp': '2026-05-11T20:13:18.262',
  },
  '-OsOoUDETMA4MY0AkEy_': {
    'action': 'Created Skill',
    'actorId': 'EvPOH7pHV3bpN1kLa7sitGMpOfh2',
    'actorName': 'EvPOH7pHV3bpN1kLa7sitGMpOfh2',
    'actorRole': 'User',
    'detail': 'Skill ID: -OsOoU83dMZpq4fDsBhl',
    'severity': 'info',
    'timestamp': '2026-05-12T03:34:11.174',
  },
};

// ---------------------------------------------------------------------------
// Config
// ---------------------------------------------------------------------------
final Map<String, dynamic> _config = {
  'key': 'sk-234c35251b6444298a05607e1be4be1f',
};
