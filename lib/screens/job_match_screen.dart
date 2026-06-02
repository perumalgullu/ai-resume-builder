import 'package:flutter/material.dart';
import 'resume_picker_screen.dart';

class JobMatchScreen extends StatefulWidget {
  const JobMatchScreen({super.key});

  @override
  State<JobMatchScreen> createState() =>
      _JobMatchScreenState();
}

class _JobMatchScreenState
    extends State<JobMatchScreen> {

  final TextEditingController
      jobController =
          TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Job Match"),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),

      body: Padding(
        padding:
            const EdgeInsets.all(20),

        child: Column(
          children: [

            TextField(
              controller: jobController,
              maxLines: 8,

              decoration:
                  const InputDecoration(
                labelText:
                    "Paste Job Description",
                border:
                    OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              height: 50,

              child: ElevatedButton(
                onPressed: () {
  if (jobController.text.trim().isEmpty) {

    ScaffoldMessenger.of(context)
        .showSnackBar(
      const SnackBar(
        content: Text(
          "Please paste a Job Description",
        ),
      ),
    );

    return;
  }

  Navigator.push(
  context,
  MaterialPageRoute(
    builder: (_) => ResumePickerScreen(
      feature: "job_match",
      jobDescription:
          jobController.text.trim(),
    ),
  ),
);
},

                child: const Text(
                  "Choose Resume",
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}