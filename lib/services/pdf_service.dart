import 'dart:io';

import 'package:open_filex/open_filex.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

class PdfService {
  static Future<void> generatePdf({
    required String template,
    required String name,
    required String email,
    required String phone,
    required String address,
    required String objective,
    required String education,
    required String skills,
    required String experience,
    required String projects,
    required String certifications,
    required String languages,
    required String github,
    required String linkedin,
  }) async {
    final pdf = pw.Document();

// Clean unwanted bullet symbols
objective = objective.replaceAll('•', '-');
education = education.replaceAll('•', '-');
skills = skills
    .replaceAll('•', '')
    .replaceAll('□', '');
experience = experience.replaceAll('•', '-');
projects = projects.replaceAll('•', '-');
certifications = certifications.replaceAll('•', '-');
languages = languages.replaceAll('•', '-');

PdfColor themeColor;
    switch (template) {
      case "Professional":
        themeColor = PdfColors.blue;
        break;

      case "Executive":
        themeColor = PdfColors.green;
        break;

      case "Student":
        themeColor = PdfColors.orange;
        break;

      default:
        themeColor = PdfColors.deepPurple;
    }
    final skillsList = skills
    .replaceAll('•', '')
    .replaceAll('□', '')
    .replaceAll('\n', ',')
    .split(',')
    .where((s) => s.trim().isNotEmpty)
    .toList();

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        build: (context) => [

          pw.Container(
  width: double.infinity,
  padding: const pw.EdgeInsets.all(30),

  decoration: pw.BoxDecoration(
    color: themeColor,
  ),

            child: pw.Column(
              children: [

                pw.Text(
                  name.toUpperCase(),
                  style: pw.TextStyle(
                    color: PdfColors.white,
                    fontSize: 28,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),

                pw.SizedBox(height: 5),

                pw.Text(
                  email,
                  style: const pw.TextStyle(
                    color: PdfColors.white,
                  ),
                ),

                pw.Text(
                  phone,
                  style: const pw.TextStyle(
                    color: PdfColors.white,
                  ),
                ),
              ],
            ),
          ),

          pw.SizedBox(height: 15),

          pw.Text("Address: $address"),
pw.Text("GitHub: $github"),
pw.Text("LinkedIn: $linkedin"),

          pw.Divider(),

          section(
            "Career Objective",
            objective,
            themeColor,
          ),

          section(
            "Education",
            education,
            themeColor,
          ),

          pw.Text(
  "Skills",
  style: pw.TextStyle(
    fontSize: 16,
    fontWeight:
        pw.FontWeight.bold,
    color: themeColor,
  ),
),

pw.SizedBox(height: 8),

pw.Wrap(
  spacing: 8,
  runSpacing: 8,

  children: skillsList
      .map(
        (skill) => pw.Container(
          padding:
              const pw.EdgeInsets.symmetric(
            horizontal: 10,
            vertical: 5,
          ),

          decoration:
              pw.BoxDecoration(
            color:
                PdfColors.deepPurple100,
          ),

          child: pw.Text(
  skill.trim(),
  style: const pw.TextStyle(
    color: PdfColors.white,
  ),
),
        ),
      )
      .toList(),
),

pw.SizedBox(height: 15),

          section(
            "Experience",
            experience,
            themeColor,
          ),

          section(
            "Projects",
            projects,
            themeColor,
          ),

          section(
            "Certifications",
            certifications,
            themeColor,
          ),

          section(
            "Languages",
            languages,
            themeColor,
          ),
        ],
      ),
    );

    final directory =
        await getApplicationDocumentsDirectory();

    final file = File(
      "${directory.path}/${name}_Resume.pdf",
    );

    await file.writeAsBytes(
      await pdf.save(),
    );

    await OpenFilex.open(file.path);
  }

  static pw.Widget section(
  String title,
  String content,
  PdfColor color,
) {
  return pw.Container(
    margin: const pw.EdgeInsets.only(
      bottom: 15,
    ),

    child: pw.Column(
      crossAxisAlignment:
          pw.CrossAxisAlignment.start,

      children: [

        pw.Text(
          title,
          style: pw.TextStyle(
            fontSize: 16,
            fontWeight:
                pw.FontWeight.bold,
            color: color,
          ),
        ),

        pw.SizedBox(height: 8),

        pw.Container(
          width: double.infinity,
          padding:
              const pw.EdgeInsets.all(12),

          decoration: pw.BoxDecoration(
  color: PdfColors.grey100,
  borderRadius:
      pw.BorderRadius.circular(10),
  border: pw.Border.all(
    color: PdfColors.grey300,
  ),
),

          child: pw.Text(
            content.isEmpty
                ? "Not Provided"
                : content,
          ),
        ),
      ],
    ),
  );
}
}