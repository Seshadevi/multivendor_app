import 'package:flutter/material.dart';
import 'package:user_app/auth/login_screen.dart';
import 'package:user_app/screens/user/products_page.dart';
// import 'product_list.dart';
// import '../auth/login_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:user_app/screens/user/profile.dart';

class UserDashboard extends StatefulWidget {
  const UserDashboard({super.key});

  @override
  State<UserDashboard> createState() => _UserDashboardState();
}

class _UserDashboardState extends State<UserDashboard> {
  int _index = 0;
  final _screens = [
    const ProductListScreen(),
    const ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.store), label: "Shop"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}

// class UserProfileScreen extends StatelessWidget {
//   const UserProfileScreen({super.key});

//   Future<void> _logout(BuildContext context) async {
//     await FirebaseAuth.instance.signOut();
//     Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LoginScreen()));
//   }

//   @override
//   Widget build(BuildContext context) {
//     final user = FirebaseAuth.instance.currentUser;
//     return Scaffold(
//       appBar: AppBar(title: const Text("User Profile")),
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
