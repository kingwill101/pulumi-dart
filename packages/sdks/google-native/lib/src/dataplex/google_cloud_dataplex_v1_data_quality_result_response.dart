// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dataplex_v1_data_quality_column_result_response.dart';
import 'google_cloud_dataplex_v1_data_quality_dimension_result_response.dart';
import 'google_cloud_dataplex_v1_data_quality_result_post_scan_actions_result_response.dart';
import 'google_cloud_dataplex_v1_data_quality_rule_result_response.dart';
import 'google_cloud_dataplex_v1_scanned_data_response.dart';

/// The output of a DataQualityScan.
class const GoogleCloudDataplexV1DataQualityResultResponse({
  /// A list of results at the column level.A column will have a corresponding DataQualityColumnResult if and only if there is at least one rule with the 'column' field set to it.
  required final pulumi.Input<
    List<GoogleCloudDataplexV1DataQualityColumnResultResponse>
  >
  columns,

  /// A list of results at the dimension level.A dimension will have a corresponding DataQualityDimensionResult if and only if there is at least one rule with the 'dimension' field set to it.
  required final pulumi.Input<
    List<GoogleCloudDataplexV1DataQualityDimensionResultResponse>
  >
  dimensions,

  /// Overall data quality result -- true if all rules passed.
  required final pulumi.Input<bool> passed,

  /// The result of post scan actions.
  required final pulumi.Input<
    GoogleCloudDataplexV1DataQualityResultPostScanActionsResultResponse
  >
  postScanActionsResult,

  /// The count of rows processed.
  required final pulumi.Input<String> rowCount,

  /// A list of all the rules in a job, and their results.
  required final pulumi.Input<
    List<GoogleCloudDataplexV1DataQualityRuleResultResponse>
  >
  rules,

  /// The data scanned for this result.
  required final pulumi.Input<GoogleCloudDataplexV1ScannedDataResponse>
  scannedData,

  /// The overall data quality score.The score ranges between 0, 100 (up to two decimal points).
  required final pulumi.Input<double> score,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columns':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDataplexV1DataQualityColumnResultResponse>,
            List<Map<String, dynamic>>
          >(
            columns,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDataplexV1DataQualityColumnResultResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dimensions':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDataplexV1DataQualityDimensionResultResponse>,
            List<Map<String, dynamic>>
          >(
            dimensions,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDataplexV1DataQualityDimensionResultResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'passed': passed,
      'postScanActionsResult':
          pulumi.Input.mapInputValue<
            GoogleCloudDataplexV1DataQualityResultPostScanActionsResultResponse,
            Map<String, dynamic>
          >(postScanActionsResult, (value) => value.toMap()),
      'rowCount': rowCount,
      'rules':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDataplexV1DataQualityRuleResultResponse>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDataplexV1DataQualityRuleResultResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'scannedData':
          pulumi.Input.mapInputValue<
            GoogleCloudDataplexV1ScannedDataResponse,
            Map<String, dynamic>
          >(scannedData, (value) => value.toMap()),
      'score': score,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columns: pulumi.decodeInput(
        map['columns'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDataplexV1DataQualityColumnResultResponse.fromMap,
        ),
      ),
      dimensions: pulumi.decodeInput(
        map['dimensions'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDataplexV1DataQualityDimensionResultResponse.fromMap,
        ),
      ),
      passed: pulumi.decodeInput(map['passed'], pulumi.decodeBool),
      postScanActionsResult: pulumi.decodeObjectInput(
        map['postScanActionsResult'],
        GoogleCloudDataplexV1DataQualityResultPostScanActionsResultResponse
            .fromMap,
      ),
      rowCount: pulumi.decodeInput(map['rowCount'], pulumi.decodeString),
      rules: pulumi.decodeInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDataplexV1DataQualityRuleResultResponse.fromMap,
        ),
      ),
      scannedData: pulumi.decodeObjectInput(
        map['scannedData'],
        GoogleCloudDataplexV1ScannedDataResponse.fromMap,
      ),
      score: pulumi.decodeInput(map['score'], pulumi.decodeNumber),
    );
  }
}
