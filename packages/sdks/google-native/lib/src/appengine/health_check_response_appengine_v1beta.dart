// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Health checking configuration for VM instances. Unhealthy instances are killed and replaced with new instances. Only applicable for instances in App Engine flexible environment.
class const HealthCheckResponseAppengineV1beta({
  /// Interval between health checks.
  required final pulumi.Input<String> checkInterval,

  /// Whether to explicitly disable health checks for this instance.
  required final pulumi.Input<bool> disableHealthCheck,

  /// Number of consecutive successful health checks required before receiving traffic.
  required final pulumi.Input<int> healthyThreshold,

  /// Host header to send when performing an HTTP health check. Example: "myapp.appspot.com"
  required final pulumi.Input<String> host,

  /// Number of consecutive failed health checks required before an instance is restarted.
  required final pulumi.Input<int> restartThreshold,

  /// Time before the health check is considered failed.
  required final pulumi.Input<String> timeout,

  /// Number of consecutive failed health checks required before removing traffic.
  required final pulumi.Input<int> unhealthyThreshold,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'checkInterval': checkInterval,
      'disableHealthCheck': disableHealthCheck,
      'healthyThreshold': healthyThreshold,
      'host': host,
      'restartThreshold': restartThreshold,
      'timeout': timeout,
      'unhealthyThreshold': unhealthyThreshold,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      checkInterval: pulumi.decodeInput(
        map['checkInterval'],
        pulumi.decodeString,
      ),
      disableHealthCheck: pulumi.decodeInput(
        map['disableHealthCheck'],
        pulumi.decodeBool,
      ),
      healthyThreshold: pulumi.decodeInput(
        map['healthyThreshold'],
        pulumi.decodeInt,
      ),
      host: pulumi.decodeInput(map['host'], pulumi.decodeString),
      restartThreshold: pulumi.decodeInput(
        map['restartThreshold'],
        pulumi.decodeInt,
      ),
      timeout: pulumi.decodeInput(map['timeout'], pulumi.decodeString),
      unhealthyThreshold: pulumi.decodeInput(
        map['unhealthyThreshold'],
        pulumi.decodeInt,
      ),
    );
  }
}
