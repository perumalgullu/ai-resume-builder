import 'package:flutter/material.dart';
import 'resume_screen.dart';
import 'my_resumes_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'login_screen.dart';
import 'profile_screen.dart';
import 'ai_resume_screen.dart';
import 'template_screen.dart';
import 'ats_checker_screen.dart';
import 'resume_picker_screen.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'job_match_screen.dart';

import 'interview_question_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F3FF),

      appBar: AppBar(
        backgroundColor: const Color(0xFF6A3CC3),
        elevation: 0,
        title: const Text(
          "AI Resume Builder",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),

actions: [

  Builder(
    builder: (context) {

      final user =
          FirebaseAuth.instance.currentUser;

      final initial =
          (user?.email ?? "U")
              .substring(0, 1)
              .toUpperCase();

      return PopupMenuButton<String>(

        icon: Container(
          padding: const EdgeInsets.all(2),

          decoration: BoxDecoration(
            border: Border.all(
              color: Colors.white38,
              width: 2,
            ),
            shape: BoxShape.circle,
          ),

          child: CircleAvatar(
  radius: 20,
  backgroundColor: Colors.white,
  child: Text(
    initial,
    style: const TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.bold,
      color: Color(0xFF6A3CC3),
    ),
  ),
)
        ),

        onSelected: (value) async {

          if (value == "profile") {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) =>
                    const ProfileScreen(),
              ),
            );
          }

          if (value == "logout") {

            await FirebaseAuth.instance
                .signOut();

            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(
                builder: (_) =>
                    LoginScreen(),
              ),
              (route) => false,
            );
          }
        },

        itemBuilder: (context) => [

  PopupMenuItem<String>(
    enabled: false,
    child: Row(
      children: [

        CircleAvatar(
          radius: 18,
          backgroundColor:
              Colors.deepPurple.shade100,
          child: Text(
            initial,
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: Text(
            user?.email ?? "User",
            overflow:
                TextOverflow.ellipsis,
          ),
        ),
      ],
    ),
  ),

  const PopupMenuDivider(),

  const PopupMenuItem(
    value: "profile",
    child: Row(
      children: [
        Icon(Icons.person_outline),
        SizedBox(width: 10),
        Text("Profile"),
      ],
    ),
  ),

          const PopupMenuItem(
            value: "logout",
            child: Row(
              children: [
                Icon(Icons.logout),
                SizedBox(width: 10),
                Text("Logout"),
              ],
            ),
          ),
        ],
      );
    },
  ),

  const SizedBox(width: 10),
],
      ),



      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const SizedBox(height: 10),

            const Text(
              "Welcome Back 👋",
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Color(0xFF6A3CC3),
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              "Build your professional AI resume easily",
              style: TextStyle(
                fontSize: 16,
                color: Colors.black54,
              ),
            ),
          
            const SizedBox(height: 25),

         

            const SizedBox(height: 25),

            // Main Banner
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(25),

              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFF6A3CC3),
                    Color(0xFFD946EF),
                  ],
                ),
                borderRadius: BorderRadius.circular(25),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  const Text(
                    "Create Professional Resume",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    "Generate ATS-friendly resumes with AI support",
                    style: TextStyle(
                      color: Colors.white70,
                    ),
                  ),

                  const SizedBox(height: 25),

                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                    ),

                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ResumeScreen(),
                        ),
                      );
                    },

                    child: const Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 15,
                      ),
                      child: Text(
                        "Create Resume",
                        style: TextStyle(
                          color: Color(0xFF6A3CC3),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 15),

ElevatedButton.icon(
  style: ElevatedButton.styleFrom(
    backgroundColor: Colors.deepPurple.shade700,
    foregroundColor: Colors.white,
  ),

  icon: const Icon(Icons.folder),

  label: const Text(
    "My Resumes",
    style: TextStyle(
      fontWeight: FontWeight.bold,
    ),
  ),

  onPressed: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => MyResumesScreen(),
      ),
    );
  },
),

            const SizedBox(height: 30),

            const Text(
              "AI Features",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

          const SizedBox(height: 20),

GridView.count(
  shrinkWrap: true,
  physics: const NeverScrollableScrollPhysics(),
  crossAxisCount: 2,
  mainAxisSpacing: 15,
  crossAxisSpacing: 15,
  childAspectRatio: 1.15,

  children: [

    GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => AIResumeScreen(),
          ),
        );
      },
      child: featureCard(
        Icons.auto_awesome,
        "AI Resume",
        Colors.orange,
      ),
    ),

    GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ResumePickerScreen(
              feature: "ats",
            ),
          ),
        );
      },
      child: featureCard(
        Icons.analytics,
        "ATS Checker",
        Colors.green,
      ),
    ),
GestureDetector(
  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            const JobMatchScreen(),
      ),
    );
  },

  child: featureCard(
    Icons.work,
    "Job Match",
    Colors.red,
  ),
),

    GestureDetector(
  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            const TemplateScreen(),
      ),
    );
  },

  child: featureCard(
    Icons.dashboard_customize,
    "Templates",
    Colors.blue,
  ),
),

    GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ResumePickerScreen(
              feature: "cover_letter",
            ),
          ),
        );
      },
      child: featureCard(
        Icons.description,
        "Cover Letter",
        Colors.purple,
      ),
    ),

    GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ResumePickerScreen(
              feature: "interview",
            ),
          ),
        );
      },
      child: featureCard(
        Icons.quiz,
        "Interview Questions",
        Colors.orange,
      ),
    ),
  ],
),
],

),
),


    );
  }
Widget statCard(
  String value,
  String title,
  IconData icon,
) {
  return Container(
    padding: const EdgeInsets.all(15),

    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius:
          BorderRadius.circular(18),
    ),

    child: Column(
      children: [

        Icon(
          icon,
          color: Colors.deepPurple,
        ),

        const SizedBox(height: 8),

        Text(
          value,
          style: const TextStyle(
            fontSize: 18,
            fontWeight:
                FontWeight.bold,
          ),
        ),

        Text(title),
      ],
    ),
  );
}
  Widget featureCard(
      IconData icon,
      String title,
      Color color,
      ) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),

      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          CircleAvatar(
            radius: 24,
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
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget recentResume(String title) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),

      child: ListTile(
        leading: const Icon(
          Icons.description,
          color: Colors.deepPurple,
        ),
        title: Text(title),
        subtitle: const Text("Last updated today"),
        trailing: const Icon(Icons.arrow_forward_ios),
      ),
    );
  }
}