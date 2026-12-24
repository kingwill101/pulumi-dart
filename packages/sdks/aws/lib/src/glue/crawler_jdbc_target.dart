// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CrawlerJdbcTarget({
  /// Name of the connection to use to connect to the JDBC target.
  required final pulumi.Input<String> connectionName,

  /// Specify a value of `RAWTYPES` or `COMMENTS` to enable additional metadata intable responses. `RAWTYPES` provides the native-level datatype. `COMMENTS` provides comments associated with a column or table in the database.
  final pulumi.Input<List<String>?>? enableAdditionalMetadatas,

  /// List of glob patterns used to exclude from the crawl.
  final pulumi.Input<List<String>?>? exclusions,

  /// Path of the JDBC target.
  required final pulumi.Input<String> path,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionName': connectionName,
      'enableAdditionalMetadatas': ?enableAdditionalMetadatas,
      'exclusions': ?exclusions,
      'path': path,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionName: pulumi.decodeInput(
        map['connectionName'],
        pulumi.decodeString,
      ),
      enableAdditionalMetadatas: pulumi.decodeOptionalInput(
        map['enableAdditionalMetadatas'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      exclusions: pulumi.decodeOptionalInput(
        map['exclusions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
    );
  }
}
