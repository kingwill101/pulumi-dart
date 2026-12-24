// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The configuration of BigQuery export post scan action.
class const GoogleCloudDataplexV1DataQualitySpecPostScanActionsBigQueryExportResponse({
  /// Optional. The BigQuery table to export DataQualityScan results to. Format: //bigquery.googleapis.com/projects/PROJECT_ID/datasets/DATASET_ID/tables/TABLE_ID
  required final pulumi.Input<String> resultsTable,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'resultsTable': resultsTable};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resultsTable: pulumi.decodeInput(
        map['resultsTable'],
        pulumi.decodeString,
      ),
    );
  }
}
