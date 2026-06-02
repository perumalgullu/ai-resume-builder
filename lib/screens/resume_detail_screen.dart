import 'package:flutter/material.dart';
import '../services/pdf_service.dart';
import 'ats_checker_screen.dart';
import 'templates/modern_resume.dart';
import 'templates/professional_resume.dart';
import 'templates/executive_resume.dart';
import 'templates/student_resume.dart';
import 'cover_letter_screen.dart';

class ResumeDetailScreen extends StatelessWidget {
  final Map<String, dynamic> resume;
  final String? template;

  const ResumeDetailScreen({
    super.key,
    required this.resume,
    this.template,
  });

  Color getThemeColor() {
    switch (template) {
      case "Modern":
        return Colors.deepPurple;
      case "Professional":
        return Colors.blue;
      case "Executive":
        return Colors.green;
      case "Student":
        return Colors.orange;
      default:
        return Colors.deepPurple;
    }
  }

  String getTitle() {
    switch (template) {
      case "Modern":
        return "Modern Resume";
      case "Professional":
        return "Professional Resume";
      case "Executive":
        return "Executive Resume";
      case "Student":
        return "Student Resume";
      default:
        return "Resume Details";
    }
  }

 @override
Widget build(BuildContext context) {

  if (template == "Modern") {
    return ModernResumeScreen(
      resume: resume,
    );
  }
  if (template == "Professional") {
  return ProfessionalResumeScreen(
    resume: resume,
  );
}
if (template == "Executive") {
  return ExecutiveResumeScreen(
    resume: resume,
  );
}
if (template == "Student") {
  return StudentResumeScreen(
    resume: resume,
  );
}

  return Scaffold(
      backgroundColor: const Color(0xFFF5F3FF),

      appBar: AppBar(
  backgroundColor: getThemeColor(),
  foregroundColor: Colors.white,
  title: Text(getTitle()),
),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Card(
          elevation: 5,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),

          child: Padding(
            padding: const EdgeInsets.all(20),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Center(
                  child: CircleAvatar(
                    radius: 50,
                    backgroundColor: getThemeColor().withOpacity(0.15),
child: Icon(
  Icons.person,
  size: 55,
  color: getThemeColor(),
),
                  ),
                ),

                const SizedBox(height: 20),

                Center(
                  child: Text(
                    resume['name'] ?? '',
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                const Divider(),

                detail("Email", resume['email']),
                detail("Phone", resume['phone']),
                detail("Address", resume['address']),
                detail("Career Objective", resume['objective']),
                detail("Education", resume['education']),
                detail("Skills", resume['skills']),
                detail("Experience", resume['experience']),
                detail("Projects", resume['projects']),
                detail("Certifications", resume['certifications']),
                detail("Languages", resume['languages']),
                detail("GitHub", resume['github']),
                detail("LinkedIn", resume['linkedin']),

                const SizedBox(height: 30),

                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                    ),
                    icon: const Icon(Icons.picture_as_pdf),
                    label: const Text(
                      "Download PDF",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    onPressed: () {
                      PdfService.generatePdf(
                        template: template ?? "Modern",
                        name: resume['name'] ?? '',
                        email: resume['email'] ?? '',
                        phone: resume['phone'] ?? '',
                        address: resume['address'] ?? '',
                        objective: resume['objective'] ?? '',
                        education: resume['education'] ?? '',
                        skills: resume['skills'] ?? '',
                        experience: resume['experience'] ?? '',
                        projects: resume['projects'] ?? '',
                        certifications:
                            resume['certifications'] ?? '',
                        languages:
                            resume['languages'] ?? '',
                        github: resume['github'] ?? '',
                        linkedin: resume['linkedin'] ?? '',
                      );
                    },
                  ),
                ),

                const SizedBox(height: 15),

SizedBox(
  width: double.infinity,
  height: 55,
  child: ElevatedButton.icon(
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.green,
      foregroundColor: Colors.white,
    ),
    icon: const Icon(Icons.analytics),
    label: const Text(
      "Check ATS Score",
      style: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    ),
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

const SizedBox(height: 15),

SizedBox(
  width: double.infinity,
  height: 55,
  child: ElevatedButton.icon(
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.blue,
      foregroundColor: Colors.white,
    ),
    icon: const Icon(Icons.description),
    label: const Text(
      "Generate Cover Letter",
      style: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    ),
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
      ),
    );
  }

  Widget detail(String title, dynamic value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Text(
            title,
            style:TextStyle(
              fontWeight: FontWeight.bold,
              color: getThemeColor(),
              fontSize: 18,
            ),
          ),

          const SizedBox(height: 5),

          Text(
            value?.toString() ?? "",
            style: const TextStyle(
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}