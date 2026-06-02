import 'package:flutter/material.dart';
import '../ats_checker_screen.dart';
import '../cover_letter_screen.dart';
import '../../services/pdf_service.dart';

class ModernResumeScreen extends StatelessWidget {
  final Map<String, dynamic> resume;

  const ModernResumeScreen({
    super.key,
    required this.resume,
  });

  Widget sectionCard(
    String title,
    String content,
  ) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(15),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.15),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.deepPurple,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            content.isEmpty
                ? "Not Provided"
                : content,
            style: const TextStyle(
              fontSize: 15,
            ),
          ),
        ],
      ),
    );
  }

  Widget skillChip(String skill) {
    return Container(
      margin: const EdgeInsets.only(
        right: 8,
        bottom: 8,
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 8,
      ),

      decoration: BoxDecoration(
        color: Colors.deepPurple.shade100,
        borderRadius: BorderRadius.circular(30),
      ),

      child: Text(
        skill.trim(),
        style: const TextStyle(
          color: Colors.deepPurple,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final skills =
        (resume['skills'] ?? '')
            .toString()
            .split(',');

    return Scaffold(
      backgroundColor:
          const Color(0xFFF5F3FF),

      appBar: AppBar(
        backgroundColor:
            Colors.deepPurple,
        foregroundColor:
            Colors.white,
        title: const Text(
          "Modern Resume",
        ),
      ),

      body: SingleChildScrollView(
        padding:
            const EdgeInsets.all(20),

        child: Column(
          children: [

            Container(
              width: double.infinity,
              padding:
                  const EdgeInsets.all(20),

              decoration: BoxDecoration(
                gradient:
                    const LinearGradient(
                  colors: [
                    Colors.deepPurple,
                    Colors.purple,
                  ],
                ),
                borderRadius:
                    BorderRadius.circular(
                        20),
              ),

              child: Column(
                children: [

                  CircleAvatar(
                    radius: 45,
                    backgroundColor:
                        Colors.white,
                    child: Icon(
                      Icons.person,
                      size: 50,
                      color: Colors
                          .deepPurple,
                    ),
                  ),

                  const SizedBox(
                      height: 12),

                  Text(
                    resume['name'] ?? '',
                    textAlign:
                        TextAlign.center,
                    style:
                        const TextStyle(
                      color:
                          Colors.white,
                      fontSize: 28,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(
                      height: 5),

                  Text(
                    resume['email'] ?? '',
                    style:
                        const TextStyle(
                      color:
                          Colors.white70,
                    ),
                  ),

                  Text(
                    resume['phone'] ?? '',
                    style:
                        const TextStyle(
                      color:
                          Colors.white70,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            Container(
              width: double.infinity,
              padding:
                  const EdgeInsets.all(15),

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius:
                    BorderRadius.circular(
                        15),
              ),

              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment
                        .start,
                children: [

                  const Text(
                    "Skills",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight:
                          FontWeight.bold,
                      color: Colors
                          .deepPurple,
                    ),
                  ),

                  const SizedBox(
                      height: 10),

                  Wrap(
                    children: skills
                        .map(
                          (e) =>
                              skillChip(e),
                        )
                        .toList(),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            sectionCard(
              "Career Objective",
              resume['objective'] ??
                  '',
            ),

            sectionCard(
              "Education",
              resume['education'] ??
                  '',
            ),

            sectionCard(
              "Experience",
              resume['experience'] ??
                  '',
            ),

            sectionCard(
              "Projects",
              resume['projects'] ??
                  '',
            ),

            sectionCard(
              "Certifications",
              resume['certifications'] ??
                  '',
            ),

            sectionCard(
              "Languages",
              resume['languages'] ??
                  '',
            ),

            sectionCard(
              "GitHub",
              resume['github'] ?? '',
            ),

            sectionCard(
              "LinkedIn",
              resume['linkedin'] ??
                  '',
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
        template: "Modern",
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