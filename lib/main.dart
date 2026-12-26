import 'package:flutter/material.dart';

void main() {
  runApp(const PerfumeQuizApp());
}

class PerfumeQuizApp extends StatelessWidget {
  const PerfumeQuizApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Perfume Smart Quiz',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF6A1B9A)),
        useMaterial3: true,
      ),
      home: const StartScreen(),
    );
  }
}

// --- DATA MODEL ---
class Question {
  final String questionText;
  final List<String> options;
  final int correctOptionIndex;

  const Question({
    required this.questionText,
    required this.options,
    required this.correctOptionIndex,
  });
}

// --- QUIZ DATA ---
const List<Question> perfumeQuestions = [
  Question(
    questionText: 'Which perfume concentration has the highest percentage of fragrance oil?',
    options: ['Eau de Cologne', 'Eau de Toilette', 'Eau de Parfum', 'Extrait de Parfum'],
    correctOptionIndex: 3,
  ),
  Question(
    questionText: 'Which notes are the first to evaporate after spraying a perfume?',
    options: ['Base notes', 'Heart notes', 'Top notes', 'Dry-down notes'],
    correctOptionIndex: 2,
  ),
  Question(
    questionText: 'Which country is historically considered the perfume capital of the world?',
    options: ['Italy', 'France', 'India', 'United Kingdom'],
    correctOptionIndex: 1,
  ),
  Question(
    questionText: 'What is "Sillage" in perfumery?',
    options: [
      'The shape of the bottle',
      'The scent trail left behind in the air',
      'The alcohol content percentage',
      'The expiration date of a fragrance'
    ],
    correctOptionIndex: 1,
  ),
  Question(
    questionText: 'Which ingredient is commonly used as a warm, woody base note?',
    options: ['Lemon', 'Bergamot', 'Sandalwood', 'Peppermint'],
    correctOptionIndex: 2,
  ),
];

// --- SCREEN 1: START SCREEN ---
class StartScreen extends StatelessWidget {
  const StartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F4FC),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.spa, size: 90, color: Color(0xFF6A1B9A)),
              const SizedBox(height: 20),
              const Text(
                'Perfume Smart Quiz',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              const Text(
                'Test your knowledge of fragrance notes, concentrations, and history.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.black54),
              ),
              const SizedBox(height: 40),
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const QuizScreen()),
                  );
                },
                icon: const Icon(Icons.play_arrow),
                label: const Text('Start Quiz', style: TextStyle(fontSize: 18)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6A1B9A),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// --- SCREEN 2: QUIZ SCREEN (STATE MANAGEMENT) ---
class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _currentIndex = 0;
  int _score = 0;
  int? _selectedOptionIndex;

  void _nextQuestion() {
    if (_selectedOptionIndex == perfumeQuestions[_currentIndex].correctOptionIndex) {
      _score++;
    }

    if (_currentIndex < perfumeQuestions.length - 1) {
      setState(() {
        _currentIndex++;
        _selectedOptionIndex = null;
      });
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => ResultScreen(
            score: _score,
            totalQuestions: perfumeQuestions.length,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final currentQuestion = perfumeQuestions[_currentIndex];

    return Scaffold(
      appBar: AppBar(
        title: Text('Question ${_currentIndex + 1} of ${perfumeQuestions.length}'),
        backgroundColor: const Color(0xFF6A1B9A),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            LinearProgressIndicator(
              value: (_currentIndex + 1) / perfumeQuestions.length,
              color: const Color(0xFF6A1B9A),
              backgroundColor: Colors.purple.shade100,
            ),
            const SizedBox(height: 24),
            Text(
              currentQuestion.questionText,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 24),
            ...List.generate(currentQuestion.options.length, (index) {
              final isSelected = _selectedOptionIndex == index;
              return Padding(
                padding: const EdgeInsets.only(bottom: 12.0),
                child: OutlinedButton(
                  onPressed: () {
                    setState(() {
                      _selectedOptionIndex = index;
                    });
                  },
                  style: OutlinedButton.styleFrom(
                    backgroundColor: isSelected ? const Color(0xFF6A1B9A).withOpacity(0.15) : Colors.white,
                    side: BorderSide(
                      color: isSelected ? const Color(0xFF6A1B9A) : Colors.grey.shade400,
                      width: isSelected ? 2 : 1,
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                    alignment: Alignment.centerLeft,
                  ),
                  child: Text(
                    currentQuestion.options[index],
                    style: TextStyle(
                      fontSize: 16,
                      color: isSelected ? const Color(0xFF6A1B9A) : Colors.black87,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                ),
              );
            }),
            const Spacer(),
            ElevatedButton(
              onPressed: _selectedOptionIndex == null ? null : _nextQuestion,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF6A1B9A),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: Text(
                _currentIndex == perfumeQuestions.length - 1 ? 'Finish Quiz' : 'Next Question',
                style: const TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// --- SCREEN 3: FINAL SCORE SCREEN ---
class ResultScreen extends StatelessWidget {
  final int score;
  final int totalQuestions;

  const ResultScreen({
    super.key,
    required this.score,
    required this.totalQuestions,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Quiz Results'),
        backgroundColor: const Color(0xFF6A1B9A),
        foregroundColor: Colors.white,
        automaticallyImplyLeading: false,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.emoji_events, size: 90, color: Colors.amber),
              const SizedBox(height: 20),
              const Text(
                'Quiz Completed!',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              Text(
                'Your Final Score: $score / $totalQuestions',
                style: const TextStyle(fontSize: 22, color: Color(0xFF6A1B9A), fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 40),
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => const StartScreen()),
                    (route) => false,
                  );
                },
                icon: const Icon(Icons.refresh),
                label: const Text('Restart Quiz', style: TextStyle(fontSize: 16)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6A1B9A),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}