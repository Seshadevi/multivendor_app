import 'package:flutter/material.dart';
import 'package:user_app/auth/login_screen.dart';
import 'package:user_app/screens/vendor/add_products.dart';
import 'package:user_app/screens/vendor/profile.dart';
// import 'add_product.dart';
import 'view_products.dart';
// import '../auth/login_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';

class VendorDashboard extends StatefulWidget {
  const VendorDashboard({super.key});

  @override
  State<VendorDashboard> createState() => _VendorDashboardState();
}

class _VendorDashboardState extends State<VendorDashboard> {
  int _index = 0;
  final _screens = [
    const ViewProductsScreen(),
    const AddProductScreen(),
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
          BottomNavigationBarItem(icon: Icon(Icons.list), label: "Products"),
          BottomNavigationBarItem(icon: Icon(Icons.add), label: "Add Product"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}

// class VendorProfileScreen extends StatelessWidget {
//   const VendorProfileScreen({super.key});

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
//       appBar: AppBar(title: const Text("Vendor Profile")),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Text("Email: ${user?.email ?? ''}"),
//             const SizedBox(height: 20),
//             ElevatedButton(
//               onPressed: () => _logout(context),
//               child: const Text("Logout"),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
