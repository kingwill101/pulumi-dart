// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FlexibleAppVersionReadinessCheck({
  /// A maximum time limit on application initialization, measured from moment the application successfully
  /// replies to a healthcheck until it is ready to serve traffic. Default: "300s"
  final pulumi.Input<String?>? appStartTimeout,

  /// Interval between health checks.  Default: "5s".
  final pulumi.Input<String?>? checkInterval,

  /// Number of consecutive failed checks required before removing traffic. Default: 2.
  final pulumi.Input<double?>? failureThreshold,

  /// Host header to send when performing a HTTP Readiness check. Example: "myapp.appspot.com"
  final pulumi.Input<String?>? host,

  /// The request path.
  required final pulumi.Input<String> path,

  /// Number of consecutive successful checks required before receiving traffic. Default: 2.
  final pulumi.Input<double?>? successThreshold,

  /// Time before the check is considered failed. Default: "4s"
  final pulumi.Input<String?>? timeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appStartTimeout': ?appStartTimeout,
      'checkInterval': ?checkInterval,
      'failureThreshold': ?failureThreshold,
      'host': ?host,
      'path': path,
      'successThreshold': ?successThreshold,
      'timeout': ?timeout,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appStartTimeout: pulumi.decodeOptionalInput(
        map['appStartTimeout'],
        pulumi.decodeString,
      ),
      checkInterval: pulumi.decodeOptionalInput(
        map['checkInterval'],
        pulumi.decodeString,
      ),
      failureThreshold: pulumi.decodeOptionalInput(
        map['failureThreshold'],
        pulumi.decodeNumber,
      ),
      host: pulumi.decodeOptionalInput(map['host'], pulumi.decodeString),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      successThreshold: pulumi.decodeOptionalInput(
        map['successThreshold'],
        pulumi.decodeNumber,
      ),
      timeout: pulumi.decodeOptionalInput(map['timeout'], pulumi.decodeString),
    );
  }
}
