import 'package:flutter/material.dart';
import 'package:nile_store/main.dart'; // 👈 تأكد إن ده فيه صفحة اللوجين

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 30),

            /// Avatar
            const CircleAvatar(
              radius: 45,
              backgroundColor: Colors.black,
              child: Icon(Icons.person, size: 50, color: Colors.white),
            ),

            const SizedBox(height: 15),

            /// Name
            const Text(
              "username",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w500,
              ),
            ),

            const SizedBox(height: 30),

            /// My Orders
            buildItem(
              context: context,
              icon: Icons.shopping_bag_outlined,
              text: "My Orders",
              color: Colors.purple,
            ),

            /// Settings
            buildItem(
              context: context,
              icon: Icons.settings,
              text: "Settings",
              color: Colors.blue,
            ),

            /// Logout
            buildItem(
              context: context,
              icon: Icons.logout,
              text: "Logout",
              color: Colors.red,
              isLogout: true,
              onTap: () {
                logout(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  /// 🔥 Logout Function
  void logout(BuildContext context) {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (context) => const LoginScreen(), // 👈 غيرها لو اسم صفحة اللوجين مختلف
      ),
      (route) => false,
    );
  }

  /// 🔘 Item Widget
  Widget buildItem({
    required BuildContext context,
    required IconData icon,
    required String text,
    required Color color,
    VoidCallback? onTap,
    bool isLogout = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        padding: const EdgeInsets.symmetric(horizontal: 15),
        height: 70,
        decoration: BoxDecoration(
          color: isLogout ? Colors.red.withOpacity(0.1) : Colors.white,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withOpacity(0.2),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: color),
            ),
            const SizedBox(width: 15),
            Text(
              text,
              style: TextStyle(
                fontSize: 16,
                color: isLogout ? Colors.red : Colors.black,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}