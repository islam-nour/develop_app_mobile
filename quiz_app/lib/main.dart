import 'package:flutter/material.dart';
import 'question.dart';
import 'package:rflutter_alert/rflutter_alert.dart';

void main() {
  runApp(const Quiz());
}

class Quiz extends StatelessWidget {
  const Quiz({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.grey[350],
        appBar: AppBar(
          backgroundColor: const Color.fromARGB(255, 0, 124, 181),
          title: Text(
            'Quiz App Home',
            style: TextStyle(
              fontSize: 24,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        body: Padding(padding: const EdgeInsets.all(10.0), child: Examepage()),
      ),
    );
  }
}

class Examepage extends StatefulWidget {
  const Examepage({super.key});

  @override
  State<Examepage> createState() => _ExamepageState();
}

List<Widget> scoreKeeper = [];
List<Question> questionsList = [
  Question(
    questionText: "The number of planets in our solar system is 8?",
    imagePath: "images/image-1.jpg",
    questionAnswer: true,
  ),
  Question(
    questionText: "The cat is a carnivore animal?",
    imagePath: "images/image-2.jpg",
    questionAnswer: true,
  ),
  Question(
    questionText: "China is in Africa?",
    imagePath: "images/image-3.jpg",
    questionAnswer: false,
  ),
  Question(
    questionText: "The Earth is flat?",
    imagePath: "images/image-4.jpg",
    questionAnswer: false,
  ),
  Question(
    questionText: "The Sun is bigger than Earth and Moon?",
    imagePath: "images/image-6.jpg",
    questionAnswer: true,
  ),
  Question(
    questionText: "The rooster crows at night?",
    imagePath: "images/image-7.jpg",
    questionAnswer: false,
  ),
  Question(
    questionText: "Gon and Killua are best friends in Hunter X Hunter?",
    imagePath: "images/Hunter.jpg",
    questionAnswer: true,
  ),
  Question(
    questionText: "Are you stupid if you press the False button?",
    imagePath: "images/question.jpg",
    questionAnswer: false,
  ),
  Question(
    questionText: "The result is 27?",
    imagePath: "images/math.jpg",
    questionAnswer: true,
  ),
  Question(
    questionText: "We did not lose to Nigeria in the CAF 2026?",
    imagePath: "images/alger.jpg",
    questionAnswer: false,
  ),
];

int numberquiz = 0;
int score = 0;
void win(BuildContext context) {
  Alert(
    context: context,
    title: "Congratilation your Score is:$score",
    desc: "you Complet all the question",
    style: AlertStyle(
      titleStyle: TextStyle(
        color: const Color.fromARGB(255, 15, 226, 68),
        fontSize: 24,
        fontWeight: FontWeight.bold,
      ),
      descStyle: TextStyle(
        color: Colors.black87,
        fontSize: 24,
        fontWeight: FontWeight.bold,
      ),
    ),
    image: Image.asset("images/win.jpg"),
    buttons: [
      DialogButton(
        onPressed: () {
          Navigator.pop(context);
          numberquiz = 0;
          scoreKeeper.clear();
          score = 0;
        },
        width: 120,
        child: Text(
          "Good job",
          style: TextStyle(
            color: Colors.white,
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    ],
  ).show();
  numberquiz = 0;
  scoreKeeper.clear();
  score = 0;
}

void fail(BuildContext context) {
  Alert(
    context: context,
    title: "Game over your Score is:$score",
    desc: "you Complet all the question",
    style: AlertStyle(
      titleStyle: TextStyle(
        color: Colors.red,
        fontSize: 24,
        fontWeight: FontWeight.bold,
      ),
      descStyle: TextStyle(
        color: Colors.black87,
        fontSize: 24,
        fontWeight: FontWeight.bold,
      ),
    ),
    image: Image.asset("images/fail.jpg"),
    buttons: [
      DialogButton(
        onPressed: () {
          Navigator.pop(context);
          numberquiz = 0;
          scoreKeeper.clear();
          score = 0;
        },
        width: 120,
        child: Text(
          "TRY AGAIN",
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    ],
  ).show();
  numberquiz = 0;
  scoreKeeper.clear();
  score = 0;
}

class _ExamepageState extends State<Examepage> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          textAlign: TextAlign.center,
          'Score: $score',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(children: scoreKeeper),
        ),

        Expanded(
          flex: 5,
          child: Column(
            children: [
              Image.asset(questionsList[numberquiz].imagePath),
              SizedBox(height: 20),
              Text(
                questionsList[numberquiz].questionText,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
        Expanded(
          child: ElevatedButton(
            onPressed: () {
              setState(() {
                if (questionsList[numberquiz].questionAnswer == true) {
                  score++;
                  scoreKeeper.add(
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Icon(
                        Icons.thumb_up_rounded,
                        size: 28,
                        color: Colors.lightGreenAccent,
                      ),
                    ),
                  );
                } else {
                  scoreKeeper.add(
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Icon(
                        Icons.thumb_down_rounded,
                        size: 25,
                        color: const Color.fromARGB(255, 255, 24, 24),
                      ),
                    ),
                  );
                }
                if (numberquiz < questionsList.length - 1) {
                  numberquiz++;
                } else {
                  if (score >= 5) {
                    win(context);
                  } else {
                    fail(context);
                  }
                }
              });
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color.fromARGB(255, 0, 195, 6),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(30)),
              ),
            ),
            child: Text(
              'True',
              style: TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        SizedBox(height: 10),
        Expanded(
          child: ElevatedButton(
            onPressed: () {
              setState(() {
                if (questionsList[numberquiz].questionAnswer == false) {
                  score++;
                  scoreKeeper.add(
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Icon(
                        Icons.thumb_up_rounded,
                        size: 25,
                        color: Colors.lightGreenAccent,
                      ),
                    ),
                  );
                } else {
                  scoreKeeper.add(
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Icon(
                        Icons.thumb_down_rounded,
                        size: 25,
                        color: const Color.fromARGB(255, 255, 24, 24),
                      ),
                    ),
                  );
                }
                if (numberquiz < questionsList.length - 1) {
                  numberquiz++;
                } else {
                  if (score >= 5) {
                    win(context);
                  } else {
                    fail(context);
                  }
                }
              });
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color.fromARGB(255, 227, 16, 1),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(30)),
              ),
            ),
            child: Text(
              'False',
              style: TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
