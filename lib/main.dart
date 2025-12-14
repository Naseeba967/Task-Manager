
import 'package:flutter/material.dart';
import 'package:task_manager/screen/login_screen.dart';
import 'package:task_manager/screen/splash_screen.dart';
import 'firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';

void main()  {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {


  bool _initialized = false;
   @override
  void initState() {
    super.initState();
    _initializeFirebase();
  }
    Future<void> _initializeFirebase() async {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform
    );
    setState(() => _initialized = true);
  }
  @override
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {

if(_initialized){


  return MaterialApp(
        home: Scaffold(
          body: Center(child: CircularProgressIndicator()),
        ),
      );
}
    
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.light,
      darkTheme:ThemeData.light(),
        theme: ThemeData.light().copyWith(
    scaffoldBackgroundColor: Colors.grey,
       colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
  ),
      
      routes: {
  '/login': (context) => LoginScreen(),
},
      title: 'Task Manager',
     
      home: SplashScreen(),
    );
  }
}
