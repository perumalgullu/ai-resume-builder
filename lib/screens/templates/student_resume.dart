import 'package:flutter/material.dart';
import '../ats_checker_screen.dart';
import '../cover_letter_screen.dart';
import '../../services/pdf_service.dart';

class StudentResumeScreen extends StatelessWidget {
  final Map<String, dynamic> resume;

  const StudentResumeScreen({
    super.key,
    required this.resume,
  });

  Widget buildSection(
    String title,
    String content,
  ) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(
        bottom: 18,
      ),
      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: Colors.orange.shade50,
        borderRadius:
            BorderRadius.circular(15),
      ),

      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,

        children: [

          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight:
                  FontWeight.bold,
              color: Colors.orange,
            ),
          ),

          const SizedBox(height: 10),

          Text(
            content.isEmpty
                ? "Not Provided"
                : content,
            style: const TextStyle(
              fontSize: 15,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          const Color(0xFFFFFBF5),

      appBar: AppBar(
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
        title: const Text(
          "Student Resume",
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            CircleAvatar(
              radius: 45,
              backgroundColor:
                  Colors.orange.shade100,
              child: const Icon(
                Icons.school,
                size: 45,
                color: Colors.orange,
              ),
            ),

            const SizedBox(height: 15),

            Text(
              resume['name'] ?? '',
              textAlign:
                  TextAlign.center,
              style: const TextStyle(
                fontSize: 28,
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              resume['email'] ?? '',
              textAlign:
                  TextAlign.center,
            ),

            Text(
              resume['phone'] ?? '',
              textAlign:
                  TextAlign.center,
            ),

            const SizedBox(height: 25),

            buildSection(
              "Education",
              resume['education'] ?? '',
            ),

            buildSection(
              "Skills",
              resume['skills'] ?? '',
            ),

            buildSection(
              "Projects",
              resume['projects'] ?? '',
            ),

            buildSection(
              "Certifications",
              resume['certifications'] ?? '',
            ),

            buildSection(
              "Languages",
              resume['languages'] ?? '',
            ),

            buildSection(
              "Career Objective",
              resume['objective'] ?? '',
            ),

            buildSection(
              "GitHub",
              resume['github'] ?? '',
            ),

            buildSection(
              "LinkedIn",
              resume['linkedin'] ?? '',
            ),
            const SizedBox(height: 25),

SizedBox(
  width: double.infinity,
  height: 55,
  child: ElevatedButton.icon(
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.red,
      foregroundColor: Colors.white,
    ),
    icon: const Icon(Icons.picture_as_pdf),
    label: const Text("Download PDF"),
    onPressed: () {
      PdfService.generatePdf(
        template: "Student",
        name: resume['name'] ?? '',
        email: resume['email'] ?? '',
        phone: resume['phone'] ?? '',
        address: resume['address'] ?? '',
        objective: resume['objective'] ?? '',
        education: resume['education'] ?? '',
        skills: resume['skills'] ?? '',
        experience: resume['experience'] ?? '',
        projects: resume['projects'] ?? '',
        certifications: resume['certifications'] ?? '',
        languages: resume['languages'] ?? '',
        github: resume['github'] ?? '',
        linkedin: resume['linkedin'] ?? '',
      );
    },
  ),
),

const SizedBox(height: 12),

SizedBox(
  width: double.infinity,
  height: 55,
  child: ElevatedButton.icon(
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.green,
      foregroundColor: Colors.white,
    ),
    icon: const Icon(Icons.analytics),
    label: const Text("Check ATS Score"),
    onPressed: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ATSCheckerScreen(
            resume: resume,
          ),
        ),
      );
    },
  ),
),

const SizedBox(height: 12),

SizedBox(
  width: double.infinity,
  height: 55,
  child: ElevatedButton.icon(
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.blue,
      foregroundColor: Colors.white,
    ),
    icon: const Icon(Icons.description),
    label: const Text("Generate Cover Letter"),
    onPressed: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => CoverLetterScreen(
            resume: resume,
          ),
        ),
      );
    },
  ),
),

          ],
        ),
      ),
    );
  }
}