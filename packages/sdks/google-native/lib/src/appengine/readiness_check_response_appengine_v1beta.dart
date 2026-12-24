// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Readiness checking configuration for VM instances. Unhealthy instances are removed from traffic rotation.
class const ReadinessCheckResponseAppengineV1beta({
  /// A maximum time limit on application initialization, measured from moment the application successfully replies to a healthcheck until it is ready to serve traffic.
  required final pulumi.Input<String> appStartTimeout,

  /// Interval between health checks.
  required final pulumi.Input<String> checkInterval,

  /// Number of consecutive failed checks required before removing traffic.
  required final pulumi.Input<int> failureThreshold,

  /// Host header to send when performing a HTTP Readiness check. Example: "myapp.appspot.com"
  required final pulumi.Input<String> host,

  /// The request path.
  required final pulumi.Input<String> path,

  /// Number of consecutive successful checks required before receiving traffic.
  required final pulumi.Input<int> successThreshold,

  /// Time before the check is considered failed.
  required final pulumi.Input<String> timeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appStartTimeout': appStartTimeout,
      'checkInterval': checkInterval,
      'failureThreshold': failureThreshold,
      'host': host,
      'path': path,
      'successThreshold': successThreshold,
      'timeout': timeout,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appStartTimeout: pulumi.decodeInput(
        map['appStartTimeout'],
        pulumi.decodeString,
      ),
      checkInterval: pulumi.decodeInput(
        map['checkInterval'],
        pulumi.decodeString,
      ),
      failureThreshold: pulumi.decodeInput(
        map['failureThreshold'],
        pulumi.decodeInt,
      ),
      host: pulumi.decodeInput(map['host'], pulumi.decodeString),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      successThreshold: pulumi.decodeInput(
        map['successThreshold'],
        pulumi.decodeInt,
      ),
      timeout: pulumi.decodeInput(map['timeout'], pulumi.decodeString),
    );
  }
}
