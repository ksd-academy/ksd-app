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
      home: const LoginPage(),
    );
  }
}

const List<String> exams = [
  'UPSC',
  'RPSC RAS',
  '1st Grade',
  '2nd Grade',
  '3rd Grade',
  '4th Grade',
  'REET',
  'CTET',
  'NET JRF',
  'Patwari',
  'Police',
  'SSC',
  'Railway',
  'Bank',
  'NEET',
  'Nursing',
  'CLAT',
  'JEE Main',
  'JEE Advanced',
  'Schooling 6-12',
];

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
      context,
      MaterialPageRoute(builder: (_) => HomePage(name: name)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                '🎓 KSD ACADEMY',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),
              const Text(
                'All Exam • One App',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.brown),
              ),
              const SizedBox(height: 30),
              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: '👤 अपना नाम',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 14),
              TextField(
                controller: mobileController,
                keyboardType: TextInputType.phone,
                maxLength: 10,
                decoration: const InputDecoration(
                  labelText: '📱 Mobile Number',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),
              FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFFF5C542),
                  foregroundColor: const Color(0xFF0B2456),
                  padding: const EdgeInsets.all(16),
                ),
                onPressed: login,
                child: const Text(
                  '🚀 App खोलो',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  final String name;
  const HomePage({super.key, required this.name});

  void openTest(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const TestPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0B2A6B),
        foregroundColor: Colors.white,
        title: const Text('🎓 KSD ACADEMY'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'नमस्ते, $name 👋',
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFFF5C542),
                foregroundColor: const Color(0xFF0B2456),
                padding: const EdgeInsets.all(16),
              ),
              onPressed: () => openTest(context),
              child: const Text(
                '🎯 आज का All One Day Exam',
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              '📚 सभी Exam',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                childAspectRatio: 2.4,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                children: exams.map((exam) {
                  return OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      backgroundColor: Colors.white,
                      side: const BorderSide(
                        color: Color(0xFFF5C542),
                        width: 2,
                      ),
                    ),
                    onPressed: () => openTest(context),
                    child: Text(
                      exam,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF0B2456),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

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
            const Text(
              'भारत का संविधान कब लागू हुआ?',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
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
                  onPressed: () {
                    setState(() {
                      selected = i;
                    });
                  },
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text('${'ABCD'[i]}) ${options[i]}'),
                  ),
                ),
              ),
            if (selected >= 0)
              Text(
                selected == correctAnswer
                    ? '✅ सही जवाब!'
                    : '❌ गलत, सही जवाब A है',
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
