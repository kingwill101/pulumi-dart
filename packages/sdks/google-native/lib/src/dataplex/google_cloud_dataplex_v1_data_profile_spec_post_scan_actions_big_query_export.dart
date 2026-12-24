// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The configuration of BigQuery export post scan action.
class const GoogleCloudDataplexV1DataProfileSpecPostScanActionsBigQueryExport({
  /// Optional. The BigQuery table to export DataProfileScan results to. Format: //bigquery.googleapis.com/projects/PROJECT_ID/datasets/DATASET_ID/tables/TABLE_ID
  final pulumi.Input<String?>? resultsTable,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'resultsTable': ?resultsTable};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resultsTable: pulumi.decodeOptionalInput(
        map['resultsTable'],
        pulumi.decodeString,
      ),
    );
  }
}
