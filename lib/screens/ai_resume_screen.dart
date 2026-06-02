import 'package:flutter/material.dart';

import '../services/ai_service.dart';
import 'resume_screen.dart';

class AIResumeScreen extends StatefulWidget {
  const AIResumeScreen({super.key});

  @override
  State<AIResumeScreen> createState() =>
      _AIResumeScreenState();
}

class _AIResumeScreenState
    extends State<AIResumeScreen> {

  final roleController =
      TextEditingController();

  final skillsController =
      TextEditingController();

  bool isLoading = false;

  Future<void> generateResume() async {
  if (roleController.text.isEmpty ||
      skillsController.text.isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          "Please enter role and skills",
        ),
      ),
    );
    return;
  }

  setState(() {
    isLoading = true;
  });

  try {
    final result =
        await AIService.generateFullResume(
      role: roleController.text,
      skills: skillsController.text,
    );

    final parsed =
        AIService.parseResume(result);

    if (!mounted) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ResumeScreen(
  objective:
      parsed["OBJECTIVE"] ?? "",
  education:
      parsed["EDUCATION"] ?? "",
  skills:
      parsed["SKILLS"] ?? "",
  experience:
      parsed["EXPERIENCE"] ?? "",
  projects:
      parsed["PROJECTS"] ?? "",
  certifications:
      parsed["CERTIFICATIONS"] ?? "",
  languages:
      parsed["LANGUAGES"] ?? "",
),
      ),
    );
  } catch (e) {
    ScaffoldMessenger.of(context)
        .showSnackBar(
      SnackBar(
        content: Text(
          "Error: $e",
        ),
      ),
    );
  } finally {
    setState(() {
      isLoading = false;
    });
  }
}

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor:
          const Color(0xFFF5F3FF),

      appBar: AppBar(
        backgroundColor:
            Colors.deepPurple,
        foregroundColor:
            Colors.white,
        title: const Text(
          "AI Resume Generator",
        ),
      ),

      body: SingleChildScrollView(
        padding:
            const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [

            const Text(
              "Job Role",
              style: TextStyle(
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            TextField(
              controller:
                  roleController,

              decoration:
                  InputDecoration(
                hintText:
                    "Full Stack Developer",

                filled: true,
                fillColor:
                    Colors.white,

                border:
                    OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(
                    15,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              "Skills",
              style: TextStyle(
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            TextField(
              controller:
                  skillsController,

              maxLines: 3,

              decoration:
                  InputDecoration(
                hintText:
                    "HTML, CSS, JavaScript, Firebase, MySQL",

                filled: true,
                fillColor:
                    Colors.white,

                border:
                    OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(
                    15,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 55,

              child: ElevatedButton(
                onPressed: isLoading
                    ? null
                    : generateResume,

                style:
                    ElevatedButton.styleFrom(
                  backgroundColor:
                      Colors.deepPurple,
                ),

                child: isLoading
                    ? const CircularProgressIndicator(
                        color:
                            Colors.white,
                      )
                    : const Text(
                        "Generate Resume",
                        style: TextStyle(
                          color:
                              Colors.white,
                          fontSize: 18,
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
