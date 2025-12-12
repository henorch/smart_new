import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';
import 'package:smartnews/component/Theme.dart';
import 'package:smartnews/component/bottomnavigator.dart';
import 'package:smartnews/firebase_options.dart';
import 'package:smartnews/models/new_model.dart';
import 'package:smartnews/provider/ThemeProvider.dart';
import 'package:smartnews/provider/newprovider.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await Hive.initFlutter();
  Hive.registerAdapter(NewsModelAdapter());

  await Hive.openBox<NewsModel>('newmodel');

  await Hive.openBox<NewsModel>('sport');

  await Hive.openBox<NewsModel>('politics');
  await Hive.openBox('setting');

  runApp(
    MultiProvider(providers: 
     [ 
    ChangeNotifierProvider(create: (_) => Newprovider()),
    ChangeNotifierProvider(create: (_) => Themeprovider()),
    ],
    child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<Themeprovider>(context);

    final ThemeData currentTheme = themeProvider.isDark
        ? AppTheme.darkTheme
        : AppTheme.lightTheme;

    return AnimatedTheme(
      data: currentTheme,
      duration: const Duration(milliseconds: 400),    
      curve: Curves.easeInOut,                        
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode:
            themeProvider.isDark ? ThemeMode.dark : ThemeMode.light,
        home: const BottomNavigator(),
      ),
    );
  }
}

