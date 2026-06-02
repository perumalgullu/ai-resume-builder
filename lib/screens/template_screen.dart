import 'package:flutter/material.dart';
import 'template_preview_screen.dart';
import 'resume_picker_screen.dart';

class TemplateScreen extends StatefulWidget {
  const TemplateScreen({super.key});

  @override
  State<TemplateScreen> createState() => _TemplateScreenState();
}

class _TemplateScreenState extends State<TemplateScreen> {
  String selectedTemplate = "";

  Widget templateCard({
    required String title,
    required String subtitle,
    required Color color,
    required IconData icon,
  }) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 28,
              backgroundColor: color.withOpacity(0.15),
              child: Icon(
                icon,
                color: color,
                size: 30,
              ),
            ),

            const SizedBox(height: 15),

            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.black54,
              ),
            ),
 const SizedBox(height: 15),

Column(
  children: [

    SizedBox(
      width: double.infinity,
      height: 45,
      child: OutlinedButton.icon(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => TemplatePreviewScreen(
                templateName: title,
              ),
            ),
          );
        },
        icon: const Icon(
          Icons.visibility,
          size: 18,
        ),
        label: const Text(
          "Preview",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    ),

    const SizedBox(height: 10),

    SizedBox(
      width: double.infinity,
      height: 45,
      child: ElevatedButton.icon(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => ResumePickerScreen(
  feature: "template",
  template: title,
)
            ),
          );
        },
        icon: const Icon(
          Icons.check_circle,
          size: 18,
        ),
        label: const Text(
          "Use Template",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    ),
  ],
),

          ],
        ),
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F3FF),

      appBar: AppBar(
        backgroundColor: const Color(0xFF6A3CC3),
        foregroundColor: Colors.white,
        title: const Text("Resume Templates"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Choose Your Template",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              "Select a professional resume design",
              style: TextStyle(
                color: Colors.black54,
              ),
            ),

            const SizedBox(height: 20),

            if (selectedTemplate.isNotEmpty)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.green.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Text(
                  "Selected Template: $selectedTemplate",
                  style: const TextStyle(
                    color: Colors.green,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

            const SizedBox(height: 20),

            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                childAspectRatio: 0.7,
                children: [
                  templateCard(
                    title: "Modern",
                    subtitle: "Best for Developers",
                    color: Colors.purple,
                    icon: Icons.auto_awesome,
                  ),

                  templateCard(
                    title: "Professional",
                    subtitle: "Corporate Style",
                    color: Colors.blue,
                    icon: Icons.business_center,
                  ),

                  templateCard(
                    title: "Executive",
                    subtitle: "Premium Layout",
                    color: Colors.green,
                    icon: Icons.workspace_premium,
                  ),

                  templateCard(
                    title: "Student",
                    subtitle: "Freshers & Internships",
                    color: Colors.orange,
                    icon: Icons.school,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}