class Paper {
  final String id;
  final String title;
  final List<String> authors;

  final int? publicationYear;
  final String? abstractText;
  final String? doi;
  final int? citationCount;
  final String? paperUrl;

  const Paper({
    required this.id,
    required this.title,
    required this.authors,
    this.publicationYear,
    this.abstractText,
    this.doi,
    this.citationCount,
    this.paperUrl,
  });
}
