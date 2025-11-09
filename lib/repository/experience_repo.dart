import 'package:hotspot_hosts/model/experience_model.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class ExperiencesRepository {
  final http.Client client;
  final String baseUrl;

  ExperiencesRepository({
    http.Client? client,
    this.baseUrl = 'https://staging.chamberofsecrets.8club.co',
  }) : client = client ?? http.Client();

  Future<List<Experience>> fetchExperiences({bool active = true}) async {
    final uri = Uri.parse('$baseUrl/v1/experiences?active=$active');
    final res = await client.get(
      uri,
      headers: {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      },
    );

    if (res.statusCode >= 200 && res.statusCode < 300) {
      final jsonBody = json.decode(res.body) as Map<String, dynamic>;
      final data = jsonBody['data'] ?? {};
      final experiences = (data['experiences'] as List<dynamic>?) ?? [];
      return experiences
          .map((e) => Experience.fromJson(e as Map<String, dynamic>))
          .toList();
    } else {
      throw Exception('Failed to load experiences: ${res.statusCode}');
    }
  }
}
