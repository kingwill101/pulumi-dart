// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'log_rules_response.dart';
import 'metric_rules_response.dart';

/// Definition of the properties for a TagRules resource.
class const MonitoringTagRulesPropertiesResponse({
  /// Configuration to enable/disable auto-muting flag
  final pulumi.Input<bool?>? automuting,

  /// Configuration to enable/disable custom metrics. If enabled, custom metrics from app insights will be sent.
  final pulumi.Input<bool?>? customMetrics,

  /// Set of rules for sending logs for the Monitor resource.
  final pulumi.Input<LogRulesResponse?>? logRules,

  /// Set of rules for sending metrics for the Monitor resource.
  final pulumi.Input<MetricRulesResponse?>? metricRules,
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automuting': ?automuting,
      'customMetrics': ?customMetrics,
      'logRules':
          ?pulumi.Input.mapOptionalInputValue<
            LogRulesResponse,
            Map<String, dynamic>
          >(logRules, (value) => value.toMap()),
      'metricRules':
          ?pulumi.Input.mapOptionalInputValue<
            MetricRulesResponse,
            Map<String, dynamic>
          >(metricRules, (value) => value.toMap()),
      'provisioningState': provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automuting: pulumi.decodeOptionalInput(
        map['automuting'],
        pulumi.decodeBool,
      ),
      customMetrics: pulumi.decodeOptionalInput(
        map['customMetrics'],
        pulumi.decodeBool,
      ),
      logRules: pulumi.decodeOptionalObjectInput(
        map['logRules'],
        LogRulesResponse.fromMap,
      ),
      metricRules: pulumi.decodeOptionalObjectInput(
        map['metricRules'],
        MetricRulesResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
