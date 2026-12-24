// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Metadata for a BigQuery connector used by the job.
class const BigQueryIODetailsResponse({
  /// Dataset accessed in the connection.
  required final pulumi.Input<String> dataset,

  /// Project accessed in the connection.
  required final pulumi.Input<String> project,

  /// Query used to access data in the connection.
  required final pulumi.Input<String> query,

  /// Table accessed in the connection.
  required final pulumi.Input<String> table,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataset': dataset,
      'project': project,
      'query': query,
      'table': table,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataset: pulumi.decodeInput(map['dataset'], pulumi.decodeString),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
      query: pulumi.decodeInput(map['query'], pulumi.decodeString),
      table: pulumi.decodeInput(map['table'], pulumi.decodeString),
    );
  }
}
