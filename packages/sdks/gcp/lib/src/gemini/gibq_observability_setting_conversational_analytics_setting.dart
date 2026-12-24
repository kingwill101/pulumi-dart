// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GibqObservabilitySettingConversationalAnalyticsSetting({
  /// Whether to enable feedback.
  final pulumi.Input<bool?>? feedbackEnabled,

  /// Whether to enable logging.
  final pulumi.Input<bool?>? loggingEnabled,

  /// Whether to enable metrics.
  final pulumi.Input<bool?>? metricsEnabled,

  /// Whether to enable traces.
  final pulumi.Input<bool?>? tracesEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'feedbackEnabled': ?feedbackEnabled,
      'loggingEnabled': ?loggingEnabled,
      'metricsEnabled': ?metricsEnabled,
      'tracesEnabled': ?tracesEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      feedbackEnabled: pulumi.decodeOptionalInput(
        map['feedbackEnabled'],
        pulumi.decodeBool,
      ),
      loggingEnabled: pulumi.decodeOptionalInput(
        map['loggingEnabled'],
        pulumi.decodeBool,
      ),
      metricsEnabled: pulumi.decodeOptionalInput(
        map['metricsEnabled'],
        pulumi.decodeBool,
      ),
      tracesEnabled: pulumi.decodeOptionalInput(
        map['tracesEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
