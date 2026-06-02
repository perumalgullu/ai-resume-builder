import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'ats_checker_screen.dart';
import 'cover_letter_screen.dart';
import 'interview_question_screen.dart';
import 'resume_detail_screen.dart';
import 'job_match_result_screen.dart';

class ResumePickerScreen extends StatelessWidget {
  final String feature;
  final String? template;
  final String? jobDescription;

  const ResumePickerScreen({
    super.key,
    required this.feature,
    this.template,
    this.jobDescription,
  });

  @override
  Widget build(BuildContext context) {
    final user =
        FirebaseAuth.instance.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Choose Resume",
        ),
      ),

      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('resumes')
            .where(
              'userId',
              isEqualTo: user?.uid,
            )
            .snapshots(),

        builder: (context, snapshot) {
          if (snapshot.connectionState ==
              ConnectionState.waiting) {
            return const Center(
              child:
                  CircularProgressIndicator(),
            );
          }

          if (!snapshot.hasData ||
              snapshot.data!.docs.isEmpty) {
            return const Center(
              child: Text(
                "No resumes found",
              ),
            );
          }

          final resumes =
              snapshot.data!.docs;

          return ListView.builder(
            itemCount: resumes.length,

            itemBuilder: (context, index) {
              final data =
                  resumes[index].data()
                      as Map<String, dynamic>;

              return Card(
                margin:
                    const EdgeInsets.all(10),

                child: ListTile(
                  leading: const Icon(
                    Icons.description,
                  ),

                  title: Text(
                    data['name'] ?? '',
                  ),

                  subtitle: Text(
                    data['email'] ?? '',
                  ),
                  

                
                    onTap: () {

 if (feature == "template") {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => ResumeDetailScreen(
        resume: data,
        template: template,
      ),
    ),
  );
  return;
}
                    if (feature == "ats") {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              ATSCheckerScreen(
                            resume: data,
                          ),
                        ),
                      );
                    }
                    if (feature == "interview") {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) =>
          InterviewQuestionScreen(
        resume: data,
      ),
    ),
  );
}
if (feature == "job_match") {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => JobMatchResultScreen(
  resume: data,
  jobDescription:
      jobDescription ?? "",
)
    ),
  );
}

                    if (feature ==
                        "cover_letter") {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              CoverLetterScreen(
                            resume: data,
                          ),
                        ),
                      );
                    }
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}