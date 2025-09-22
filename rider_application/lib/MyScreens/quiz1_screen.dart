import 'dart:async';

import 'package:flutter/material.dart';
import 'package:rider_application/main.dart';

class Quiz1Screen extends StatefulWidget {
  const Quiz1Screen({super.key});

  @override
  State<Quiz1Screen> createState() => _Quiz1ScreenState();
}

class MCQs {
  String question;
  List<String> options;
  int answer;
  MCQs({required this.question, required this.options, required this.answer});
}

class _Quiz1ScreenState extends State<Quiz1Screen> {
  int current = 0;
  int score = 0;
  bool _isSubmitted = false;
  bool _isFinished = false;

  final List<MCQs> _list = [
    MCQs(
      question: 'What is the capital of Pakistan?',
      options: ['Karachi', 'Islamabad', 'Lahore', 'Quetta'],
      answer: 1,
    ),
    MCQs(
      question: 'Which programming language is used in Flutter?',
      options: ['Java', 'Dart', 'Python', 'C#'],
      answer: 1,
    ),
    MCQs(
      question: 'Who is known as the father of computers?',
      options: ['Alan Turing', 'Charles Babbage', 'Bill Gates', 'Steve Jobs'],
      answer: 1,
    ),
    MCQs(
      question: 'What does HTML stand for?',
      options: [
        'HyperText Markup Language',
        'HighText Machine Language',
        'Hyperlink Markup Language',
        'Home Tool Markup Language',
      ],
      answer: 0,
    ),
    MCQs(
      question: 'Which planet is known as the Red Planet?',
      options: ['Earth', 'Mars', 'Jupiter', 'Venus'],
      answer: 1,
    ),
    MCQs(
      question: 'Which data structure uses FIFO (First In First Out)?',
      options: ['Stack', 'Queue', 'Tree', 'Graph'],
      answer: 1,
    ),
    MCQs(
      question: 'What is the chemical symbol for Water?',
      options: ['O2', 'H2O', 'CO2', 'HO'],
      answer: 1,
    ),
    MCQs(
      question: 'Which company developed the Windows operating system?',
      options: ['Apple', 'Microsoft', 'Google', 'IBM'],
      answer: 1,
    ),
    MCQs(
      question: 'In binary, what is 1 + 1?',
      options: ['10', '2', '0', '11'],
      answer: 0,
    ),
    MCQs(
      question: 'Which keyword is used to declare a constant in Dart?',
      options: ['final', 'const', 'static', 'var'],
      answer: 1,
    ),
  ];
  int? groupindex = -1;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
        centerTitle: true,
        title: Text(
          'Quiz System',
          style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
        ),
      ),
      body: SafeArea(
        minimum: EdgeInsets.all(8),
        child: Column(
          children: [
            Text(
              _list[current].question,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 30),
            Expanded(
              child: ListView.builder(
                itemCount: _list[current].options.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(_list[current].options[index]),
                    leading: Radio(
                      value: index,
                      groupValue: groupindex,
                      onChanged: (value) {
                        setState(() {
                          groupindex = value!;
                        });
                      },
                    ),
                  );
                },
              ),
            ),
            Align(
              child: !_isSubmitted
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        /// 🔹 Back Button
                        ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 12,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            backgroundColor: Colors.grey.shade600,
                            elevation: 4,
                          ),
                          onPressed: () {
                            setState(() {
                              if (current > 0) {
                                current--;
                                groupindex = null;
                              }
                            });
                          },
                          icon: const Icon(
                            Icons.arrow_back,
                            color: Colors.white,
                          ),
                          label: const Text(
                            "Back",
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),

                        const SizedBox(width: 20),

                        /// 🔹 Next Button
                        ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 12,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            backgroundColor: Colors.blueAccent,
                            elevation: 4,
                          ),
                          onPressed: () {
                            setState(() {
                              if (groupindex == null || groupindex == -1) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    behavior: SnackBarBehavior.floating,
                                    backgroundColor: Colors.redAccent,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    duration: const Duration(seconds: 3),
                                    margin: const EdgeInsets.symmetric(
                                      horizontal: 16,
                                      vertical: 12,
                                    ),
                                    content: Row(
                                      children: const [
                                        Icon(
                                          Icons.warning_amber_rounded,
                                          color: Colors.white,
                                        ),
                                        SizedBox(width: 10),
                                        Expanded(
                                          child: Text(
                                            '⚠️ Please choose one option in the following',
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    action: SnackBarAction(
                                      label: 'OK',
                                      textColor: Colors.white,
                                      onPressed: () {},
                                    ),
                                  ),
                                );
                              } else {
                                if (groupindex == _list[current].answer) {
                                  score++;
                                }
                                if (current < _list.length - 1) {
                                  groupindex = null;
                                  current++;
                                } else {
                                  _isSubmitted = true;
                                }
                              }
                            });
                          },
                          icon: const Icon(
                            Icons.arrow_forward,
                            color: Colors.white,
                          ),
                          label: const Text(
                            "Next",
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    )
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ElevatedButton(
                          onPressed: () {},
                          child: Icon(Icons.arrow_back),
                        ),
                        ElevatedButton(
                          onPressed: () {
                            setState(() {
                              current = 0;
                              groupindex = null;
                              score = 0;
                              _isSubmitted = false;
                            });
                          },
                          child: Text(
                            'Finish',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
