import 'package:flutter/material.dart';
import '../ats_checker_screen.dart';
import '../cover_letter_screen.dart';
import '../../services/pdf_service.dart';

class ProfessionalResumeScreen extends StatelessWidget {
  final Map<String, dynamic> resume;

  const ProfessionalResumeScreen({
    super.key,
    required this.resume,
  });

  Widget section(
    String title,
    String content,
  ) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [

          Text(
            title.toUpperCase(),
            style: const TextStyle(
              color: Colors.blue,
              fontSize: 16,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),

          const Divider(
            thickness: 1.2,
          ),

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
      backgroundColor: Colors.white,

      appBar: AppBar(
  backgroundColor: Colors.red,
  title: const Text(
    "PROFESSIONAL WORKING",
  ),
),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [

            Center(
              child: Column(
                children: [

                  Text(
                    resume['name'] ?? '',
                    textAlign:
                        TextAlign.center,
                    style: const TextStyle(
                      fontSize: 30,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    "${resume['email'] ?? ''} | ${resume['phone'] ?? ''}",
                    textAlign:
                        TextAlign.center,
                  ),

                  const SizedBox(height: 4),

                  Text(
                    resume['address'] ?? '',
                    textAlign:
                        TextAlign.center,
                  ),

                  const SizedBox(height: 12),

                  const Divider(
                    thickness: 2,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            section(
              "Professional Summary",
              resume['objective'] ?? '',
            ),

            section(
              "Experience",
              resume['experience'] ?? '',
            ),

            section(
              "Skills",
              resume['skills'] ?? '',
            ),

            section(
              "Projects",
              resume['projects'] ?? '',
            ),

            section(
              "Education",
              resume['education'] ?? '',
            ),

            section(
              "Certifications",
              resume['certifications'] ?? '',
            ),

            section(
              "Languages",
              resume['languages'] ?? '',
            ),

            section(
              "GitHub",
              resume['github'] ?? '',
            ),

            section(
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
        template: "Professional",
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