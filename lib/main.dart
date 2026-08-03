import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'cover.dart';
import 'fetch/fetch_japanese.dart';
import 'scalable/bloc_provider.dart';
import 'scalable/timeline/timeline.dart';
import 'search/search_model.dart';
import 'serverpod_client.dart';
import 'package:flutter/services.dart';
import 'utils/theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeServerpodClient();

  // Enable modern edge-to-edge system bars on Android to avoid deprecated APIs.
  // See: SystemUiMode.edgeToEdge (Flutter 3.13+) which maps to WindowInsetsController on Android.
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      systemNavigationBarColor: Colors.transparent,
      systemNavigationBarDividerColor: Colors.transparent,
      systemNavigationBarContrastEnforced: false,
    ),
  );

  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
  }

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => FetchJapaneseRepository()),
        ChangeNotifierProvider(create: (_) => SearchModel()),
      ],
      child: BlocProvider(
        t: Timeline(Theme.of(context).platform),
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Chronomap in Maritime',
          theme: ThemeData(
            textTheme: GoogleFonts.tsukimiRoundedTextTheme(
              Theme.of(context).textTheme,
            ),
            appBarTheme: TokyoLogTheme.appBarTheme,

            colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
            useMaterial3: true,
          ),

          home: const CoverPage(),
        ),
      ),
    );
  }
}
