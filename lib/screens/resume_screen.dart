import 'package:flutter/material.dart';
import 'preview_screen.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import '../services/firestore_service.dart';

class ResumeScreen extends StatefulWidget {

  final String? objective;
  final String? education;
  final String? skills;
  final String? experience;
  final String? projects;
  final String? certifications;
  final String? languages;

  const ResumeScreen({
    super.key,
    this.objective,
    this.education,
    this.skills,
    this.experience,
    this.projects,
    this.certifications,
    this.languages,
  });

  @override
  State<ResumeScreen> createState() =>
      _ResumeScreenState();
}

class _ResumeScreenState extends State<ResumeScreen> {

  final _formKey = GlobalKey<FormState>();

  final nameController =
      TextEditingController();

  final emailController =
      TextEditingController();

  final phoneController =
      TextEditingController();

  final addressController =
      TextEditingController();

  final objectiveController =
      TextEditingController();

  final educationController =
      TextEditingController();

  final skillsController =
      TextEditingController();

  final experienceController =
      TextEditingController();

  final projectController =
      TextEditingController();

  final certificationController =
      TextEditingController();

  final languageController =
      TextEditingController();

  final githubController =
      TextEditingController();

  final linkedinController =
      TextEditingController();

  File? profileImage;

  final ImagePicker picker =
      ImagePicker();

  @override
  void initState() {
    super.initState();

    objectiveController.text =
        widget.objective ?? '';

    educationController.text =
        widget.education ?? '';

    skillsController.text =
        widget.skills ?? '';

    experienceController.text =
        widget.experience ?? '';

    projectController.text =
        widget.projects ?? '';

    certificationController.text =
    widget.certifications ?? '';

    languageController.text =
    widget.languages ?? '';    
  }

  Future<void> pickImage() async {

    final XFile? image =
        await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );

    if (image != null) {
      setState(() {
        profileImage =
            File(image.path);
      });
    }
  }

  Future<void> saveResumeToFirebase() async {

    try {

      await FirestoreService()
          .saveResume(
        name: nameController.text,
        email: emailController.text,
        phone: phoneController.text,
        address: addressController.text,
        objective:
            objectiveController.text,
        education:
            educationController.text,
        skills: skillsController.text,
        experience:
            experienceController.text,
        projects:
            projectController.text,
        certifications:
            certificationController.text,
        languages:
            languageController.text,
        github:
            githubController.text,
        linkedin:
            linkedinController.text,
      );

      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            "Resume Saved Successfully",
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
    }
  }



  Widget sectionTitle(String title) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 15),
    child: Text(
      title,
      style: const TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.bold,
        color: Colors.deepPurple,
      ),
    ),
  );
}

Widget buildTextField({
  required String label,
  required IconData icon,
  required TextEditingController controller,
  int maxLines = 1,
}) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 16),
    child: TextFormField(
      controller: controller,
      maxLines: maxLines,
      validator: (value) {
        if (value == null ||
            value.trim().isEmpty) {
          return "Please enter $label";
        }
        return null;
      },
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(15),
        ),
      ),
    ),
  );
}

@override
Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F3FF),

      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        title: const Text("Create Resume"),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Form(
          key: _formKey,

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Center(
  child: Column(
    children: [

      GestureDetector(
        onTap: pickImage,

        child: CircleAvatar(
          radius: 60,

          backgroundColor: Colors.deepPurple.shade100,

          backgroundImage:
              profileImage != null
                  ? FileImage(profileImage!)
                  : null,

          child: profileImage == null
              ? const Icon(
                  Icons.camera_alt,
                  size: 35,
                  color: Colors.deepPurple,
                )
              : null,
        ),
      ),

      const SizedBox(height: 10),

      const Text(
        "Tap to Upload Profile Photo",
        style: TextStyle(
          color: Colors.grey,
        ),
      ),
    ],
  ),
),
              const SizedBox(height: 20),

SizedBox(
  width: double.infinity,
  height: 55,

  child: ElevatedButton.icon(
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.green,
      foregroundColor: Colors.white,
    ),

    onPressed: saveResumeToFirebase,

    icon: const Icon(Icons.save),

    label: const Text(
      "Save Resume",
      style: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    ),
  ),
),

const SizedBox(height: 20),

              const Center(
                child: Text(
                  "Build Your Professional Resume",
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple,
                  ),
                ),
              ),

              const SizedBox(height: 30),

              sectionTitle("Personal Information"),

              buildTextField(
                label: "Full Name",
                icon: Icons.person,
                controller: nameController,
              ),

              buildTextField(
                label: "Email",
                icon: Icons.email,
                controller: emailController,
              ),

              buildTextField(
                label: "Phone Number",
                icon: Icons.phone,
                controller: phoneController,
              ),

              buildTextField(
                label: "Address",
                icon: Icons.location_on,
                controller: addressController,
                maxLines: 2,
              ),

              sectionTitle("Career Objective"),

              buildTextField(
                label: "Career Objective",
                icon: Icons.flag,
                controller: objectiveController,
                maxLines: 4,
              ),

              sectionTitle("Education"),

              buildTextField(
                label: "Education Details",
                icon: Icons.school,
                controller: educationController,
                maxLines: 4,
              ),

              sectionTitle("Skills"),

              buildTextField(
                label: "Skills",
                icon: Icons.workspace_premium,
                controller: skillsController,
                maxLines: 3,
              ),

              sectionTitle("Experience"),

              buildTextField(
                label: "Work Experience",
                icon: Icons.work,
                controller: experienceController,
                maxLines: 4,
              ),

              sectionTitle("Projects"),

              buildTextField(
                label: "Projects",
                icon: Icons.code,
                controller: projectController,
                maxLines: 4,
              ),

              sectionTitle("Certifications"),

              buildTextField(
                label: "Certifications",
                icon: Icons.verified,
                controller: certificationController,
                maxLines: 3,
              ),

              sectionTitle("Languages"),

              buildTextField(
                label: "Languages",
                icon: Icons.language,
                controller: languageController,
              ),

              sectionTitle("Professional Links"),

              buildTextField(
                label: "GitHub Profile",
                icon: Icons.link,
                controller: githubController,
              ),

              buildTextField(
                label: "LinkedIn Profile",
                icon: Icons.link,
                controller: linkedinController,
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 55,

                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    foregroundColor: Colors.white,
                  ),

                  icon: const Icon(Icons.preview),

                  label: const Text(
                    "Preview Resume",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  onPressed: () {
                    if (_formKey.currentState!.validate()) {

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => 
                          PreviewScreen(

                           imagePath: profileImage?.path,
            
                            name: nameController.text,
                            email: emailController.text,
                            phone: phoneController.text,
                            address: addressController.text,
                            objective: objectiveController.text,
                            education: educationController.text,
                            skills: skillsController.text,
                            experience: experienceController.text,
                            projects: projectController.text,
                            certifications: certificationController.text,
                            languages: languageController.text,
                            github: githubController.text,
                            linkedin: linkedinController.text,
                          ),
                        ),
                      );
                    }
                  },
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}