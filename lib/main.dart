import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/di/injection.dart';
import 'core/theme/app_theme.dart';
import 'presentation/blocs/scanner/scanner_bloc.dart';
import 'presentation/blocs/logs/logs_bloc.dart';
import 'presentation/screens/scanner/scanner_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  setupDependencies();
  runApp(const NdsTestApp());
}

class NdsTestApp extends StatelessWidget {
  const NdsTestApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<ScannerBloc>(create: (_) => getIt<ScannerBloc>()),
        BlocProvider<LogsBloc>(create: (_) => getIt<LogsBloc>()),
      ],
      child: MaterialApp(
        title: 'NDS Test App',
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.system,
        debugShowCheckedModeBanner: false,
        home: const ScannerScreen(),
      ),
    );
  }
}
