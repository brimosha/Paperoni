import 'package:hive_ce_flutter/hive_flutter.dart';
import '../services/openalex.dart';
import '../models/paper.dart';

class PaperRepository {
  final Box<Paper> _papersBox = Hive.box<Paper>('papersBox');
  final OpenAlexService _openAlexService = OpenAlexService();

  Future<({List<Paper> papers, bool fromCache})> searchPapers(
  String query,
 ) async {
  List<Paper> papers;

  try {
    papers = await _openAlexService.searchPapers(query);
  } catch (e) {
    return (papers: searchCachedPapers(query), fromCache: true);
  }

  for (final paper in papers) {
    await savePaper(paper);
  }

  return (papers: papers, fromCache: false);
}

  List<Paper> searchCachedPapers(String query) {
    final normalizedQuery = query.trim().toLowerCase();

    return _papersBox.values.where((paper) {
      return paper.title.toLowerCase().contains(normalizedQuery) ||
          paper.authors.any(
            (author) => author.toLowerCase().contains(normalizedQuery),
          );
    }).toList();
  }

  //saving
  Future<void> savePaper(Paper paper) async {
    await _papersBox.put(paper.id, paper);
  }

  //retrive 1
  Paper? getPaper(String id) {
    //notice how this is nullableremeber xyz ?? falback?
    return _papersBox.get(id);
  }

  //retrive all
  List<Paper> getAllPapers() {
    return _papersBox.values.toList();
  }

  //delete paper
  Future<void> deletePaper(String id) async {
    await _papersBox.delete(id);
  }
}