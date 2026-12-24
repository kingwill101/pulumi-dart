// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'target_group_config_health_check_matcher.dart';

class const TargetGroupConfigHealthCheck({
  /// Whether health checking is enabled. Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// Approximate amount of time, in seconds, between health checks of an individual target. The range is 5–300 seconds. The default is 30 seconds.
  final pulumi.Input<int?>? healthCheckIntervalSeconds,

  /// Amount of time, in seconds, to wait before reporting a target as unhealthy. The range is 1–120 seconds. The default is 5 seconds.
  final pulumi.Input<int?>? healthCheckTimeoutSeconds,

  /// Number of consecutive successful health checks required before considering an unhealthy target healthy. The range is 2–10. The default is 5.
  final pulumi.Input<int?>? healthyThresholdCount,

  /// Codes to use when checking for a successful response from a target. See `matcher` Block below.
  final pulumi.Input<TargetGroupConfigHealthCheckMatcher?>? matcher,

  /// Destination for health checks on the targets. If the protocol version is HTTP/1.1 or HTTP/2, specify a valid URI (for example, /path?query). The default path is `/`. Health checks are not supported if the protocol version is gRPC, however, you can choose HTTP/1.1 or HTTP/2 and specify a valid URI.
  final pulumi.Input<String?>? path,

  /// Port used when performing health checks on targets. The default setting is the port that a target receives traffic on.
  final pulumi.Input<int?>? port,

  /// Protocol used when performing health checks on targets. The possible protocols are `HTTP` and `HTTPS`.
  final pulumi.Input<String?>? protocol,

  /// Protocol version used when performing health checks on targets. The possible protocol versions are `HTTP1` and `HTTP2`. The default is `HTTP1`.
  final pulumi.Input<String?>? protocolVersion,

  /// Number of consecutive failed health checks required before considering a target unhealthy. The range is 2–10. The default is 2.
  final pulumi.Input<int?>? unhealthyThresholdCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'healthCheckIntervalSeconds': ?healthCheckIntervalSeconds,
      'healthCheckTimeoutSeconds': ?healthCheckTimeoutSeconds,
      'healthyThresholdCount': ?healthyThresholdCount,
      'matcher':
          ?pulumi.Input.mapOptionalInputValue<
            TargetGroupConfigHealthCheckMatcher,
            Map<String, dynamic>
          >(matcher, (value) => value.toMap()),
      'path': ?path,
      'port': ?port,
      'protocol': ?protocol,
      'protocolVersion': ?protocolVersion,
      'unhealthyThresholdCount': ?unhealthyThresholdCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      healthCheckIntervalSeconds: pulumi.decodeOptionalInput(
        map['healthCheckIntervalSeconds'],
        pulumi.decodeInt,
      ),
      healthCheckTimeoutSeconds: pulumi.decodeOptionalInput(
        map['healthCheckTimeoutSeconds'],
        pulumi.decodeInt,
      ),
      healthyThresholdCount: pulumi.decodeOptionalInput(
        map['healthyThresholdCount'],
        pulumi.decodeInt,
      ),
      matcher: pulumi.decodeOptionalObjectInput(
        map['matcher'],
        TargetGroupConfigHealthCheckMatcher.fromMap,
      ),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
      protocolVersion: pulumi.decodeOptionalInput(
        map['protocolVersion'],
        pulumi.decodeString,
      ),
      unhealthyThresholdCount: pulumi.decodeOptionalInput(
        map['unhealthyThresholdCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
