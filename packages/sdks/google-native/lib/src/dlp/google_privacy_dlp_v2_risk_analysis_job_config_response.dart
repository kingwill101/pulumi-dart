// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_action_response.dart';
import 'google_privacy_dlp_v2_big_query_table_response.dart';
import 'google_privacy_dlp_v2_privacy_metric_response.dart';

/// Configuration for a risk analysis job. See https://cloud.google.com/dlp/docs/concepts-risk-analysis to learn more.
class const GooglePrivacyDlpV2RiskAnalysisJobConfigResponse({
  /// Actions to execute at the completion of the job. Are executed in the order provided.
  required final pulumi.Input<List<GooglePrivacyDlpV2ActionResponse>> actions,

  /// Privacy metric to compute.
  required final pulumi.Input<GooglePrivacyDlpV2PrivacyMetricResponse>
  privacyMetric,

  /// Input dataset to compute metrics over.
  required final pulumi.Input<GooglePrivacyDlpV2BigQueryTableResponse>
  sourceTable,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions':
          pulumi.Input.mapInputValue<
            List<GooglePrivacyDlpV2ActionResponse>,
            List<Map<String, dynamic>>
          >(
            actions,
            (value) =>
                pulumi.Input.encodeList<
                  GooglePrivacyDlpV2ActionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'privacyMetric':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2PrivacyMetricResponse,
            Map<String, dynamic>
          >(privacyMetric, (value) => value.toMap()),
      'sourceTable':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2BigQueryTableResponse,
            Map<String, dynamic>
          >(sourceTable, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeInput(
        map['actions'],
        (value) => pulumi.decodeObjectList(
          value,
          GooglePrivacyDlpV2ActionResponse.fromMap,
        ),
      ),
      privacyMetric: pulumi.decodeObjectInput(
        map['privacyMetric'],
        GooglePrivacyDlpV2PrivacyMetricResponse.fromMap,
      ),
      sourceTable: pulumi.decodeObjectInput(
        map['sourceTable'],
        GooglePrivacyDlpV2BigQueryTableResponse.fromMap,
      ),
    );
  }
}
