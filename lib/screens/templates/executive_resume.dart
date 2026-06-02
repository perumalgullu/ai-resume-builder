import 'package:flutter/material.dart';
import '../ats_checker_screen.dart';
import '../cover_letter_screen.dart';
import '../../services/pdf_service.dart';

class ExecutiveResumeScreen extends StatelessWidget {
  final Map<String, dynamic> resume;

  const ExecutiveResumeScreen({
    super.key,
    required this.resume,
  });

  Widget sideSection(
    String title,
    String content,
  ) {
    return Padding(
      padding: const EdgeInsets.only(
        bottom: 20,
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [

          Text(
            title.toUpperCase(),
            style: const TextStyle(
              color: Colors.green,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            content.isEmpty
                ? "Not Provided"
                : content,
            style: const TextStyle(
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }

  Widget mainSection(
    String title,
    String content,
  ) {
    return Padding(
      padding: const EdgeInsets.only(
        bottom: 25,
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [

          Text(
            title,
            style: const TextStyle(
              color: Colors.green,
              fontSize: 18,
              fontWeight:
                  FontWeight.bold,
            ),
          ),

          const Divider(),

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
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        title: const Text(
          "Executive Resume",
        ),
      ),

      body: Row(
        children: [

          Container(
            width: 130,
            color: Colors.green.shade50,

            child: SingleChildScrollView(
              padding:
                  const EdgeInsets.all(15),

              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [

                  const Center(
                    child: CircleAvatar(
                      radius: 35,
                      backgroundColor:
                          Colors.green,
                      child: Icon(
                        Icons.workspace_premium,
                        color: Colors.white,
                        size: 35,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  sideSection(
                    "Contact",
                    "${resume['email'] ?? ''}\n\n${resume['phone'] ?? ''}",
                  ),

                  sideSection(
                    "Address",
                    resume['address'] ?? '',
                  ),

                  sideSection(
                    "Skills",
                    resume['skills'] ?? '',
                  ),

                  sideSection(
                    "Languages",
                    resume['languages'] ?? '',
                  ),

                  sideSection(
                    "GitHub",
                    resume['github'] ?? '',
                  ),

                  sideSection(
                    "LinkedIn",
                    resume['linkedin'] ?? '',
                  ),
                ],
              ),
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              padding:
                  const EdgeInsets.all(20),

              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [

                  Text(
                    resume['name'] ?? '',
                    style: const TextStyle(
                      fontSize: 30,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 5),

                  const Text(
                    "Executive Profile",
                    style: TextStyle(
                      color: Colors.grey,
                    ),
                  ),

                  const SizedBox(height: 25),

                  mainSection(
                    "Professional Summary",
                    resume['objective'] ?? '',
                  ),

                  mainSection(
                    "Experience",
                    resume['experience'] ?? '',
                  ),

                  mainSection(
                    "Projects",
                    resume['projects'] ?? '',
                  ),

                  mainSection(
                    "Education",
                    resume['education'] ?? '',
                  ),

                  mainSection(
                    "Certifications",
                    resume['certifications'] ?? '',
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
        template: "Executive",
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
          ),
        ],
      ),
    );
  }
}