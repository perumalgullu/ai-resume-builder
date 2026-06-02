import 'dart:convert';
import 'package:http/http.dart' as http;

class AIService {
  static const String apiKey =
      "API_KEY";

  static const String baseUrl =
      "https://openrouter.ai/api/v1/chat/completions";

  static Map<String, String> parseResume(String text) {
    Map<String, String> data = {};

    List<String> sections = [
      "OBJECTIVE",
      "EDUCATION",
      "SKILLS",
      "EXPERIENCE",
      "PROJECTS",
      "CERTIFICATIONS",
      "LANGUAGES"
    ];

    for (int i = 0; i < sections.length; i++) {
      String current = sections[i];

      int start = text.indexOf("$current:");

      if (start == -1) continue;

      int end = text.length;

      if (i < sections.length - 1) {
        int next = text.indexOf("${sections[i + 1]}:");

        if (next != -1) {
          end = next;
        }
      }

      data[current] = text
          .substring(start + current.length + 1, end)
          .trim();
    }

    return data;
  }

  static Future<String> generateResume({
    required String role,
    required String skills,
  }) async {
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {
        "Authorization": "Bearer $apiKey",
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "model": "google/gemini-2.5-flash-lite",
        "messages": [
          {
            "role": "user",
            "content": """
Write ONLY one professional resume summary.

Role: $role

Skills: $skills

Rules:
- Maximum 120 words
- ATS friendly
- Professional tone
- No explanations
- No options
- Return only summary text
"""
          }
        ]
      }),
    );

    final data = jsonDecode(response.body);

    if (data["choices"] == null) {
      throw Exception(data.toString());
    }

    return data["choices"][0]["message"]["content"];
  }

  static Future<String> checkATS({
    required String resumeText,
  }) async {
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {
        "Authorization": "Bearer $apiKey",
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "model": "google/gemini-2.5-flash-lite",
        "messages": [
          {
            "role": "user",
            "content": """
Analyze this resume.

Resume:

$resumeText

Return ONLY:

ATS SCORE:
XX/100

STRENGTHS:
• Point 1
• Point 2
• Point 3

MISSING KEYWORDS:
• Keyword 1
• Keyword 2
• Keyword 3

SUGGESTIONS:
• Suggestion 1
• Suggestion 2
• Suggestion 3

Rules:
- Maximum 3 points per section
- Keep each point under 10 words
- No paragraphs
- No explanations
- ATS recruiter style
"""
          }
        ]
      }),
    );

    final data = jsonDecode(response.body);

    if (data["choices"] == null) {
      throw Exception(data.toString());
    }

    return data["choices"][0]["message"]["content"];
  }
static Future<String> generateCoverLetter({
  required String name,
  required String role,
  required String skills,
  required String projects,
}) async {
  final response = await http.post(
    Uri.parse(baseUrl),
    headers: {
      "Authorization": "Bearer $apiKey",
      "Content-Type": "application/json",
    },
    body: jsonEncode({
      "model": "google/gemini-2.5-flash-lite",
      "messages": [
        {
          "role": "user",
          "content": """
Write a professional cover letter.

Candidate Name: $name
Role: $role

Skills:
$skills

Projects:
$projects

Rules:
- Professional tone
- Maximum 250 words
- Ready to submit
- No explanations
- Return only cover letter
"""
        }
      ]
    }),
  );

  final data = jsonDecode(response.body);

  if (data["choices"] == null) {
    throw Exception(data.toString());
  }

  return data["choices"][0]["message"]["content"];
}
static Future<String> generateInterviewQuestions({
  required String skills,
  required String projects,
}) async {
  final response = await http.post(
    Uri.parse(baseUrl),
    headers: {
      "Authorization": "Bearer $apiKey",
      "Content-Type": "application/json",
    },
    body: jsonEncode({
      "model": "google/gemini-2.5-flash-lite",
      "messages": [
        {
          "role": "user",
          "content": """
Generate interview questions.

Skills:
$skills

Projects:
$projects

Return EXACTLY:

TECHNICAL QUESTIONS:
1.
2.
3.
4.
5.

PROJECT QUESTIONS:
1.
2.
3.

HR QUESTIONS:
1.
2.
3.
"""
        }
      ]
    }),
  );

  final data = jsonDecode(response.body);

  if (data["choices"] == null) {
    throw Exception(data.toString());
  }

  return data["choices"][0]["message"]["content"];
}
static Future<String> analyzeJobMatch({
  required Map<String, dynamic> resume,
  required String jobDescription,
}) async {

  final response = await http.post(
    Uri.parse(baseUrl),

    headers: {
      "Authorization": "Bearer $apiKey",
      "Content-Type": "application/json",
    },

    body: jsonEncode({
      "model": "google/gemini-2.5-flash-lite",

      "messages": [
        {
          "role": "user",

          "content": """
Compare this resume with the job description.

Resume:

Name:
${resume['name']}

Skills:
${resume['skills']}

Experience:
${resume['experience']}

Projects:
${resume['projects']}

Job Description:

$jobDescription

Return ONLY in this format:

MATCH SCORE:
85%

STRENGTHS:
• Point 1
• Point 2
• Point 3

MISSING SKILLS:
• Skill 1
• Skill 2
• Skill 3

SUGGESTIONS:
• Suggestion 1
• Suggestion 2
• Suggestion 3
"""
        }
      ]
    }),
  );

  final data = jsonDecode(response.body);

  if (data["choices"] == null) {
    throw Exception(data.toString());
  }

  return data["choices"][0]["message"]["content"];
}
  static Future<String> generateFullResume({
    required String role,
    required String skills,
  }) async {
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {
        "Authorization": "Bearer $apiKey",
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "model": "google/gemini-2.5-flash-lite",
        "messages": [
          {
            "role": "user",
            "content": """
Generate a concise ATS-friendly resume for a fresher.

Role: $role

Skills: $skills

Rules:
- Keep content short and professional.
- Use bullet points (•).
- Do NOT generate long paragraphs.
- Do NOT use placeholders.
- Generate realistic examples.
- Maximum 3 bullet points for each section.

Return EXACTLY in this format:

OBJECTIVE:
...

EDUCATION:
...

SKILLS:
...

EXPERIENCE:
...

PROJECTS:
...

CERTIFICATIONS:
...

LANGUAGES:
...
"""
          }
        ]
      }),
    );
   print(response.statusCode);
print(response.body);
    final data = jsonDecode(response.body);

    if (data["choices"] == null) {
      throw Exception(data.toString());
    }

    return data["choices"][0]["message"]["content"];
  }
}