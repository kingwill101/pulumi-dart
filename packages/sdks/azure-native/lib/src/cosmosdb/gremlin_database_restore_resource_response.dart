// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specific Gremlin Databases to restore.
class const GremlinDatabaseRestoreResourceResponse({
  /// The name of the gremlin database available for restore.
  final pulumi.Input<String?>? databaseName,

  /// The names of the graphs available for restore.
  final pulumi.Input<List<String>?>? graphNames,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseName': ?databaseName,
      'graphNames': ?graphNames,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseName: pulumi.decodeOptionalInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      graphNames: pulumi.decodeOptionalInput(
        map['graphNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
