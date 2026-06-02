import 'package:flutter/material.dart';
import '../services/ai_service.dart';

class InterviewQuestionScreen extends StatefulWidget {
  final Map<String, dynamic> resume;

  const InterviewQuestionScreen({
    super.key,
    required this.resume,
  });

  @override
  State<InterviewQuestionScreen> createState() =>
      _InterviewQuestionScreenState();
}

class _InterviewQuestionScreenState
    extends State<InterviewQuestionScreen> {

  bool isLoading = true;
  String questions = "";

  @override
  void initState() {
    super.initState();
    loadQuestions();
  }

  Future<void> loadQuestions() async {
    try {
      final result =
          await AIService.generateInterviewQuestions(
        skills: widget.resume['skills'] ?? '',
        projects: widget.resume['projects'] ?? '',
      );

      setState(() {
        questions = result;
        isLoading = false;
      });

    } catch (e) {
      setState(() {
        questions = "Error: $e";
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F3FF),

      appBar: AppBar(
        backgroundColor: const Color(0xFF6A3CC3),
        foregroundColor: Colors.white,
        title: const Text(
          "Interview Questions",
        ),
      ),

      body: isLoading
          ? const Center(
              child:
                  CircularProgressIndicator(),
            )
          : SingleChildScrollView(
              padding:
                  const EdgeInsets.all(20),

              child: Card(
                shape: RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(20),
                ),

                child: Padding(
                  padding:
                      const EdgeInsets.all(20),

                  child: Text(
                    questions,
                    style: const TextStyle(
                      fontSize: 16,
                      height: 1.6,
                    ),
                  ),
                ),
              ),
            ),
    );
  }
}