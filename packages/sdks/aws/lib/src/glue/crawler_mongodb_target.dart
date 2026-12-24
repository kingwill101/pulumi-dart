// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CrawlerMongodbTarget({
  /// Name of the connection to use to connect to the Amazon DocumentDB or MongoDB target.
  required final pulumi.Input<String> connectionName,

  /// Path of the Amazon DocumentDB or MongoDB target (database/collection).
  required final pulumi.Input<String> path,

  /// Whether to scan all the records, or to sample rows from the table. Scanning all the records can take a long time when the table is not a high throughput table. Default value is `true`.
  final pulumi.Input<bool?>? scanAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionName': connectionName,
      'path': path,
      'scanAll': ?scanAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionName: pulumi.decodeInput(
        map['connectionName'],
        pulumi.decodeString,
      ),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      scanAll: pulumi.decodeOptionalInput(map['scanAll'], pulumi.decodeBool),
    );
  }
}
