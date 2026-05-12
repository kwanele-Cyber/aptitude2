import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/auth/presentation/pages/welcome_screen.dart';
import '../../features/auth/presentation/pages/signup_screen.dart';
import '../../features/auth/presentation/pages/login_screen.dart';
import '../../features/auth/presentation/pages/onboarding_screen.dart';
import '../../features/auth/presentation/providers/auth_provider.dart';
import '../../features/exchange/presentation/pages/discovery_feed_screen.dart';
import '../../features/exchange/presentation/pages/skill_detail_screen.dart';
import '../../features/exchange/presentation/pages/post_skill_screen.dart';
import '../../features/exchange/presentation/pages/exchange_agreement_screen.dart';
import '../../features/exchange/presentation/pages/match_requests_screen.dart';
import '../../features/exchange/presentation/pages/daily_matches_screen.dart';
import '../../features/exchange/presentation/pages/active_session_screen.dart';
import '../../features/exchange/presentation/pages/rating_screen.dart';
import '../../features/exchange/presentation/pages/advanced_search_screen.dart';
import '../../features/profile/presentation/pages/trust_profile_screen.dart';
import '../../features/profile/presentation/pages/community_impact_screen.dart';
import '../../features/profile/presentation/pages/verification_center_screen.dart';
import '../../features/profile/presentation/pages/edit_skills_screen.dart';
import '../../features/profile/presentation/pages/safety_hub_screen.dart';
import '../../features/profile/presentation/pages/notifications_screen.dart';
import '../../features/profile/presentation/pages/settings_screen.dart';
import '../../features/profile/presentation/pages/review_list_screen.dart';
import '../../features/chat/presentation/pages/chat_list_screen.dart';
import '../../features/chat/presentation/pages/chat_room_screen.dart';
import '../../features/exchange/presentation/pages/connection_request_details_screen.dart';
import '../../features/exchange/presentation/pages/schedule_session_screen.dart';
import '../../features/exchange/presentation/pages/match_success_screen.dart';
import '../../features/profile/presentation/pages/report_issue_screen.dart';
import '../../features/profile/presentation/pages/support_tickets_screen.dart';
import '../../features/profile/presentation/pages/verification_status_screen.dart';
import '../../features/exchange/presentation/pages/user_progress_dashboard_screen.dart';
import '../../features/admin/presentation/pages/admin_overview_screen.dart';
import '../../features/admin/presentation/pages/safety_queue_screen.dart';
import '../../features/admin/presentation/pages/dispute_resolution_case_screen.dart';
import '../../features/exchange/presentation/pages/sent_request_status_screen.dart';
import '../../features/profile/presentation/pages/verify_identity_screen.dart';
import '../../features/profile/presentation/pages/verify_expertise_screen.dart';
import '../../features/exchange/presentation/pages/add_endorsement_screen.dart';
import '../../features/admin/presentation/pages/verification_queue_screen.dart';
import '../../features/admin/presentation/pages/dispute_resolution_list_screen.dart';
import '../../features/admin/presentation/pages/user_management_screen.dart';
import '../../features/admin/presentation/pages/match_management_screen.dart';
import '../../features/admin/presentation/pages/session_management_screen.dart';
import '../../features/exchange/domain/entities/skill_entity.dart';

class AppRouter {
  final AuthProvider _authProvider;

  AppRouter({required AuthProvider authProvider}) : _authProvider = authProvider;

  static const _publicRoutes = <String>{
    '/',
    '/signup',
    '/login',
    '/onboarding',
  };

  static const _adminRoutes = <String>{
    '/admin',
    '/safety-queue',
    '/verification-queue',
    '/dispute-resolution',
    '/user-management',
    '/match-management',
    '/session-management',
    '/dispute-case',
  };

  GoRouter get router => GoRouter(
        refreshListenable: _authProvider,
        initialLocation: '/',
        redirect: _guard,
        routes: [
          GoRoute(path: '/', builder: (_, __) => const WelcomeScreen()),
          GoRoute(path: '/signup', builder: (_, __) => const SignupScreen()),
          GoRoute(path: '/login', builder: (_, __) => const LoginScreen()),
          GoRoute(
            path: '/home',
            builder: (_, __) => const DiscoveryFeedScreen(),
          ),
          GoRoute(
            path: '/post-skill',
            builder: (_, __) => const PostSkillScreen(),
          ),
          GoRoute(
            path: '/skill-detail',
            builder: (_, state) {
              final skill = state.extra as SkillEntity;
              return SkillDetailScreen(skill: skill);
            },
          ),
          GoRoute(
            path: '/profile',
            builder: (_, __) => const TrustProfileScreen(),
          ),
          GoRoute(
            path: '/impact',
            builder: (_, __) => const CommunityImpactScreen(),
          ),
          GoRoute(
            path: '/messages',
            builder: (_, __) => const ChatListScreen(),
          ),
          GoRoute(
            path: '/chat-room/:userName',
            builder: (_, state) => ChatRoomScreen(
              userName: state.pathParameters['userName'] ?? 'User',
            ),
          ),
          GoRoute(
            path: '/agreement',
            builder: (_, __) => const ExchangeAgreementScreen(),
          ),
          GoRoute(
            path: '/onboarding',
            builder: (_, __) => const OnboardingScreen(),
          ),
          GoRoute(
            path: '/match-requests',
            builder: (_, __) => const MatchRequestsScreen(),
          ),
          GoRoute(
            path: '/daily-matches',
            builder: (_, __) => const DailyMatchesScreen(),
          ),
          GoRoute(
            path: '/verification',
            builder: (_, __) => const VerificationCenterScreen(),
          ),
          GoRoute(
            path: '/verification-status',
            builder: (_, __) => const VerificationStatusScreen(),
          ),
          GoRoute(
            path: '/growth',
            builder: (_, __) => const UserProgressDashboardScreen(),
          ),
          GoRoute(
            path: '/admin',
            builder: (_, __) => const AdminOverviewScreen(),
          ),
          GoRoute(
            path: '/safety-queue',
            builder: (_, __) => const SafetyQueueScreen(),
          ),
          GoRoute(
            path: '/verification-queue',
            builder: (_, __) => const VerificationQueueScreen(),
          ),
          GoRoute(
            path: '/dispute-resolution',
            builder: (_, __) => const DisputeResolutionListScreen(),
          ),
          GoRoute(
            path: '/user-management',
            builder: (_, __) => const UserManagementScreen(),
          ),
          GoRoute(
            path: '/match-management',
            builder: (_, __) => const MatchManagementScreen(),
          ),
          GoRoute(
            path: '/session-management',
            builder: (_, __) => const SessionManagementScreen(),
          ),
          GoRoute(
            path: '/active-session',
            builder: (_, state) {
              final extra = state.extra as Map<String, dynamic>?;
              return ActiveSessionScreen(
                mentorName: extra?['mentorName'] ?? 'Expert',
                skill: extra?['skill'] ?? 'Skill',
              );
            },
          ),
          GoRoute(
            path: '/rate-exchange',
            builder: (_, __) => const RatingScreen(),
          ),
          GoRoute(
            path: '/edit-skills',
            builder: (_, __) => const EditSkillsScreen(),
          ),
          GoRoute(
            path: '/safety',
            builder: (_, __) => const SafetyHubScreen(),
          ),
          GoRoute(
            path: '/notifications',
            builder: (_, __) => const NotificationsScreen(),
          ),
          GoRoute(
            path: '/settings',
            builder: (_, __) => const SettingsScreen(),
          ),
          GoRoute(
            path: '/advanced-search',
            builder: (_, __) => const AdvancedSearchScreen(),
          ),
          GoRoute(
            path: '/reviews',
            builder: (_, state) {
              final extra = state.extra as Map<String, dynamic>?;
              return ReviewListScreen(
                  mentorName: extra?['mentorName'] ?? 'Expert');
            },
          ),
          GoRoute(
            path: '/dispute-case/:caseId',
            builder: (_, state) => DisputeResolutionCaseScreen(
              caseId: state.pathParameters['caseId'] ?? 'CASE-001',
              reporterName:
                  (state.extra as Map<String, dynamic>?)?['reporterName'] ??
                      'User A',
              reportedName:
                  (state.extra as Map<String, dynamic>?)?['reportedName'] ??
                      'User B',
            ),
          ),
          GoRoute(
            path: '/add-endorsement',
            builder: (_, state) {
              final extra = state.extra as Map<String, dynamic>? ?? {};
              return AddEndorsementScreen(
                skillId: extra['skillId'] ?? '',
                mentorName: extra['mentorName'] ?? '',
              );
            },
          ),
          GoRoute(
            path: '/sent-request',
            builder: (_, state) => SentRequestStatusScreen(
              mentorName:
                  (state.extra as Map<String, dynamic>?)?['mentorName'] ??
                      'Expert',
              skillRequested:
                  (state.extra as Map<String, dynamic>?)?['skillRequested'] ??
                      'Skill',
            ),
          ),
          GoRoute(
            path: '/verify-identity',
            builder: (_, __) => const VerifyIdentityScreen(),
          ),
          GoRoute(
            path: '/verify-expertise',
            builder: (_, __) => const VerifyExpertiseScreen(),
          ),
          GoRoute(
            path: '/request-details',
            builder: (_, state) {
              final extra = state.extra as Map<String, dynamic>? ?? {};
              return ConnectionRequestDetailsScreen(
                requesterName: extra['requesterName'] ?? '',
                skillOffered: extra['skillOffered'] ?? '',
                skillRequested: extra['skillRequested'] ?? '',
              );
            },
          ),
          GoRoute(
            path: '/schedule',
            builder: (_, state) {
              final extra = state.extra as Map<String, dynamic>? ?? {};
              return ScheduleSessionScreen(
                mentorName: extra['mentorName'] ?? '',
              );
            },
          ),
          GoRoute(
            path: '/match-success',
            builder: (_, state) {
              final extra = state.extra as Map<String, dynamic>? ?? {};
              return MatchSuccessScreen(
                  mentorName: extra['mentorName'] ?? '');
            },
          ),
          GoRoute(
            path: '/report-issue',
            builder: (_, __) => const ReportIssueScreen(),
          ),
          GoRoute(
            path: '/support-tickets',
            builder: (_, __) => const SupportTicketsScreen(),
          ),
        ],
      );

  String? _guard(BuildContext context, GoRouterState state) {
    final location = state.matchedLocation;
    final isAuthenticated = _authProvider.isAuthenticated;
    final user = _authProvider.user;
    final isLoading = _authProvider.isLoading;

    // Don't redirect while initial auth check is in progress
    if (isLoading) return null;

    // Determine route category — match path or prefix (for param-based routes)
    final isPublic = _publicRoutes.any(
      (r) => location == r || location.startsWith('$r/'),
    );
    final isAdmin = _adminRoutes.any(
      (r) => location == r || location.startsWith('$r/'),
    );

    // ── Unauthenticated ──
    if (!isAuthenticated) {
      if (isPublic) return null;
      return '/login';
    }

    // ── Authenticated ──
    if (isAuthenticated && user != null) {
      // Admin on public or protected route → redirect to admin
      if (user.isAdmin && !isAdmin) {
        return '/admin';
      }

      // Non-admin on admin route → redirect to home
      if (!user.isAdmin && isAdmin) {
        return '/home';
      }

      // Authenticated on public routes → redirect to their landing
      if (location == '/' || location == '/login' || location == '/signup') {
        return '/home';
      }
    }

    return null;
  }
}
