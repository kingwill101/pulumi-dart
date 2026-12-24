// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ResourceLfTagsTable({
  /// Identifier for the Data Catalog. By default, it is the account ID of the caller.
  final pulumi.Input<String?>? catalogId,

  /// Name of the database for the table. Unique to a Data Catalog.
  required final pulumi.Input<String> databaseName,

  /// Name of the table.
  final pulumi.Input<String?>? name,

  /// Whether to use a wildcard representing every table under a database. Defaults to `false`.
  ///
  /// The following arguments are optional:
  final pulumi.Input<bool?>? wildcard,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalogId': ?catalogId,
      'databaseName': databaseName,
      'name': ?name,
      'wildcard': ?wildcard,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalogId: pulumi.decodeOptionalInput(
        map['catalogId'],
        pulumi.decodeString,
      ),
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      wildcard: pulumi.decodeOptionalInput(map['wildcard'], pulumi.decodeBool),
    );
  }
}
