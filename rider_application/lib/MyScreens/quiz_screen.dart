import 'package:flutter/material.dart';

class Question {
  String question;
  List<String> options;
  int answer;

  Question({
    required this.question,
    required this.options,
    required this.answer,
  });
}

class QuizPage extends StatefulWidget {
  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  int _currentQuestionIndex = 0;
  int _score = 0;
  bool _isSubmitted = false;

  final List<Question> _questions = [
    Question(
      question: 'What is the capital of France?',
      options: ['Paris', 'London', 'Berlin', 'Rome'],
      answer: 0,
    ),
    Question(
      question: 'What is the largest planet in our solar system?',
      options: ['Earth', 'Saturn', 'Jupiter', 'Uranus'],
      answer: 2,
    ),
    Question(
      question: 'Who painted the Mona Lisa?',
      options: ['Leonardo da Vinci', 'Michelangelo', 'Raphael', 'Caravaggio'],
      answer: 0,
    ),
    Question(
      question: 'What is the chemical symbol for gold?',
      options: ['Ag', 'Au', 'Hg', 'Pb'],
      answer: 1,
    ),
    Question(
      question: 'What is the smallest country in the world?',
      options: ['Vatican City', 'Monaco', 'Nauru', 'Tuvalu'],
      answer: 0,
    ),
    Question(
      question: 'Who wrote Romeo and Juliet?',
      options: [
        'William Shakespeare',
        'Jane Austen',
        'Charles Dickens',
        'J.K. Rowling',
      ],
      answer: 0,
    ),
    Question(
      question: 'What is the largest mammal?',
      options: ['Blue whale', 'Fin whale', 'Humpback whale', 'Sperm whale'],
      answer: 0,
    ),
    Question(
      question: 'What is the highest mountain peak?',
      options: ['Mount Everest', 'K2', 'Kangchenjunga', 'Lhotse'],
      answer: 0,
    ),
    Question(
      question: 'Who was the first president of the United States?',
      options: [
        'George Washington',
        'Thomas Jefferson',
        'Abraham Lincoln',
        'Franklin D. Roosevelt',
      ],
      answer: 0,
    ),
    Question(
      question: 'What is the largest living structure on Earth?',
      options: [
        'The Great Barrier Reef',
        'The Amazon rainforest',
        'The Grand Canyon',
        'The Great Wall of China',
      ],
      answer: 0,
    ),
  ];

  int? _selectedOption;

  void _submitQuiz() {
    if (_selectedOption == null) return; // prevent null submission

    setState(() {
      if (_selectedOption == _questions[_currentQuestionIndex].answer) {
        _score++;
      }
      if (_currentQuestionIndex < _questions.length - 1) {
        _currentQuestionIndex++;
        _selectedOption = null;
      } else {
        _isSubmitted = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Quiz App')),
      body: _isSubmitted
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Your score: $_score/${_questions.length}',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        _currentQuestionIndex = 0;
                        _score = 0;
                        _isSubmitted = false;
                        _selectedOption = null;
                      });
                    },
                    child: Text('Restart'),
                  ),
                ],
              ),
            )
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text(
                    _questions[_currentQuestionIndex].question,
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
                    textAlign: TextAlign.center,
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: _questions[_currentQuestionIndex].options.length,
                    itemBuilder: (context, index) {
                      return ListTile(
                        title: Text(
                          _questions[_currentQuestionIndex].options[index],
                          style: TextStyle(fontSize: 18),
                        ),
                        leading: Radio(
                          value: index,
                          groupValue: _selectedOption,
                          onChanged: (value) {
                            setState(() {
                              _selectedOption = value as int;
                            });
                          },
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: ElevatedButton(
                    onPressed: _submitQuiz,
                    child: Text(
                      _currentQuestionIndex == _questions.length - 1
                          ? "Finish"
                          : "Next",
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}
