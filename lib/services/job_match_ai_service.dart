import 'dart:convert';
import 'package:http/http.dart' as http;

class JobMatchAIService {
  static const String apiKey = "API_KEY";

  static Future<String> analyze({
    required Map<String, dynamic> resume,
    required String jobDescription,
  }) async {

    final prompt = """
Compare this resume with the job description.

Resume:
Name: ${resume['name']}
Skills: ${resume['skills']}
Experience: ${resume['experience']}
Projects: ${resume['projects']}

Job Description:
$jobDescription

Return ONLY this format:

Match Score: XX%

Strengths:
- item 1
- item 2

Missing Skills:
- item 1
- item 2

Suggestions:
- item 1
- item 2
""";

    final response = await http.post(
      Uri.parse(
        "https://openrouter.ai/api/v1/chat/completions",
      ),
      headers: {
        "Authorization": "Bearer $apiKey",
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "model": "openai/gpt-4o-mini",
        "messages": [
          {
            "role": "user",
            "content": prompt,
          }
        ]
      }),
    );

    final data = jsonDecode(response.body);

    return data["choices"][0]["message"]["content"];
  }
}