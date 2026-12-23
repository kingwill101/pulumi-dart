// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class GetD1DatabaseFilter {
  /// Comma-separated list of fields to include for each database. When omitted, every field except `recommendationCount` is returned.
  final pulumi.Input<List<String>?>? fields;
  /// a database name to search for.
  final pulumi.Input<String?>? name;

  /// Creates a new [GetD1DatabaseFilter].
  /// [fields] Comma-separated list of fields to include for each database. When omitted, every field except `recommendationCount` is returned.
  /// [name] a database name to search for.
  const GetD1DatabaseFilter({
    this.fields,
    this.name,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fields': ?fields,
      'name': ?name,
    };
  }

  factory GetD1DatabaseFilter.fromMap(Map<String, dynamic> map) {
    return GetD1DatabaseFilter(
      fields: (() { final guardedValue = map['fields']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as List).cast<String>()); })(),
      name: (() { final guardedValue = map['name']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
    );
  }
}
