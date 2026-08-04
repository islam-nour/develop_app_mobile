import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart'; // مهم جدًا
import 'package:firebase_auth/firebase_auth.dart';
import '../screen/login_page.dart';
import '../screen/sign_up_page.dart';
import 'home_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized(); // يجب قبل أي async
  await Firebase.initializeApp(); // تهيئة Firebase
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Journey App',
      debugShowCheckedModeBanner: false,
      initialRoute: FirebaseAuth.instance.currentUser != null
          ? '/home'
          : '/login', // تحديد الصفحة الأولى بناءً على حالة تسجيل الدخول
      routes: {
        '/login': (context) => LoginPage(),
        '/signup': (context) => SignUpPage(),
        '/home': (context) => HomePage(), // صفحة رئيسية حقيقية
      },
    );
  }
}
