import 'package:flutter/material.dart';
import '../services/ai_service.dart';

class CoverLetterScreen extends StatefulWidget {
  final Map<String, dynamic> resume;

  const CoverLetterScreen({
    super.key,
    required this.resume,
  });

  @override
  State<CoverLetterScreen> createState() =>
      _CoverLetterScreenState();
}

class _CoverLetterScreenState
    extends State<CoverLetterScreen> {

  bool isLoading = true;
  String coverLetter = "";

  @override
  void initState() {
    super.initState();
    generateLetter();
  }

  Future<void> generateLetter() async {
    try {
      final result =
          await AIService.generateCoverLetter(
        name: widget.resume['name'] ?? '',
        role: "Software Developer",
        skills: widget.resume['skills'] ?? '',
        projects: widget.resume['projects'] ?? '',
      );

      setState(() {
        coverLetter = result;
        isLoading = false;
      });

    } catch (e) {
      setState(() {
        coverLetter = "Error: $e";
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "AI Cover Letter",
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
              child: Text(
                coverLetter,
                style: const TextStyle(
                  fontSize: 16,
                  height: 1.7,
                ),
              ),
            ),
    );
  }
}