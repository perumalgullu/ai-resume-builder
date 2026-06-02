import 'package:flutter/material.dart';
import '../services/ai_service.dart';

class JobMatchResultScreen extends StatefulWidget {
  final Map<String, dynamic> resume;
  final String jobDescription;

  const JobMatchResultScreen({
    super.key,
    required this.resume,
    required this.jobDescription,
  });

  @override
  State<JobMatchResultScreen> createState() =>
      _JobMatchResultScreenState();
}

class _JobMatchResultScreenState
    extends State<JobMatchResultScreen> {

  String result = "";
  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadResult();
  }

  Future<void> loadResult() async {
    try {

      final response =
          await AIService.analyzeJobMatch(
        resume: widget.resume,
        jobDescription:
            widget.jobDescription,
      );

      setState(() {
        result = response;
        loading = false;
      });

    } catch (e) {

      setState(() {
        result = e.toString();
        loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Job Match Result",
        ),
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [

            Container(
              width: double.infinity,
              padding:
                  const EdgeInsets.all(20),

              decoration: BoxDecoration(
                color: Colors.red.shade50,
                borderRadius:
                    BorderRadius.circular(20),
              ),

              child: Column(
                children: [

                  const Text(
                    "AI Job Match Analysis",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Icon(
                    Icons.work,
                    color: Colors.red.shade700,
                    size: 50,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              "Selected Resume",
              style: TextStyle(
                fontSize: 18,
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Card(
              child: ListTile(
                leading:
                    const Icon(Icons.description),

                title: Text(
                  widget.resume['name'] ?? '',
                ),

                subtitle: Text(
                  widget.resume['email'] ?? '',
                ),
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              "Job Description",
              style: TextStyle(
                fontSize: 18,
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Container(
              width: double.infinity,
              padding:
                  const EdgeInsets.all(15),

              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius:
                    BorderRadius.circular(15),
              ),

              child: Text(
                widget.jobDescription,
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              "AI Analysis",
              style: TextStyle(
                fontSize: 18,
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            loading
                ? const Center(
                    child:
                        CircularProgressIndicator(),
                  )
                : Container(
                    width: double.infinity,
                    padding:
                        const EdgeInsets.all(15),

                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius:
                          BorderRadius.circular(15),

                      boxShadow: [
                        BoxShadow(
                          color:
                              Colors.black12,
                          blurRadius: 8,
                        ),
                      ],
                    ),

                    child: Text(
                      result,
                      style:
                          const TextStyle(
                        fontSize: 15,
                        height: 1.6,
                      ),
                    ),
                  ),
          ],
        ),
      ),
    );
  }
}