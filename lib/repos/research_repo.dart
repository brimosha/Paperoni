import 'package:hive_ce_flutter/hive_flutter.dart';

import '../models/record.dart';

class ResearchRepository {
  final Box<Record> _recordsBox = Hive.box<Record>('recordsBox');

  Future<void> saveRecord(Record record) async {
    await _recordsBox.put(record.id, record);
  }

  Record? getRecord(String id) {
    return _recordsBox.get(id);
  }

  List<Record> getAllRecords() {
    return _recordsBox.values.toList();
  }

  Future<void> deleteRecord(String id) async {
    await _recordsBox.delete(id);
  }
}
