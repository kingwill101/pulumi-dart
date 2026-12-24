// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_v2_smart_reply_metrics_top_nmetrics_response.dart';

/// The evaluation metrics for smart reply model.
class const GoogleCloudDialogflowV2SmartReplyMetricsResponse({
  /// Percentage of target participant messages in the evaluation dataset for which similar messages have appeared at least once in the allowlist. Should be [0, 1].
  required final pulumi.Input<double> allowlistCoverage,

  /// Total number of conversations used to generate this metric.
  required final pulumi.Input<String> conversationCount,

  /// Metrics of top n smart replies, sorted by TopNMetric.n.
  required final pulumi.Input<
    List<GoogleCloudDialogflowV2SmartReplyMetricsTopNMetricsResponse>
  >
  topNMetrics,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowlistCoverage': allowlistCoverage,
      'conversationCount': conversationCount,
      'topNMetrics':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDialogflowV2SmartReplyMetricsTopNMetricsResponse>,
            List<Map<String, dynamic>>
          >(
            topNMetrics,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDialogflowV2SmartReplyMetricsTopNMetricsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowlistCoverage: pulumi.decodeInput(
        map['allowlistCoverage'],
        pulumi.decodeNumber,
      ),
      conversationCount: pulumi.decodeInput(
        map['conversationCount'],
        pulumi.decodeString,
      ),
      topNMetrics: pulumi.decodeInput(
        map['topNMetrics'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDialogflowV2SmartReplyMetricsTopNMetricsResponse.fromMap,
        ),
      ),
    );
  }
}
