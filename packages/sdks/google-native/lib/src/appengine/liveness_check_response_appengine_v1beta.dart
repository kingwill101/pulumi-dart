// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Health checking configuration for VM instances. Unhealthy instances are killed and replaced with new instances.
class const LivenessCheckResponseAppengineV1beta({
  /// Interval between health checks.
  required final pulumi.Input<String> checkInterval,

  /// Number of consecutive failed checks required before considering the VM unhealthy.
  required final pulumi.Input<int> failureThreshold,

  /// Host header to send when performing a HTTP Liveness check. Example: "myapp.appspot.com"
  required final pulumi.Input<String> host,

  /// The initial delay before starting to execute the checks.
  required final pulumi.Input<String> initialDelay,

  /// The request path.
  required final pulumi.Input<String> path,

  /// Number of consecutive successful checks required before considering the VM healthy.
  required final pulumi.Input<int> successThreshold,

  /// Time before the check is considered failed.
  required final pulumi.Input<String> timeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'checkInterval': checkInterval,
      'failureThreshold': failureThreshold,
      'host': host,
      'initialDelay': initialDelay,
      'path': path,
      'successThreshold': successThreshold,
      'timeout': timeout,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      checkInterval: pulumi.decodeInput(
        map['checkInterval'],
        pulumi.decodeString,
      ),
      failureThreshold: pulumi.decodeInput(
        map['failureThreshold'],
        pulumi.decodeInt,
      ),
      host: pulumi.decodeInput(map['host'], pulumi.decodeString),
      initialDelay: pulumi.decodeInput(
        map['initialDelay'],
        pulumi.decodeString,
      ),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      successThreshold: pulumi.decodeInput(
        map['successThreshold'],
        pulumi.decodeInt,
      ),
      timeout: pulumi.decodeInput(map['timeout'], pulumi.decodeString),
    );
  }
}
