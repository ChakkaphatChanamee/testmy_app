import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white, // กำหนดพื้นหลังตรงนี้แทน Scaffold
      child: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // รูปโปรไฟล์
                const CircleAvatar(
                  radius: 60,
                  backgroundImage: AssetImage('lib/images/cartoonp.jpg'),
                ),
                const SizedBox(height: 20),

                // ชื่อผู้ใช้
                const Text(
                  "Chakkaphat Chanamee",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                const Text(
                  "s6703052411163@email.kmutnb.ac.th",
                  style: TextStyle(fontSize: 18, color: Colors.grey),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 30),

                // ปุ่มลิงก์โซเชียล
                _SocialButton(
                  label: "facebook.com/Teamz chakkaphat",
                  icon: Icons.facebook,
                  onPressed: () => print("Facebook pressed"),
                ),
                const SizedBox(height: 12),
                _SocialButton(
                  label: "instagram.com/TCC_Teamz",
                  icon: Icons.camera_alt_outlined,
                  onPressed: () => print("Instagram pressed"),
                ),
                const SizedBox(height: 12),
                _SocialButton(
                  label: "CoCowshop.com/Mlikcopy.official",
                  icon: Icons.link,
                  onPressed: () => print("Website pressed"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SocialButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onPressed;

  const _SocialButton({
    required this.label,
    required this.icon,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: Icon(icon, color: Colors.white),
        label: Text(
          label,
          style: const TextStyle(fontSize: 16, color: Colors.white),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color.fromARGB(255, 236, 95, 213),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        ),
      ),
    );
  }
}
