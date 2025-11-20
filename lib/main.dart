import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:user_app/auth/login_screen.dart';
import 'package:user_app/screens/user/user_homepage.dart';
// import 'screens/auth/login_screen.dart';
import 'screens/admin/admin_dashboard.dart';
import 'screens/vendor/vendor_dashboard.dart';
// import 'screens/user/user_dashboard.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  Future<Widget> _checkUserRole() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return const LoginScreen();

    final snap = await FirebaseFirestore.instance.collection('users').doc(user.uid).get();
    final role = snap.data()?['role'];

    if (role == 'admin') return const AdminDashboard();
    if (role == 'vendor') return const VendorDashboard();
    return const UserDashboard();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Multivendor App',
      debugShowCheckedModeBanner: false,
      home: FutureBuilder<Widget>(
        future: _checkUserRole(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Scaffold(body: Center(child: CircularProgressIndicator()));
          } else if (snapshot.hasError) {
            return Scaffold(body: Center(child: Text('Error: ${snapshot.error}')));
          } else {
            return snapshot.data!;
          }
        },
      ),
    );
  }
}
