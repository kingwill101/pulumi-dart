// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specific Databases to restore.
class const DatabaseRestoreResourceResponse({
  /// The names of the collections available for restore.
  final pulumi.Input<List<String>?>? collectionNames,

  /// The name of the database available for restore.
  final pulumi.Input<String?>? databaseName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'collectionNames': ?collectionNames,
      'databaseName': ?databaseName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      collectionNames: pulumi.decodeOptionalInput(
        map['collectionNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      databaseName: pulumi.decodeOptionalInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
    );
  }
}
