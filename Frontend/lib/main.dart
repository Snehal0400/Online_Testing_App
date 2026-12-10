
import 'package:flutter/material.dart';
import 'screens/login_screen.dart';

void main() {
  runApp(const OnlineTestingApp());
}

const forest = Color(0xFF344B3D);
const ivory = Color(0xFFF6F1E7);
const sage = Color(0xFFDCE5D3);
const terracotta = Color(0xFFD98262);
const ink = Color(0xFF292E29);
const muted = Color(0xFF85877F);

class OnlineTestingApp extends StatelessWidget {
  const OnlineTestingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'StudySpace',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: ivory,
        colorScheme: ColorScheme.fromSeed(
          seedColor: forest,
          primary: forest,
          surface: ivory,
        ),
        fontFamily: 'Roboto',
      ),
      home: LoginScreen(
  homeScreen: const MainScreen(),
),
    );
  }
}

class TestItem {
  final String title;
  final String subject;
  final String questions;
  final String duration;
  final String level;
  final Color color;

  const TestItem(
    this.title,
    this.subject,
    this.questions,
    this.duration,
    this.level,
    this.color,
  );
}

const tests = [
  TestItem('Programming Fundamentals', 'Computer Science',
      '20 Questions', '30 min', 'Beginner', sage),
  TestItem('Data Structures', 'Computer Science',
      '25 Questions', '40 min', 'Intermediate', Color(0xFFF0DCCF)),
  TestItem('Database Systems', 'Computer Science',
      '15 Questions', '20 min', 'Beginner', Color(0xFFE8E1C9)),
  TestItem('Computer Networks', 'Computer Science',
      '20 Questions', '30 min', 'Intermediate', sage),
];

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int selectedTab = 0;
  String search = '';

  void openTest(TestItem test) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => InstructionsScreen(test: test),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      dashboard(),
      testCatalogue(),
      resultsPage(),
      profilePage(),
    ];

    return Scaffold(
      body: SafeArea(child: pages[selectedTab]),
      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color(0xFFFFFCF6),
        indicatorColor: sage,
        selectedIndex: selectedTab,
        onDestinationSelected: (i) {
          setState(() => selectedTab = i);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book),
            label: 'Tests',
          ),
          NavigationDestination(
            icon: Icon(Icons.bar_chart_outlined),
            selectedIcon: Icon(Icons.bar_chart),
            label: 'Results',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  Widget heading(String title, String subtitle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title,
            style: const TextStyle(
              fontSize: 27,
              fontWeight: FontWeight.w800,
              color: ink,
              letterSpacing: -0.8,
            )),
        const SizedBox(height: 5),
        Text(subtitle,
            style: const TextStyle(fontSize: 14, color: muted)),
      ],
    );
  }

  Widget dashboard() {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(22, 24, 22, 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const CircleAvatar(
                radius: 22,
                backgroundColor: sage,
                child: Icon(Icons.person, color: forest),
              ),
              const SizedBox(width: 11),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('YOUR LEARNING SPACE',
                        style: TextStyle(
                            color: muted,
                            fontSize: 10,
                            letterSpacing: 1.5,
                            fontWeight: FontWeight.bold)),
                    Text('Hello, Student 👋',
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: ink)),
                  ],
                ),
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.notifications_none),
              ),
            ],
          ),
          const SizedBox(height: 30),
          heading('A little progress', 'A good day to learn something new.'),
          const SizedBox(height: 20),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: forest,
              borderRadius: BorderRadius.circular(22),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('YOUR WEEKLY SNAPSHOT',
                    style: TextStyle(
                        color: Color(0xFFDCE5D3),
                        fontSize: 10,
                        letterSpacing: 1.6,
                        fontWeight: FontWeight.bold)),
                const SizedBox(height: 16),
                const Row(
                  children: [
                    Expanded(
                      child: StatNumber(value: '08', label: 'Tests taken'),
                    ),
                    Expanded(
                      child: StatNumber(value: '76%', label: 'Average score'),
                    ),
                    Expanded(
                      child: StatNumber(value: '12h', label: 'Study time'),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                Container(
                  height: 1,
                  color: Colors.white24,
                ),
                const SizedBox(height: 15),
                const Row(
                  children: [
                    Icon(Icons.auto_awesome,
                        color: Color(0xFFE9B58F), size: 18),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Consistency matters more than perfection.',
                        style: TextStyle(color: Colors.white70, fontSize: 12),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Pick up where you left off',
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: ink)),
              TextButton(
                onPressed: () => setState(() => selectedTab = 1),
                child: const Text('See all'),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ...tests.take(2).map((t) => TestCard(
                test: t,
                onTap: () => openTest(t),
              )),
          const SizedBox(height: 20),
          const Text('A small reminder',
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: ink)),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: const Color(0xFFF0DCCF),
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Row(
              children: [
                Icon(Icons.lightbulb_outline, color: forest, size: 28),
                SizedBox(width: 13),
                Expanded(
                  child: Text(
                    'Take your time. Understanding one concept well is better than rushing through ten.',
                    style: TextStyle(color: ink, height: 1.5),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget testCatalogue() {
    final filtered = tests.where((t) {
      return t.title.toLowerCase().contains(search.toLowerCase()) ||
          t.subject.toLowerCase().contains(search.toLowerCase());
    }).toList();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          heading('Explore tests', 'Find a topic and challenge yourself.'),
          const SizedBox(height: 22),
          TextField(
            onChanged: (v) => setState(() => search = v),
            decoration: InputDecoration(
              hintText: 'Search subjects or tests...',
              prefixIcon: const Icon(Icons.search, color: forest),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 22),
          const Text('AVAILABLE FOR YOU',
              style: TextStyle(
                  fontSize: 11,
                  color: muted,
                  letterSpacing: 1.4,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          if (filtered.isEmpty)
            const Padding(
              padding: EdgeInsets.all(30),
              child: Center(child: Text('No matching tests found.')),
            ),
          ...filtered.map((t) => TestCard(
                test: t,
                onTap: () => openTest(t),
              )),
        ],
      ),
    );
  }

  Widget resultsPage() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          heading('Your results', 'Every attempt is a chance to improve.'),
          const SizedBox(height: 22),
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: forest,
              borderRadius: BorderRadius.circular(22),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('OVERALL PERFORMANCE',
                    style: TextStyle(
                        color: Colors.white70,
                        fontSize: 11,
                        letterSpacing: 1.3)),
                SizedBox(height: 12),
                Text('76%',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 42,
                        fontWeight: FontWeight.bold)),
                Text('Average score across your attempts',
                    style: TextStyle(color: Colors.white70)),
              ],
            ),
          ),
          const SizedBox(height: 28),
          const Text('RECENT ATTEMPTS',
              style: TextStyle(
                  fontSize: 11,
                  color: muted,
                  letterSpacing: 1.4,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          const ResultTile(
              title: 'Programming Fundamentals',
              date: 'Recently completed',
              score: '85%'),
          const ResultTile(
              title: 'Database Systems',
              date: 'Previous attempt',
              score: '72%'),
          const ResultTile(
              title: 'Computer Networks',
              date: 'Previous attempt',
              score: '68%'),
          const SizedBox(height: 18),
          const Text(
            'These are sample results for the frontend preview.',
            style: TextStyle(color: muted, fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget profilePage() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          heading('Your profile', 'Manage your learning account.'),
          const SizedBox(height: 30),
          const Center(
            child: Column(
              children: [
                CircleAvatar(
                  radius: 45,
                  backgroundColor: sage,
                  child: Icon(Icons.person, size: 48, color: forest),
                ),
                SizedBox(height: 12),
                Text('Student Name',
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: ink)),
                Text('student@example.com',
                    style: TextStyle(color: muted)),
              ],
            ),
          ),
          const SizedBox(height: 30),
          profileOption(Icons.person_outline, 'Personal information'),
          profileOption(Icons.lock_outline, 'Change password'),
          profileOption(Icons.notifications_none, 'Notifications'),
          profileOption(Icons.menu_book_outlined, 'Study material'),
          profileOption(Icons.help_outline, 'Help and support'),
          profileOption(Icons.info_outline, 'About StudySpace'),
          const SizedBox(height: 16),
          const Text(
            'Profile details are placeholders until account APIs are connected.',
            style: TextStyle(color: muted, fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget profileOption(IconData icon, String label) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(vertical: 4),
      leading: Icon(icon, color: forest),
      title: Text(label,
          style: const TextStyle(
              fontSize: 14, fontWeight: FontWeight.w500)),
      trailing: const Icon(Icons.chevron_right, color: muted),
      onTap: () {},
    );
  }
}

class StatNumber extends StatelessWidget {
  final String value;
  final String label;

  const StatNumber({super.key, required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(value,
            style: const TextStyle(
                color: Colors.white,
                fontSize: 23,
                fontWeight: FontWeight.bold)),
        const SizedBox(height: 5),
        Text(label,
            style: const TextStyle(color: Colors.white70, fontSize: 11)),
      ],
    );
  }
}

class TestCard extends StatelessWidget {
  final TestItem test;
  final VoidCallback onTap;

  const TestCard({super.key, required this.test, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(17),
        child: InkWell(
          borderRadius: BorderRadius.circular(17),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  height: 48,
                  width: 48,
                  decoration: BoxDecoration(
                    color: test.color,
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: const Icon(Icons.article_outlined, color: forest),
                ),
                const SizedBox(width: 13),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(test.title,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                              color: ink)),
                      const SizedBox(height: 5),
                      Text('${test.questions}  •  ${test.duration}',
                          style: const TextStyle(
                              fontSize: 11, color: muted)),
                      const SizedBox(height: 5),
                      Text(test.level,
                          style: const TextStyle(
                              fontSize: 11, color: forest)),
                    ],
                  ),
                ),
                const Icon(Icons.arrow_forward_ios,
                    size: 15, color: forest),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ResultTile extends StatelessWidget {
  final String title;
  final String date;
  final String score;

  const ResultTile({
    super.key,
    required this.title,
    required this.date,
    required this.score,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          const Icon(Icons.assignment_turned_in_outlined, color: forest),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, color: ink)),
                const SizedBox(height: 4),
                Text(date,
                    style: const TextStyle(color: muted, fontSize: 11)),
              ],
            ),
          ),
          Text(score,
              style: const TextStyle(
                  color: forest,
                  fontWeight: FontWeight.bold,
                  fontSize: 17)),
        ],
      ),
    );
  }
}

class InstructionsScreen extends StatelessWidget {
  final TestItem test;

  const InstructionsScreen({super.key, required this.test});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: ivory,
        title: const Text('Test overview'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(23),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.menu_book, color: forest, size: 45),
            const SizedBox(height: 18),
            Text(test.title,
                style: const TextStyle(
                    fontSize: 27,
                    fontWeight: FontWeight.bold,
                    color: ink)),
            const SizedBox(height: 10),
            Text('${test.questions}  •  ${test.duration}  •  ${test.level}',
                style: const TextStyle(color: muted)),
            const SizedBox(height: 28),
            const Text('Before you begin',
                style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                    color: ink)),
            const SizedBox(height: 15),
            const InstructionRow('Read each question carefully.'),
            const InstructionRow('Choose one answer for every question.'),
            const InstructionRow('You can review answers before submitting.'),
            const InstructionRow('Your result will appear after submission.'),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 53,
              child: FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: forest,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => QuizScreen(test: test),
                    ),
                  );
                },
                child: const Text('Start test',
                    style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class InstructionRow extends StatelessWidget {
  final String text;

  const InstructionRow(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Row(
        children: [
          const Icon(Icons.check_circle_outline,
              color: forest, size: 20),
          const SizedBox(width: 11),
          Expanded(child: Text(text, style: const TextStyle(color: ink))),
        ],
      ),
    );
  }
}

class QuizScreen extends StatefulWidget {
  final TestItem test;

  const QuizScreen({super.key, required this.test});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int questionIndex = 0;
  final Map<int, int> answers = {};

  final questions = const [
    {
      'q': 'Which data type is used to store whole numbers in C?',
      'a': ['float', 'int', 'char', 'double'],
      'correct': 1,
    },
    {
      'q': 'Which symbol is used to end a statement in C?',
      'a': ['.', ':', ';', ','],
      'correct': 2,
    },
    {
      'q': 'Which loop checks its condition before execution?',
      'a': ['do-while', 'while', 'Both always execute once', 'None'],
      'correct': 1,
    },
  ];

  void finishQuiz() {
    final score = answers.entries
        .where((e) => questions[e.key]['correct'] == e.value)
        .length;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => QuizResultScreen(
          score: score,
          total: questions.length,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final q = questions[questionIndex];
    final options = q['a'] as List<String>;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: ivory,
        title: const Text('Assessment'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('QUESTION ${questionIndex + 1} OF ${questions.length}',
                style: const TextStyle(
                    color: forest,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2,
                    fontSize: 11)),
            const SizedBox(height: 12),
            LinearProgressIndicator(
              value: (questionIndex + 1) / questions.length,
              backgroundColor: sage,
              color: forest,
              minHeight: 7,
              borderRadius: BorderRadius.circular(10),
            ),
            const SizedBox(height: 35),
            Text(q['q'] as String,
                style: const TextStyle(
                    color: ink,
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                    height: 1.4)),
            const SizedBox(height: 25),
            ...List.generate(options.length, (i) {
              final selected = answers[questionIndex] == i;
              return GestureDetector(
                onTap: () => setState(() => answers[questionIndex] = i),
                child: Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(17),
                  decoration: BoxDecoration(
                    color: selected ? sage : Colors.white,
                    border: Border.all(
                      color: selected ? forest : Colors.transparent,
                      width: 1.5,
                    ),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        selected
                            ? Icons.radio_button_checked
                            : Icons.radio_button_off,
                        color: forest,
                      ),
                      const SizedBox(width: 13),
                      Expanded(
                        child: Text(options[i],
                            style: const TextStyle(
                                fontSize: 15, color: ink)),
                      ),
                    ],
                  ),
                ),
              );
            }),
            const Spacer(),
            Row(
              children: [
                if (questionIndex > 0)
                  OutlinedButton(
                    onPressed: () => setState(() => questionIndex--),
                    child: const Text('Previous'),
                  ),
                const Spacer(),
                FilledButton(
                  style: FilledButton.styleFrom(backgroundColor: forest),
                  onPressed: () {
                    if (questionIndex < questions.length - 1) {
                      setState(() => questionIndex++);
                    } else {
                      showDialog(
                        context: context,
                        builder: (_) => AlertDialog(
                          title: const Text('Submit your test?'),
                          content: const Text(
                              'Are you ready to see your result?'),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: const Text('Continue'),
                            ),
                            FilledButton(
                              onPressed: () {
                                Navigator.pop(context);
                                finishQuiz();
                              },
                              child: const Text('Submit'),
                            ),
                          ],
                        ),
                      );
                    }
                  },
                  child: Text(questionIndex < questions.length - 1
                      ? 'Next question'
                      : 'Submit test'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class QuizResultScreen extends StatelessWidget {
  final int score;
  final int total;

  const QuizResultScreen({
    super.key,
    required this.score,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(28),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.celebration,
                    size: 65, color: terracotta),
                const SizedBox(height: 20),
                const Text('Test completed!',
                    style: TextStyle(
                        fontSize: 27,
                        fontWeight: FontWeight.bold,
                        color: ink)),
                const SizedBox(height: 12),
                Text('$score / $total',
                    style: const TextStyle(
                        fontSize: 43,
                        fontWeight: FontWeight.bold,
                        color: forest)),
                const Text('Correct answers',
                    style: TextStyle(color: muted)),
                const SizedBox(height: 30),
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: FilledButton(
                    style: FilledButton.styleFrom(backgroundColor: forest),
                    onPressed: () {
                      Navigator.popUntil(context, (route) => route.isFirst);
                    },
                    child: const Text('Back to dashboard'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
