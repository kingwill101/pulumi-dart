// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Metadata for a BigQuery connector used by the job.
class const BigQueryIODetails({
  /// Dataset accessed in the connection.
  final pulumi.Input<String?>? dataset,

  /// Project accessed in the connection.
  final pulumi.Input<String?>? project,

  /// Query used to access data in the connection.
  final pulumi.Input<String?>? query,

  /// Table accessed in the connection.
  final pulumi.Input<String?>? table,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataset': ?dataset,
      'project': ?project,
      'query': ?query,
      'table': ?table,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataset: pulumi.decodeOptionalInput(map['dataset'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      query: pulumi.decodeOptionalInput(map['query'], pulumi.decodeString),
      table: pulumi.decodeOptionalInput(map['table'], pulumi.decodeString),
    );
  }
}
