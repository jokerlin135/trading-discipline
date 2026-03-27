import 'dart:convert';

import 'package:drift/drift.dart';

class BoolMapConverter extends TypeConverter<Map<String, bool>, String> {
  const BoolMapConverter();

  @override
  Map<String, bool> fromSql(String fromDb) {
    final decoded = json.decode(fromDb) as Map<String, dynamic>;
    return decoded.map((key, value) => MapEntry(key, value as bool));
  }

  @override
  String toSql(Map<String, bool> value) => json.encode(value);
}

class StringListConverter extends TypeConverter<List<String>, String> {
  const StringListConverter();

  @override
  List<String> fromSql(String fromDb) {
    final decoded = json.decode(fromDb) as List<dynamic>;
    return decoded.cast<String>();
  }

  @override
  String toSql(List<String> value) => json.encode(value);
}
