import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/cv_model.dart';

class AIService {
  static const String _apiKey = 'AQ.Ab8RN6IWu3Diot5CklTvfEOilLU9WspqHS_dciIu1HiwI-GDyQ';
  static const String _baseUrl = 'https://generativelanguage.googleapis.com/v1beta/models/gemini-1.5-flash:generateContent';
  static Future<Map<String, String>> enhanceCV(CVModel cv) async {
    final prompt = _buildPrompt(cv);
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl?key=$_apiKey'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'contents': [{'parts': [{'text': prompt}]}],
        }),
      );
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final text = data['candidates'][0]['content']['parts'][0]['text'] as String;
        return _parseResponse(text);
      }
      throw Exception('AI Error: ${response.statusCode}');
    } catch (e) {
      throw Exception('Connection Error: $e');
    }
  }

  static String _buildPrompt(CVModel cv) {
    final info = cv.personalInfo;
    final exp = cv.workExperiences
        .map((e) => '${e.title} at ${e.company} (${e.startDate} - ${e.isPresent ? "Present" : e.endDate}): ${e.bullets.join(", ")}')
        .join('\n');
    return '''You are a professional CV writer. Return ONLY a JSON object with keys:
"summary": professional 3-sentence ATS-optimized summary
"cover_letter": compelling 3-paragraph cover letter
"tips": 3 interview tips as a string

Name: ${info.fullName}, Title: ${info.jobTitle}, Location: ${info.location}
Skills: ${cv.skills.join(", ")}
Experience:\n$exp
Education: ${cv.educations.map((e) => "${e.degree} from ${e.institution}").join(", ")}

Return ONLY JSON, no markdown.''';
  }

  static Map<String, String> _parseResponse(String text) {
    try {
      final clean = text.replaceAll('```json', '').replaceAll('```', '').trim();
      final j = jsonDecode(clean);
      return {
        'summary': j['summary'] ?? '',
        'cover_letter': j['cover_letter'] ?? '',
        'tips': j['tips'] ?? '',
      };
    } catch (_) {
      return {'summary': text, 'cover_letter': '', 'tips': ''};
    }
  }
}