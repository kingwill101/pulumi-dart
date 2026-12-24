// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPermissionsTable({
  /// Identifier for the Data Catalog. By default, it is the account ID of the caller.
  required final pulumi.Input<String> catalogId,

  /// Name of the database for the table. Unique to a Data Catalog.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> databaseName,

  /// Name of the table. At least one of `name` or `wildcard` is required.
  required final pulumi.Input<String> name,

  /// Whether to use a wildcard representing every table under a database. At least one of `name` or `wildcard` is required. Defaults to `false`.
  final pulumi.Input<bool?>? wildcard,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalogId': catalogId,
      'databaseName': databaseName,
      'name': name,
      'wildcard': ?wildcard,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalogId: pulumi.decodeInput(map['catalogId'], pulumi.decodeString),
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      wildcard: pulumi.decodeOptionalInput(map['wildcard'], pulumi.decodeBool),
    );
  }
}
