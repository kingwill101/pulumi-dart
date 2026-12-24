// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dataplex_v1_data_quality_rule_response.dart';
import 'google_cloud_dataplex_v1_data_quality_spec_post_scan_actions_response.dart';

/// DataQualityScan related setting.
class const GoogleCloudDataplexV1DataQualitySpecResponse({
  /// Optional. Actions to take upon job completion.
  required final pulumi.Input<
    GoogleCloudDataplexV1DataQualitySpecPostScanActionsResponse
  >
  postScanActions,

  /// Optional. A filter applied to all rows in a single DataScan job. The filter needs to be a valid SQL expression for a WHERE clause in BigQuery standard SQL syntax. Example: col1 &gt;= 0 AND col2 &lt; 10
  required final pulumi.Input<String> rowFilter,

  /// The list of rules to evaluate against a data source. At least one rule is required.
  required final pulumi.Input<
    List<GoogleCloudDataplexV1DataQualityRuleResponse>
  >
  rules,

  /// Optional. The percentage of the records to be selected from the dataset for DataScan. Value can range between 0.0 and 100.0 with up to 3 significant decimal digits. Sampling is not applied if sampling_percent is not specified, 0 or 100.
  required final pulumi.Input<double> samplingPercent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'postScanActions':
          pulumi.Input.mapInputValue<
            GoogleCloudDataplexV1DataQualitySpecPostScanActionsResponse,
            Map<String, dynamic>
          >(postScanActions, (value) => value.toMap()),
      'rowFilter': rowFilter,
      'rules':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDataplexV1DataQualityRuleResponse>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDataplexV1DataQualityRuleResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'samplingPercent': samplingPercent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      postScanActions: pulumi.decodeObjectInput(
        map['postScanActions'],
        GoogleCloudDataplexV1DataQualitySpecPostScanActionsResponse.fromMap,
      ),
      rowFilter: pulumi.decodeInput(map['rowFilter'], pulumi.decodeString),
      rules: pulumi.decodeInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDataplexV1DataQualityRuleResponse.fromMap,
        ),
      ),
      samplingPercent: pulumi.decodeInput(
        map['samplingPercent'],
        pulumi.decodeNumber,
      ),
    );
  }
}
