import 'package:flutter/material.dart';
import 'package:nile_store/main.dart';
import 'settings_page.dart';
import 'my_orders.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 30),

            /// Avatar
            CircleAvatar(
              radius: 45,
              backgroundColor:
                  Theme.of(context).colorScheme.onSurface,
              child: Icon(
                Icons.person,
                size: 50,
                color:
                    Theme.of(context).scaffoldBackgroundColor,
              ),
            ),

            const SizedBox(height: 15),

            /// Name
            Text(
              FirebaseAuth.instance.currentUser
                      ?.displayName ??
                  "User",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w500,
                color: Theme.of(context)
                    .textTheme
                    .bodyLarge
                    ?.color,
              ),
            ),

            const SizedBox(height: 30),

            /// My Orders
            buildItem(
              context: context,
              icon: Icons.shopping_bag_outlined,
              text: "My Orders",
              color: Colors.purple,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        const MyOrdersPage(),
                  ),
                );
              },
            ),

            /// Settings
            buildItem(
              context: context,
              icon: Icons.settings,
              text: "Settings",
              color: Colors.blue,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        const SettingsPage(),
                  ),
                );
              },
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

  /// Logout Function
  void logout(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          title: const Text("Confirm Logout"),
          content: const Text(
            "Are you sure you want to log out?",
          ),
          actions: [

            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Cancel"),
            ),

            TextButton(
              onPressed: () {
                Navigator.pop(context);

                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        const LoginScreen(),
                  ),
                  (route) => false,
                );
              },
              child: const Text(
                "Logout",
                style: TextStyle(
                  color: Colors.red,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  /// Item Widget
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
        margin: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 10,
        ),
        padding:
            const EdgeInsets.symmetric(horizontal: 15),
        height: 70,
        decoration: BoxDecoration(
          color: isLogout
              ? Colors.red.withOpacity(0.1)
              : Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(15),

          border: Border.all(
            color: Theme.of(context)
                .dividerColor
                .withOpacity(0.1),
          ),
        ),
        child: Row(
          children: [

            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withOpacity(0.15),
                borderRadius:
                    BorderRadius.circular(10),
              ),
              child: Icon(
                icon,
                color: color,
              ),
            ),

            const SizedBox(width: 15),

            Text(
              text,
              style: TextStyle(
                fontSize: 16,
                color: isLogout
                    ? Colors.red
                    : Theme.of(context)
                        .textTheme
                        .bodyMedium
                        ?.color,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}