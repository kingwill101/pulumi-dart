// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetD1DatabaseFilter({
  /// Comma-separated list of fields to include for each database. When omitted, every field except `recommendationCount` is returned.
  final pulumi.Input<List<String>?>? fields,

  /// a database name to search for.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'fields': ?fields, 'name': ?name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fields: pulumi.decodeOptionalInput(
        map['fields'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
