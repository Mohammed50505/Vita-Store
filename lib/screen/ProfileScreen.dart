import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:vita_store/screen/LoginScreen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "حسابي",
          style: GoogleFonts.tajawal(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 30),

            // Avatar
            const CircleAvatar(
              radius: 60,
              backgroundColor: Color(0xFFFAD0C9),
              child: Icon(
                Icons.person,
                size: 60,
                color: Colors.white,
              ),
            ),

            const SizedBox(height: 20),

            // Name
            Text(
              "اسم المستخدم",
              style: GoogleFonts.tajawal(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            // Email
            Text(
              "user@email.com",
              style: GoogleFonts.tajawal(color: Colors.grey),
            ),

            const SizedBox(height: 30),

            // Items
            _buildItem(Icons.shopping_bag_outlined, "طلباتي"),
            _buildItem(Icons.favorite_border, "المفضلة"),
            _buildItem(Icons.location_on_outlined, "العناوين"),
            _buildItem(Icons.notifications_outlined, "الإشعارات"),
            _buildItem(Icons.settings_outlined, "الإعدادات"),
            _buildItem(Icons.help_outline, "المساعدة والدعم"),

            const SizedBox(height: 20),

            // Logout
            TextButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const LoginScreen(),
                  ),
                );
              },
              child: Text(
                "تسجيل خروج",
                style: GoogleFonts.tajawal(
                  color: Colors.red,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildItem(IconData icon, String title) {
    return ListTile(
      leading: Icon(icon),
      title: Text(
        title,
        style: GoogleFonts.tajawal(),
      ),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: () {},
    );
  }
}