import 'package:flutter/material.dart';

class TemplatePreviewScreen extends StatelessWidget {
  final String templateName;

  const TemplatePreviewScreen({
    super.key,
    required this.templateName,
  });

  Color getThemeColor() {
    switch (templateName) {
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F3FF),

      appBar: AppBar(
        backgroundColor: getThemeColor(),
        foregroundColor: Colors.white,
        title: Text("$templateName Template"),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: _buildTemplatePreview(),
      ),
    );
  }

  Widget _buildTemplatePreview() {
    switch (templateName) {
      case "Modern":
        return modernTemplate();

      case "Professional":
        return professionalTemplate();

      case "Executive":
        return executiveTemplate();

      case "Student":
        return studentTemplate();

      default:
        return modernTemplate();
    }
  }

  Widget modernTemplate() {
    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(25),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            const Text(
              "S. Perrumal",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const Text(
              "Data Engineer",
            ),

            const SizedBox(height: 15),

            const Divider(),

            const Text(
              "SKILLS",
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Wrap(
              spacing: 8,
              children: [
                chip("Python"),
                chip("SQL"),
                chip("Hadoop"),
                chip("Spark"),
              ],
            ),

            const SizedBox(height: 20),

            const Text(
              "PROJECTS",
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              "• AI Resume Builder",
            ),

            const Text(
              "• Smart Attendance System",
            ),

            const Text(
              "• E-Waste Management",
            ),
          ],
        ),
      ),
    );
  }

  Widget professionalTemplate() {
    return Card(
      elevation: 8,

      child: Padding(
        padding: const EdgeInsets.all(25),

        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: const [

            Center(
              child: Text(
                "S. Perrumal",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),
            ),

            SizedBox(height: 20),

            Text(
              "PROFESSIONAL SUMMARY",
              style: TextStyle(
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            Divider(),

            Text(
              "Aspiring Data Engineer with strong technical skills and project experience.",
            ),

            SizedBox(height: 20),

            Text(
              "EXPERIENCE",
              style: TextStyle(
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            Divider(),

            Text(
              "• AI Smart Attendance System",
            ),

            Text(
              "• AI Resume Builder",
            ),
          ],
        ),
      ),
    );
  }

  Widget executiveTemplate() {
    return Card(
      elevation: 8,

      child: Row(
        children: [

          Container(
            width: 120,
            padding:
                const EdgeInsets.all(15),

            color: Colors.green,

            child: const Column(
              mainAxisSize:
                  MainAxisSize.min,

              children: [

                Icon(
                  Icons.person,
                  color: Colors.white,
                  size: 50,
                ),

                SizedBox(height: 20),

                Text(
                  "SKILLS",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight:
                        FontWeight.bold,
                  ),
                ),

                SizedBox(height: 10),

                Text(
                  "Python\nSQL\nSpark",
                  style: TextStyle(
                    color:
                        Colors.white70,
                  ),
                ),
              ],
            ),
          ),

          const Expanded(
            child: Padding(
              padding:
                  EdgeInsets.all(20),

              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [

                  Text(
                    "S. Perrumal",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 15),

                  Text(
                    "ACHIEVEMENTS",
                    style: TextStyle(
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  Divider(),

                  Text(
                    "• Built AI Resume Builder",
                  ),

                  Text(
                    "• Developed Smart Attendance System",
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget studentTemplate() {
    return Card(
      elevation: 8,

      child: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: const [

            Text(
              "S. Perrumal",
              style: TextStyle(
                fontSize: 26,
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            SizedBox(height: 15),

            Text(
              "CAREER OBJECTIVE",
              style: TextStyle(
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            Divider(),

            Text(
              "Seeking opportunities to grow as a Data Engineer.",
            ),

            SizedBox(height: 20),

            Text(
              "EDUCATION",
              style: TextStyle(
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            Divider(),

            Text(
              "Madras Christian College",
            ),

            SizedBox(height: 20),

            Text(
              "PROJECTS",
              style: TextStyle(
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            Divider(),

            Text(
              "• AI Resume Builder",
            ),

            Text(
              "• E-Waste Management Platform",
            ),
          ],
        ),
      ),
    );
  }

  Widget chip(String text) {
    return Container(
      padding:
          const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 8,
      ),

      decoration: BoxDecoration(
        color: Colors.deepPurple
            .withOpacity(0.15),
        borderRadius:
            BorderRadius.circular(20),
      ),

      child: Text(
        text,
        style: const TextStyle(
          fontWeight:
              FontWeight.bold,
        ),
      ),
    );
  }
}