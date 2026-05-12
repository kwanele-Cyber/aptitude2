import 'package:flutter/material.dart';
import 'core/routing/app_router.dart';
import 'core/theme/app_theme.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'features/auth/presentation/providers/auth_provider.dart';
import 'features/exchange/presentation/providers/exchange_provider.dart';
import 'features/exchange/presentation/providers/endorsement_provider.dart';
import 'features/exchange/presentation/providers/match_provider.dart';
import 'features/exchange/presentation/providers/session_provider.dart';
import 'features/exchange/presentation/providers/agreement_provider.dart';
import 'features/profile/presentation/providers/profile_provider.dart';
import 'features/profile/presentation/providers/notification_provider.dart';
import 'features/trust/presentation/providers/review_provider.dart';
import 'features/progress/presentation/providers/progress_provider.dart';
import 'features/chat/presentation/providers/chat_provider.dart';
import 'features/admin/presentation/providers/admin_provider.dart';
import 'features/support/presentation/providers/support_provider.dart';
import 'features/ai/presentation/providers/ai_provider.dart';
import 'features/location/presentation/providers/location_provider.dart';
import 'injection_container.dart' as di;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await di.init();
  runApp(const AptitudeApp());
}

class AptitudeApp extends StatelessWidget {
  const AptitudeApp({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = di.sl<AuthProvider>();

    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: authProvider..checkAuthState()),
        ChangeNotifierProvider(create: (_) => di.sl<ExchangeProvider>()..loadSkills()),
        ChangeNotifierProvider(create: (_) => di.sl<EndorsementProvider>()),
        ChangeNotifierProvider(create: (_) => di.sl<MatchProvider>()..loadRequests('u1')..loadDailyMatches('u1')),
        ChangeNotifierProvider(create: (_) => di.sl<SessionProvider>()),
        ChangeNotifierProvider(create: (_) => di.sl<AgreementProvider>()),
        ChangeNotifierProvider(create: (_) => di.sl<ReviewProvider>()..loadReviews('u1')),
        ChangeNotifierProvider(create: (_) => di.sl<ProgressProvider>()..loadMilestones('u1')),
        ChangeNotifierProvider(create: (_) => di.sl<NotificationProvider>()..loadNotifications('u1')),
        ChangeNotifierProvider(create: (_) => di.sl<ProfileProvider>()..loadProfile('u1')),
        ChangeNotifierProvider(create: (_) => di.sl<ChatProvider>()..loadConversations('u1')),
        ChangeNotifierProvider(create: (_) => di.sl<AdminProvider>()..loadMetrics()..loadPendingReports()..loadAuditLogs()),
        ChangeNotifierProvider(create: (_) => di.sl<SupportProvider>()..loadMyReports('u1')),
        ChangeNotifierProvider(create: (_) => di.sl<AiProvider>()),
        ChangeNotifierProvider(create: (_) => di.sl<LocationProvider>()..loadLocation()),
      ],
      child: MaterialApp.router(
        title: 'Aptitude Skill Exchange',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        routerConfig: AppRouter(authProvider: authProvider).router,
      ),
    );
  }
}
