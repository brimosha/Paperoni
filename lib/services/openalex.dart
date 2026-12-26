import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/paper.dart';
class OpenAlexService {

  String? reconstructAbstract(Map<String, dynamic>? invertedIndex) {
  if (invertedIndex == null) {
    return null;
  }

  final words = <int, String>{};

  invertedIndex.forEach((word, positions) {
    for (final position in positions as List<dynamic>) {
      words[position as int] = word;
    }
  });

  final sortedPositions = words.keys.toList()..sort();

  return sortedPositions.map((position) => words[position]!).join(' ');
  }
   
  Future<List<Paper>> searchPapers(String query) async {
  final url = Uri.https(
  'api.openalex.org',
  '/works',
   {
    'search': query,
    'api_key': const String.fromEnvironment('APIkey'),
   },
  );

  final response = await http.get(url);

   if (response.statusCode == 200) {
    final data = jsonDecode(response.body);
    final List<dynamic> results = data['results'];

     final papers = results.map((item) {
      final authorships = item['authorships'] as List<dynamic>? ?? [];

      final authors = authorships
          .map((authorship) => authorship['author']?['display_name'])
          .whereType<String>()
          .toList();

      print(const String.fromEnvironment('APIkey').isNotEmpty);

      return Paper(
        id: item['id'],
        title: item['title'] ?? 'Untitled paper',
        authors: authors,
        publicationYear: item['publication_year'],
        abstractText: reconstructAbstract(item['abstract_inverted_index']),
        doi: item['doi'],
        citationCount: item['cited_by_count'],
       );
      }).toList();

      return papers;
     } else {
           print(response.body);
           print(response.headers);

        throw Exception(
          'Failed to fetch papers: ${response.statusCode}',
         );
        }
 }
}