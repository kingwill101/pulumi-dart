// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const StageDefaultRouteSettings({
  /// Whether data trace logging is enabled for the default route. Affects the log entries pushed to Amazon CloudWatch Logs. Defaults to `false`. Supported only for WebSocket APIs.
  final pulumi.Input<bool?>? dataTraceEnabled,

  /// Whether detailed metrics are enabled for the default route. Defaults to `false`.
  final pulumi.Input<bool?>? detailedMetricsEnabled,

  /// Logging level for the default route. Affects the log entries pushed to Amazon CloudWatch Logs. Valid values: `ERROR`, `INFO`, `OFF`. Defaults to `OFF`. Supported only for WebSocket APIs. This provider will only perform drift detection of its value when present in a configuration.
  final pulumi.Input<String?>? loggingLevel,

  /// Throttling burst limit for the default route.
  final pulumi.Input<int?>? throttlingBurstLimit,

  /// Throttling rate limit for the default route.
  final pulumi.Input<double?>? throttlingRateLimit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataTraceEnabled': ?dataTraceEnabled,
      'detailedMetricsEnabled': ?detailedMetricsEnabled,
      'loggingLevel': ?loggingLevel,
      'throttlingBurstLimit': ?throttlingBurstLimit,
      'throttlingRateLimit': ?throttlingRateLimit,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataTraceEnabled: pulumi.decodeOptionalInput(
        map['dataTraceEnabled'],
        pulumi.decodeBool,
      ),
      detailedMetricsEnabled: pulumi.decodeOptionalInput(
        map['detailedMetricsEnabled'],
        pulumi.decodeBool,
      ),
      loggingLevel: pulumi.decodeOptionalInput(
        map['loggingLevel'],
        pulumi.decodeString,
      ),
      throttlingBurstLimit: pulumi.decodeOptionalInput(
        map['throttlingBurstLimit'],
        pulumi.decodeInt,
      ),
      throttlingRateLimit: pulumi.decodeOptionalInput(
        map['throttlingRateLimit'],
        pulumi.decodeNumber,
      ),
    );
  }
}
