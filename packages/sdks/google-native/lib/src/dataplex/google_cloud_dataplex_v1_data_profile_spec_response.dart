// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dataplex_v1_data_profile_spec_post_scan_actions_response.dart';
import 'google_cloud_dataplex_v1_data_profile_spec_selected_fields_response.dart';

/// DataProfileScan related setting.
class const GoogleCloudDataplexV1DataProfileSpecResponse({
  /// Optional. The fields to exclude from data profile.If specified, the fields will be excluded from data profile, regardless of include_fields value.
  required final pulumi.Input<
    GoogleCloudDataplexV1DataProfileSpecSelectedFieldsResponse
  >
  excludeFields,

  /// Optional. The fields to include in data profile.If not specified, all fields at the time of profile scan job execution are included, except for ones listed in exclude_fields.
  required final pulumi.Input<
    GoogleCloudDataplexV1DataProfileSpecSelectedFieldsResponse
  >
  includeFields,

  /// Optional. Actions to take upon job completion..
  required final pulumi.Input<
    GoogleCloudDataplexV1DataProfileSpecPostScanActionsResponse
  >
  postScanActions,

  /// Optional. A filter applied to all rows in a single DataScan job. The filter needs to be a valid SQL expression for a WHERE clause in BigQuery standard SQL syntax. Example: col1 &gt;= 0 AND col2 &lt; 10
  required final pulumi.Input<String> rowFilter,

  /// Optional. The percentage of the records to be selected from the dataset for DataScan. Value can range between 0.0 and 100.0 with up to 3 significant decimal digits. Sampling is not applied if sampling_percent is not specified, 0 or 100.
  required final pulumi.Input<double> samplingPercent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'excludeFields':
          pulumi.Input.mapInputValue<
            GoogleCloudDataplexV1DataProfileSpecSelectedFieldsResponse,
            Map<String, dynamic>
          >(excludeFields, (value) => value.toMap()),
      'includeFields':
          pulumi.Input.mapInputValue<
            GoogleCloudDataplexV1DataProfileSpecSelectedFieldsResponse,
            Map<String, dynamic>
          >(includeFields, (value) => value.toMap()),
      'postScanActions':
          pulumi.Input.mapInputValue<
            GoogleCloudDataplexV1DataProfileSpecPostScanActionsResponse,
            Map<String, dynamic>
          >(postScanActions, (value) => value.toMap()),
      'rowFilter': rowFilter,
      'samplingPercent': samplingPercent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      excludeFields: pulumi.decodeObjectInput(
        map['excludeFields'],
        GoogleCloudDataplexV1DataProfileSpecSelectedFieldsResponse.fromMap,
      ),
      includeFields: pulumi.decodeObjectInput(
        map['includeFields'],
        GoogleCloudDataplexV1DataProfileSpecSelectedFieldsResponse.fromMap,
      ),
      postScanActions: pulumi.decodeObjectInput(
        map['postScanActions'],
        GoogleCloudDataplexV1DataProfileSpecPostScanActionsResponse.fromMap,
      ),
      rowFilter: pulumi.decodeInput(map['rowFilter'], pulumi.decodeString),
      samplingPercent: pulumi.decodeInput(
        map['samplingPercent'],
        pulumi.decodeNumber,
      ),
    );
  }
}
