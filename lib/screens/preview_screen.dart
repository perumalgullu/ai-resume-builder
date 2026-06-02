import 'package:flutter/material.dart';
import 'dart:io';
import '../services/pdf_service.dart';

class PreviewScreen extends StatelessWidget {
  final String name;
  final String email;
  final String phone;
  final String address;
  final String objective;
  final String education;
  final String skills;
  final String experience;
  final String projects;
  final String certifications;
  final String languages;
  final String github;
  final String linkedin;
  final String? imagePath;

  const PreviewScreen({
    super.key,
    required this.name,
    required this.email,
    required this.phone,
    required this.address,
    required this.objective,
    required this.education,
    required this.skills,
    required this.experience,
    required this.projects,
    required this.certifications,
    required this.languages,
    required this.github,
    required this.linkedin,
    this.imagePath,
});

  Widget sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 20, bottom: 8),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.deepPurple,
        ),
      ),
    );
  }

  Widget sectionContent(String content) {
    return Text(
      content.isEmpty ? "Not Provided" : content,
      style: const TextStyle(fontSize: 16),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F3FF),

      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        title: const Text("Resume Preview"),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Card(
          elevation: 6,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),

          child: Padding(
            padding: const EdgeInsets.all(24),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

               Center(
  child: CircleAvatar(
    radius: 55,
    backgroundColor: Colors.deepPurple,

    backgroundImage:
        imagePath != null
            ? FileImage(File(imagePath!))
            : null,

    child: imagePath == null
        ? const Icon(
            Icons.person,
            size: 50,
            color: Colors.white,
          )
        : null,
  ),
),

                const SizedBox(height: 20),

                Center(
                  child: Text(
                    name,
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(height: 5),

                Center(
                  child: Text(
                    email,
                    style: const TextStyle(
                      color: Colors.grey,
                    ),
                  ),
                ),

                const Divider(height: 35),

                sectionTitle("Contact Information"),
                sectionContent("Phone: $phone"),
                sectionContent("Address: $address"),

                sectionTitle("Career Objective"),
                sectionContent(objective),

                sectionTitle("Education"),
                sectionContent(education),

                sectionTitle("Skills"),
                sectionContent(skills),

                sectionTitle("Experience"),
                sectionContent(experience),

                sectionTitle("Projects"),
                sectionContent(projects),

                sectionTitle("Certifications"),
                sectionContent(certifications),

                sectionTitle("Languages"),
                sectionContent(languages),

                sectionTitle("GitHub"),
                sectionContent(github),

                sectionTitle("LinkedIn"),
                sectionContent(linkedin),

                const SizedBox(height: 30),

                SizedBox(
                  width: double.infinity,
                  height: 55,

                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurple,
                      foregroundColor: Colors.white,
                    ),

                    onPressed: () {
 PdfService.generatePdf(
  template: "Modern",
  name: name,
  email: email,
  phone: phone,
  address: address,
  objective: objective,
  education: education,
  skills: skills,
  experience: experience,
  projects: projects,
  certifications: certifications,
  languages: languages,
  github: github,
  linkedin: linkedin,
);
},

                    icon: const Icon(Icons.picture_as_pdf),
                    label: const Text(
                      "Download Resume PDF",
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}