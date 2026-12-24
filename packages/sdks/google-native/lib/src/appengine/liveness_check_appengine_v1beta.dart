// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Health checking configuration for VM instances. Unhealthy instances are killed and replaced with new instances.
class const LivenessCheckAppengineV1beta({
  /// Interval between health checks.
  final pulumi.Input<String?>? checkInterval,

  /// Number of consecutive failed checks required before considering the VM unhealthy.
  final pulumi.Input<int?>? failureThreshold,

  /// Host header to send when performing a HTTP Liveness check. Example: "myapp.appspot.com"
  final pulumi.Input<String?>? host,

  /// The initial delay before starting to execute the checks.
  final pulumi.Input<String?>? initialDelay,

  /// The request path.
  final pulumi.Input<String?>? path,

  /// Number of consecutive successful checks required before considering the VM healthy.
  final pulumi.Input<int?>? successThreshold,

  /// Time before the check is considered failed.
  final pulumi.Input<String?>? timeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'checkInterval': ?checkInterval,
      'failureThreshold': ?failureThreshold,
      'host': ?host,
      'initialDelay': ?initialDelay,
      'path': ?path,
      'successThreshold': ?successThreshold,
      'timeout': ?timeout,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      checkInterval: pulumi.decodeOptionalInput(
        map['checkInterval'],
        pulumi.decodeString,
      ),
      failureThreshold: pulumi.decodeOptionalInput(
        map['failureThreshold'],
        pulumi.decodeInt,
      ),
      host: pulumi.decodeOptionalInput(map['host'], pulumi.decodeString),
      initialDelay: pulumi.decodeOptionalInput(
        map['initialDelay'],
        pulumi.decodeString,
      ),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      successThreshold: pulumi.decodeOptionalInput(
        map['successThreshold'],
        pulumi.decodeInt,
      ),
      timeout: pulumi.decodeOptionalInput(map['timeout'], pulumi.decodeString),
    );
  }
}
