// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dataplex_v1_data_quality_spec_post_scan_actions_big_query_export_response.dart';

/// The configuration of post scan actions of DataQualityScan.
class const GoogleCloudDataplexV1DataQualitySpecPostScanActionsResponse({
  /// Optional. If set, results will be exported to the provided BigQuery table.
  required final pulumi.Input<
    GoogleCloudDataplexV1DataQualitySpecPostScanActionsBigQueryExportResponse
  >
  bigqueryExport,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bigqueryExport':
          pulumi.Input.mapInputValue<
            GoogleCloudDataplexV1DataQualitySpecPostScanActionsBigQueryExportResponse,
            Map<String, dynamic>
          >(bigqueryExport, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bigqueryExport: pulumi.decodeObjectInput(
        map['bigqueryExport'],
        GoogleCloudDataplexV1DataQualitySpecPostScanActionsBigQueryExportResponse
            .fromMap,
      ),
    );
  }
}
