import 'dart:async';
import 'package:flutter/material.dart';

void main() {
  runApp(const KsdApp());
}

class KsdApp extends StatelessWidget {
  const KsdApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'KSD Academy',
      theme: ThemeData(
        colorSchemeSeed: const Color(0xFF0B2A6B),
        scaffoldBackgroundColor: const Color(0xFFFFF8E7),
        useMaterial3: true,
      ),
      home: const SectionPage(),
    );
  }
}

const List<String> exams = [
  'UPSC', 'RPSC RAS', '1st Grade', '2nd Grade', '3rd Grade',
  '4th Grade', 'REET', 'CTET', 'NET JRF', 'Patwari', 'Police',
  'SSC', 'Railway', 'Bank', 'NEET', 'Nursing', 'CLAT',
  'JEE Main', 'JEE Advanced', 'Schooling 6-12',
];

// ===== LOGO =====
class KsdLogo extends StatelessWidget {
  const KsdLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 110,
          height: 110,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              colors: [Color(0xFF0B2A6B), Color(0xFF7B1FA2), Color(0xFFF5C542)],
            ),
          ),
          child: const Center(
            child: Text('🦅', style: TextStyle(fontSize: 52)),
          ),
        ),
        const SizedBox(height: 10),
        const Text(
          'KSD ACADEMY',
          style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Color(0xFF0B2A6B)),
        ),
        const Text('All Exam • One App', style: TextStyle(fontSize: 16, color: Colors.brown)),
      ],
    );
  }
}

// ===== SLIDE / BANNER =====
class BannerSlider extends StatefulWidget {
  const BannerSlider({super.key});

  @override
  State<BannerSlider> createState() => _BannerSliderState();
}

class _BannerSliderState extends State<BannerSlider> {
  final PageController controller = PageController();
  Timer? timer;
  int page = 0;

  final List<(String, Color)> slides = const [
    ('🎯 Roz All One Day Exam', Color(0xFF0B2A6B)),
    ('📚 20 Exam, Ek Hi App', Color(0xFF7B1FA2)),
    ('🏆 REET • Police • SSC • RAS', Color(0xFF00897B)),
    ('🦅 KSD Academy, Safalta Pakki', Color(0xFFEF6C00)),
  ];

  @override
  void initState() {
    super.initState();
    timer = Timer.periodic(const Duration(seconds: 3), (_) {
      if (!mounted) return;
      page = (page + 1) % slides.length;
      controller.animateToPage(page,
          duration: const Duration(milliseconds: 500), curve: Curves.easeInOut);
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 110,
          child: PageView.builder(
            controller: controller,
            itemCount: slides.length,
            onPageChanged: (i) => setState(() => page = i),
            itemBuilder: (_, i) => Container(
              margin: const EdgeInsets.symmetric(horizontal: 4),
              decoration: BoxDecoration(
                color: slides[i].$2,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Center(
                child: Text(
                  slides[i].$1,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                      color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            slides.length,
            (i) => Container(
              margin: const EdgeInsets.symmetric(horizontal: 3),
              width: page == i ? 18 : 8,
              height: 8,
              decoration: BoxDecoration(
                color: page == i ? const Color(0xFFF5C542) : Colors.grey.shade400,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ===== PEHLA PAGE: DO ALAG SECTION =====
class SectionPage extends StatelessWidget {
  const SectionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const KsdLogo(),
              const SizedBox(height: 22),
              const BannerSlider(),
              const SizedBox(height: 26),
              FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFF0B2A6B),
                  padding: const EdgeInsets.all(22),
                ),
                onPressed: () => Navigator.push(
                    context, MaterialPageRoute(builder: (_) => const LoginPage())),
                child: const Text('🎓 STUDENT SECTION',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              ),
              const SizedBox(height: 18),
              FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFFF5C542),
                  foregroundColor: const Color(0xFF0B2456),
                  padding: const EdgeInsets.all(22),
                ),
                onPressed: () => Navigator.push(
                    context, MaterialPageRoute(builder: (_) => const StaffLoginPage())),
                child: const Text('👔 KARMCHARI SECTION',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              ),
              const SizedBox(height: 16),
              const Text('CEO • Head • Manager • HR • Teacher • Staff',
                  textAlign: TextAlign.center, style: TextStyle(color: Colors.grey)),
            ],
          ),
        ),
      ),
    );
  }
}

// ===== KARMCHARI LOGIN =====
class StaffLoginPage extends StatefulWidget {
  const StaffLoginPage({super.key});

  @override
  State<StaffLoginPage> createState() => _StaffLoginPageState();
}

class _StaffLoginPageState extends State<StaffLoginPage> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void login() {
    final String email = emailController.text.trim().toLowerCase();
    final String password = passwordController.text.trim();
    if (!email.contains('@') || password.length < 4) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Sahi email aur password dalo')),
      );
      return;
    }
    final String role = email == 'malidineshnirala@gmail.com' ? 'CEO' : 'Karmchari';
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => StaffDashboard(role: role, email: email)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0B2A6B),
        foregroundColor: Colors.white,
        title: const Text('👔 Karmchari Login'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const KsdLogo(),
            const SizedBox(height: 28),
            TextField(
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                  labelText: '📧 Email', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                  labelText: '🔒 Password', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 18),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFFF5C542),
                foregroundColor: const Color(0xFF0B2456),
                padding: const EdgeInsets.all(16),
              ),
              onPressed: login,
              child: const Text('🚀 Login Karo',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }
}

// ===== KARMCHARI DASHBOARD =====
class StaffDashboard extends StatelessWidget {
  final String role;
  final String email;
  const StaffDashboard({super.key, required this.role, required this.email});

  @override
  Widget build(BuildContext context) {
    final List<(String, Color)> items = [
      ('👥 Karmchari\n25', Colors.purple),
      ('🎓 Students\n1 Lakh tak', Colors.pink),
      ('✅ Attendance', Colors.green),
      ('🏖️ Chhutti Approval', Colors.orange),
      ('💰 Payslip', Colors.teal),
      ('📊 Report', Colors.indigo),
      ('📢 Notice', Colors.deepOrange),
      ('➕ Jodo / Edit / Hatao', Colors.red),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0B2A6B),
        foregroundColor: Colors.white,
        title: Text('🦅 KSD • $role Dashboard'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Namaste, $role 👋',
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            Text(email, style: const TextStyle(color: Colors.grey)),
            const SizedBox(height: 10),
            const BannerSlider(),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                  color: const Color(0xFF0B2A6B),
                  borderRadius: BorderRadius.circular(14)),
              child: const Text('Final Approval: Manager → HR → Head → CEO',
                  style: TextStyle(color: Color(0xFFF5C542), fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 14),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 1.35,
                children: items
                    .map((item) => FilledButton(
                          style: FilledButton.styleFrom(
                            backgroundColor: item.$2,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16)),
                          ),
                          onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('${item.$1} : agle step me chalega'))),
                          child: Text(item.$1,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                  fontSize: 17, fontWeight: FontWeight.bold)),
                        ))
                    .toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ===== STUDENT LOGIN =====
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController mobileController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    mobileController.dispose();
    super.dispose();
  }

  void login() {
    final String name = nameController.text.trim();
    final String mobile = mobileController.text.trim();
    if (name.isEmpty || mobile.length < 10) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('नाम और सही mobile number डालो')),
      );
      return;
    }
    Navigator.pushReplacement(
        context, MaterialPageRoute(builder: (_) => HomePage(name: name)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0B2A6B),
        foregroundColor: Colors.white,
        title: const Text('🎓 Student Section'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const KsdLogo(),
            const SizedBox(height: 24),
            const BannerSlider(),
            const SizedBox(height: 24),
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                  labelText: '👤 अपना नाम', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: mobileController,
              keyboardType: TextInputType.phone,
              maxLength: 10,
              decoration: const InputDecoration(
                  labelText: '📱 Mobile Number', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 10),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFFF5C542),
                foregroundColor: const Color(0xFF0B2456),
                padding: const EdgeInsets.all(16),
              ),
              onPressed: login,
              child: const Text('🚀 App खोलो',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }
}

// ===== STUDENT HOME =====
class HomePage extends StatelessWidget {
  final String name;
  const HomePage({super.key, required this.name});

  void openTest(BuildContext context) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => const TestPage()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0B2A6B),
        foregroundColor: Colors.white,
        title: const Text('🦅 KSD ACADEMY'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('नमस्ते, $name 👋',
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            const BannerSlider(),
            const SizedBox(height: 14),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFFF5C542),
                foregroundColor: const Color(0xFF0B2456),
                padding: const EdgeInsets.all(16),
              ),
              onPressed: () => openTest(context),
              child: const Text('🎯 आज का All One Day Exam',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 16),
            const Text('📚 सभी Exam',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                childAspectRatio: 2.4,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                children: exams
                    .map((exam) => OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            backgroundColor: Colors.white,
                            side: const BorderSide(color: Color(0xFFF5C542), width: 2),
                          ),
                          onPressed: () => openTest(context),
                          child: Text(exam,
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF0B2456))),
                        ))
                    .toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ===== DAILY TEST =====
class TestPage extends StatefulWidget {
  const TestPage({super.key});

  @override
  State<TestPage> createState() => _TestPageState();
}

class _TestPageState extends State<TestPage> {
  int selected = -1;
  static const int correctAnswer = 0;
  static const List<String> options = [
    '26 जनवरी 1950',
    '15 अगस्त 1947',
    '26 नवंबर 1949',
    '2 अक्टूबर 1950',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('📋 Daily Test')),
      body: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('भारत का संविधान कब लागू हुआ?',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            for (int i = 0; i < options.length; i++)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    backgroundColor: selected < 0
                        ? Colors.white
                        : i == correctAnswer
                            ? Colors.green.shade100
                            : selected == i
                                ? Colors.red.shade100
                                : Colors.white,
                    padding: const EdgeInsets.all(16),
                  ),
                  onPressed: () => setState(() => selected = i),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text('${'ABCD'[i]}) ${options[i]}'),
                  ),
                ),
              ),
            if (selected >= 0)
              Text(
                selected == correctAnswer ? '✅ सही जवाब!' : '❌ गलत, सही जवाब A है',
                style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
              ),
          ],
        ),
      ),
    );
  }
}
