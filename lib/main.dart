import 'package:flutter/material.dart';
import 'question.dart';

void main() {
  runApp(const ExamApp());
}

class ExamApp extends StatelessWidget {
  const ExamApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.grey[300],
        appBar: AppBar(
          title: const Text("اختبار"),
          backgroundColor: Colors.blueGrey,
        ),
        body: const Padding(
          padding: EdgeInsets.all(20.0),
          child: ExamPage(),
        ),
      ),
    );
  }
}

class ExamPage extends StatefulWidget {
  const ExamPage({super.key});

  @override
  State<ExamPage> createState() => _ExamPageState();
}

class _ExamPageState extends State<ExamPage> {
  List<Widget> answerResult = [];
  var questionNumber = 0;

  // ✅ كل الأسئلة بنفس تنسيقك الأول (question, questionImage, answer)
  List<Question> gropQuestion = [
    Question(
      question: 'عدد الكواكب في المجموعة الشمسية هو ثمانية كواكب',
      questionImage: 'assets/images/image-1.jpg',
      answer: true,
    ),
    Question(
      question: 'القطط هي حيوانات لاحمة',
      questionImage: 'assets/images/image-2.jpg',
      answer: true,
    ),
    Question(
      question: 'الصين موجودة في القارة الإفريقية',
      questionImage: 'assets/images/image-3.jpg',
      answer: false,
    ),
    Question(
      question: 'الأرض مسطحة وليست كروية',
      questionImage: 'assets/images/image-4.jpg',
      answer: false,
    ),
    Question(
      question: 'بإستطاعة الإنسان البقاء على قيد الحياة بدون أكل اللحوم',
      questionImage: 'assets/images/image-5.jpg',
      answer: true,
    ),
    Question(
      question: 'الشمس تدور حول الأرض والأرض تدور حول القمر',
      questionImage: 'assets/images/image-6.jpg',
      answer: false,
    ),
    Question(
      question: 'الحيوانات لا تشعر بالألم',
      questionImage: 'assets/images/image-7.jpg',
      answer: false,
    ),
  ];

  void chekAnser(bool whatUserPicked) {
    bool correctAnswer = gropQuestion[questionNumber].answer;

    setState(() {
      if (whatUserPicked == correctAnswer) {
        answerResult.add(const Padding(
          padding: EdgeInsets.all(8.0),
          child: Icon(Icons.thumb_up, color: Colors.green),
        ));
      } else {
        answerResult.add(const Padding(
          padding: EdgeInsets.all(8.0),
          child: Icon(Icons.thumb_down, color: Colors.red),
        ));
      }

      // ✅ إذا في أسئلة باقية
      if (questionNumber < gropQuestion.length - 1) {
        questionNumber++;
      } else {
        // ✅ لما تخلص الأسئلة يظهر تنبيه
        showDialog(
          context: context,
          builder: (_) => AlertDialog(
            title: const Text("انتهى الاختبار 🎉"),
            content: const Text("أحسنت! لقد أجبت على جميع الأسئلة."),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  setState(() {
                    questionNumber = 0;
                    answerResult.clear();
                  });
                },
                child: const Text("إعادة المحاولة"),
              ),
            ],
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(children: answerResult),

        Expanded(
          flex: 5,
          child: Column(
            children: [
              Image.asset(gropQuestion[questionNumber].questionImage),
              const SizedBox(height: 20),
              Text(
                gropQuestion[questionNumber].question,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 25),
              ),
            ],
          ),
        ),

        // زر "صح"
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 10.0),
            child: TextButton(
              style: TextButton.styleFrom(
                backgroundColor: Colors.indigo,
                foregroundColor: Colors.white,
                padding:
                const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
              onPressed: () => chekAnser(true),
              child: const Text('صح', style: TextStyle(fontSize: 22.0)),
            ),
          ),
        ),

        // زر "خطأ"
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 10.0),
            child: TextButton(
              style: TextButton.styleFrom(
                backgroundColor: Colors.deepOrange,
                foregroundColor: Colors.white,
                padding:
                const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
              onPressed: () => chekAnser(false),
              child: const Text('خطأ', style: TextStyle(fontSize: 22.0)),
            ),
          ),
        ),
      ],
    );
  }
}
