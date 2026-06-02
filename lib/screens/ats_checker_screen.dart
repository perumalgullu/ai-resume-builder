import 'package:flutter/material.dart';
import '../services/ai_service.dart';

class ATSCheckerScreen extends StatefulWidget {
  final Map<String, dynamic> resume;

  const ATSCheckerScreen({
    super.key,
    required this.resume,
  });

  @override
  State<ATSCheckerScreen> createState() =>
      _ATSCheckerScreenState();
}

class _ATSCheckerScreenState
    extends State<ATSCheckerScreen> {
  bool isLoading = true;

  String result = "";

  @override
  void initState() {
    super.initState();
    analyzeResume();
  }

  Future<void> analyzeResume() async {
    try {
      final resumeText = '''
Name: ${widget.resume['name'] ?? ''}

Objective:
${widget.resume['objective'] ?? ''}

Education:
${widget.resume['education'] ?? ''}

Skills:
${widget.resume['skills'] ?? ''}

Experience:
${widget.resume['experience'] ?? ''}

Projects:
${widget.resume['projects'] ?? ''}

Certifications:
${widget.resume['certifications'] ?? ''}

Languages:
${widget.resume['languages'] ?? ''}
''';

      final response =
          await AIService.checkATS(
        resumeText: resumeText,
      );

      setState(() {
        result = response;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        result = "Error: $e";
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
            const Color(0xFF6A3CC3),
        foregroundColor: Colors.white,
        title: const Text(
          "ATS Resume Checker",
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

              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    padding:
                        const EdgeInsets.all(
                      20,
                    ),

                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius:
                          BorderRadius.circular(
                        20,
                      ),
                      boxShadow: const [
                        BoxShadow(
                          blurRadius: 10,
                          color:
                              Colors.black12,
                        ),
                      ],
                    ),

                    child: const Column(
                      children: [
                        Icon(
                          Icons.analytics,
                          size: 60,
                          color: Colors.green,
                        ),

                        SizedBox(height: 10),

                        Text(
                          "AI ATS Analysis",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  Container(
                    width: double.infinity,
                    padding:
                        const EdgeInsets.all(
                      20,
                    ),

                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius:
                          BorderRadius.circular(
                        20,
                      ),
                    ),

                    child: Text(
                      result,
                      style: const TextStyle(
                        fontSize: 16,
                        height: 1.7,
                      ),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}