// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dataplex_v1_data_profile_spec_post_scan_actions_big_query_export.dart';

/// The configuration of post scan actions of DataProfileScan job.
class const GoogleCloudDataplexV1DataProfileSpecPostScanActions({
  /// Optional. If set, results will be exported to the provided BigQuery table.
  final pulumi.Input<
    GoogleCloudDataplexV1DataProfileSpecPostScanActionsBigQueryExport?
  >?
  bigqueryExport,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bigqueryExport':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDataplexV1DataProfileSpecPostScanActionsBigQueryExport,
            Map<String, dynamic>
          >(bigqueryExport, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bigqueryExport: pulumi.decodeOptionalObjectInput(
        map['bigqueryExport'],
        GoogleCloudDataplexV1DataProfileSpecPostScanActionsBigQueryExport
            .fromMap,
      ),
    );
  }
}
