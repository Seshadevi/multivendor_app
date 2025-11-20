import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:user_app/screens/user/user_homepage.dart';

import '../screens/admin/admin_dashboard.dart';
import '../screens/vendor/vendor_dashboard.dart';
// import '../screens/user/user_dashboard.dart';

class RoleRedirect extends StatelessWidget {
  final String uid;
  const RoleRedirect({super.key, required this.uid});

  Future<String> _getUserRole() async {
    final doc = await FirebaseFirestore.instance.collection('users').doc(uid).get();
    return doc['role'];
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<String>(
      future: _getUserRole(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(body: Center(child: CircularProgressIndicator()));
        }
        if (!snapshot.hasData) {
          return const Scaffold(body: Center(child: Text('Error: No role found')));
        }

        switch (snapshot.data) {
          case 'admin':
            return const AdminDashboard();
          case 'vendor':
            return const VendorDashboard();
          case 'user':
            return const UserDashboard();
          default:
            return const Scaffold(body: Center(child: Text('Invalid role')));
        }
      },
    );
  }
}
