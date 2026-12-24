// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const StageRouteSetting({
  /// Whether data trace logging is enabled for the route. Affects the log entries pushed to Amazon CloudWatch Logs. Defaults to `false`. Supported only for WebSocket APIs.
  final pulumi.Input<bool?>? dataTraceEnabled,

  /// Whether detailed metrics are enabled for the route. Defaults to `false`.
  final pulumi.Input<bool?>? detailedMetricsEnabled,

  /// Logging level for the route. Affects the log entries pushed to Amazon CloudWatch Logs. Valid values: `ERROR`, `INFO`, `OFF`. Defaults to `OFF`. Supported only for WebSocket APIs. This provider will only perform drift detection of its value when present in a configuration.
  final pulumi.Input<String?>? loggingLevel,

  /// Route key.
  required final pulumi.Input<String> routeKey,

  /// Throttling burst limit for the route.
  final pulumi.Input<int?>? throttlingBurstLimit,

  /// Throttling rate limit for the route.
  final pulumi.Input<double?>? throttlingRateLimit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataTraceEnabled': ?dataTraceEnabled,
      'detailedMetricsEnabled': ?detailedMetricsEnabled,
      'loggingLevel': ?loggingLevel,
      'routeKey': routeKey,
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
      routeKey: pulumi.decodeInput(map['routeKey'], pulumi.decodeString),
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
