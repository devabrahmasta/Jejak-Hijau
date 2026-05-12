



import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'app/router.dart';
import 'app/theme.dart';
import 'core/constants/api_constants.dart';



import 'package:flutter_gen/gen_l10n/app_localizations.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();


  await Supabase.initialize(
    url: ApiConstants.supabaseUrl,
    anonKey: ApiConstants.supabaseAnonKey,
    // TODO: aktifkan realtime jika diperlukan

  );

  runApp(

    const ProviderScope(
      child: JejakHijauApp(),
    ),
  );
}

class JejakHijauApp extends ConsumerWidget {
  const JejakHijauApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);

    return MaterialApp.router(

      title: 'Pemantauan Hutan Digital',
      debugShowCheckedModeBanner: false,


      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,


      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('id'), // Bahasa Indonesia (default)
        Locale('en'), // English
      ],
      locale: const Locale('id'),


      routerConfig: router,
    );
  }
}
