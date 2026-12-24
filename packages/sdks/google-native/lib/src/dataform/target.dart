// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents an action identifier. If the action writes output, the output will be written to the referenced database object.
class const Target({
  /// The action's database (Google Cloud project ID) .
  final pulumi.Input<String?>? database,

  /// The action's name, within `database` and `schema`.
  final pulumi.Input<String?>? name,

  /// The action's schema (BigQuery dataset ID), within `database`.
  final pulumi.Input<String?>? schema,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'database': ?database,
      'name': ?name,
      'schema': ?schema,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      database: pulumi.decodeOptionalInput(
        map['database'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      schema: pulumi.decodeOptionalInput(map['schema'], pulumi.decodeString),
    );
  }
}
