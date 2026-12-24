// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppVersionSnapshotAppLoggingSettingMetricAnalysisSetting({
  /// (Output)
  /// Whether to collect conversation data for llm analysis metrics. If true,
  /// conversation data will not be collected for llm analysis metrics;
  /// otherwise, conversation data will be collected.
  final pulumi.Input<bool?>? llmMetricsOptedOut,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'llmMetricsOptedOut': ?llmMetricsOptedOut};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      llmMetricsOptedOut: pulumi.decodeOptionalInput(
        map['llmMetricsOptedOut'],
        pulumi.decodeBool,
      ),
    );
  }
}
