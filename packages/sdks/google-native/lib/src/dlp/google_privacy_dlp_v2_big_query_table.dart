// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Message defining the location of a BigQuery table. A table is uniquely identified by its project_id, dataset_id, and table_name. Within a query a table is often referenced with a string in the format of: `:.` or `..`.
class const GooglePrivacyDlpV2BigQueryTable({
  /// Dataset ID of the table.
  final pulumi.Input<String?>? datasetId,

  /// The Google Cloud Platform project ID of the project containing the table. If omitted, project ID is inferred from the API call.
  final pulumi.Input<String?>? project,

  /// Name of the table.
  final pulumi.Input<String?>? tableId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datasetId': ?datasetId,
      'project': ?project,
      'tableId': ?tableId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datasetId: pulumi.decodeOptionalInput(
        map['datasetId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      tableId: pulumi.decodeOptionalInput(map['tableId'], pulumi.decodeString),
    );
  }
}
