class Record {
  final String id;
  final String paperId;

  String status;
  String notes;
  List<String> tags;
  int? rating; //optional

  final DateTime createdAt;
  DateTime updatedAt;

  Record({
    required this.id,
    required this.paperId,
    this.status = 'Unread',
    this.notes = '',
    this.tags = const [],
    this.rating,
    required this.createdAt,
    required this.updatedAt,
  });
}
