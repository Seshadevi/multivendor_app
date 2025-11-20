import 'package:flutter/material.dart';
import 'package:user_app/auth/login_screen.dart';
import 'package:user_app/screens/admin/profile.dart';
import 'view_vendors.dart';
import 'view_products.dart';
import 'view_users.dart';
// import '../auth/login_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AdminDashboard extends StatefulWidget {
  const AdminDashboard({super.key});

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  int _index = 0;

  final _screens = const [
    ViewVendorsScreen(),
    ViewProductsScreen(),
    ViewUsersScreen(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_index],
      bottomNavigationBar: BottomNavigationBar(
  currentIndex: _index,
  onTap: (i) => setState(() => _index = i),
  selectedItemColor: Colors.pink,      // Label + icon color when selected
  unselectedItemColor: Colors.grey,    // Label + icon color when unselected
  items: const [
    BottomNavigationBarItem(icon: Icon(Icons.store), label: "Vendors"),
    BottomNavigationBarItem(icon: Icon(Icons.inventory), label: "Products"),
    BottomNavigationBarItem(icon: Icon(Icons.people), label: "Users"),
    BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
  ],
),

    );
  }
}

// class AdminProfileScreen extends StatelessWidget {
//   const AdminProfileScreen({super.key});

//   Future<void> _logout(BuildContext context) async {
//     await FirebaseAuth.instance.signOut();
//     Navigator.pushReplacement(
//       context,
//       MaterialPageRoute(builder: (_) => const LoginScreen()),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final user = FirebaseAuth.instance.currentUser;
//     return Scaffold(
//       appBar: AppBar(title: const Text("Admin Profile")),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Text("Email: ${user?.email ?? ''}"),
//             const SizedBox(height: 20),
//             ElevatedButton(onPressed: () => _logout(context), child: const Text("Logout")),
//           ],
//         ),
//       ),
//     );
//   }
// }
