import 'package:flutter/material.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // โทนสีร้านนม
    const Color cream = Color(0xFFFFF7E9);
    const Color milk = Colors.white;
    const Color blue = Color(0xFF2F66F6);
    const Color navy = Color(0xFF233B86);
    const Color textPrimary = Color(0xFF222222);
    const Color textSecondary = Color(0xFF8A8D97);

    return Scaffold(
      backgroundColor: cream,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // ---------- HERO ----------
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: milk,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x1A000000),
                      blurRadius: 18,
                      offset: Offset(0, 8),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    // โลโก้/รูปโปรดักต์
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.asset(
                        'lib/images/milk.png', // โลโก้/รูปแก้วนม
                        width: 90,
                        height: 90,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(width: 16),
                    // ข้อความ
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "CoCowMILK shop",
                            style: TextStyle(
                              color: navy,
                              fontWeight: FontWeight.w800,
                              fontSize: 24,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            "นมสดโคขาว พาสเจอร์ไรส์สดใหม่ทุกวัน\nหวานน้อย วัตถุดิบธรรมชาติ 100%",
                            style: TextStyle(
                              color: textSecondary,
                              height: 1.35,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // ---------- HIGHLIGHT PRODUCTS ----------
              Text(
                "เมนูแนะนำวันนี้",
                style: TextStyle(
                  color: textPrimary,
                  fontWeight: FontWeight.w700,
                  fontSize: 18,
                ),
              ),
              const SizedBox(height: 12),

              // ปรับความสูง+layout ให้ไม่ overflow
              SizedBox(
                height: 160,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: const [
                    _ProductCard(
                      title: "นมสดออริจินัล",
                      subtitle: "หวานน้อย",
                      price: "35฿",
                    ),
                    _ProductCard(
                      title: "โกโก้นมสด",
                      subtitle: "เข้มข้น",
                      price: "45฿",
                    ),
                    _ProductCard(
                      title: "สตรอว์เบอร์รี่มิลค์",
                      subtitle: "หอมผลไม้",
                      price: "45฿",
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 160,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: const [
                    _ProductCard(
                      title: "นมสดชาไทย",
                      subtitle: "หวานน้อย",
                      price: "45฿",
                    ),
                    _ProductCard(
                      title: "ชาเขียวนมสด",
                      subtitle: "เข้มข้น",
                      price: "50฿",
                    ),
                    _ProductCard(
                      title: "บลูเบอร์รี่มิลค์",
                      subtitle: "หอมผลไม้",
                      price: "45฿",
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // ---------- FEATURES ----------
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: milk,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: const [
                    Expanded(
                      child: _Feature(
                        icon: Icons.local_shipping_outlined,
                        title: "จัดส่งรวดเร็ว",
                        text: "ภายใน 2 ชม.*",
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: _Feature(
                        icon: Icons.verified_outlined,
                        title: "สดใหม่ทุกวัน",
                        text: "คุมคุณภาพเข้ม",
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: _Feature(
                        icon: Icons.health_and_safety_outlined,
                        title: "ปลอดภัย",
                        text: "พาสเจอร์ไรส์",
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // ---------- CTA ----------
              ElevatedButton(
                onPressed: () {
                  // ไปหน้า Home/Shop (กำหนด route '/home' ไว้ใน MaterialApp)
                  Navigator.pushReplacementNamed(context, '/home');
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: blue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 0,
                ),
                child: const Text(
                  "เริ่มสั่งซื้อเลย",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------- Widgets ย่อย ----------

class _ProductCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String price;

  const _ProductCard({
    required this.title,
    required this.subtitle,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(12), // ลด padding เล็กน้อยกันล้น
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // (เอา emoji ออกเรียบร้อย)
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: const TextStyle(color: Color(0xFF8A8D97), fontSize: 12),
          ),
          const Spacer(),
          Row(
            children: [
              Text(
                price,
                style: const TextStyle(
                  color: Color(0xFF233B86),
                  fontWeight: FontWeight.w800,
                  fontSize: 16,
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0xFF2F66F6),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.add, color: Colors.white, size: 16),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Feature extends StatelessWidget {
  final IconData icon;
  final String title;
  final String text;
  const _Feature({required this.icon, required this.title, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          height: 42,
          width: 42,
          decoration: BoxDecoration(
            color: const Color(0xFFEFF3FF),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: const Color(0xFF2F66F6)),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                ),
              ),
              Text(
                text,
                style: const TextStyle(color: Color(0xFF8A8D97), fontSize: 12),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
