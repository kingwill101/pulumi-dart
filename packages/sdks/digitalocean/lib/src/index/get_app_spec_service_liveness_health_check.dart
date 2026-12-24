// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAppSpecServiceLivenessHealthCheck({
  /// The number of failed health checks before considered unhealthy.
  final pulumi.Input<int?>? failureThreshold,

  /// The route path used for the HTTP health check ping.
  final pulumi.Input<String?>? httpPath,

  /// The number of seconds to wait before beginning health checks.
  final pulumi.Input<int?>? initialDelaySeconds,

  /// The number of seconds to wait between health checks.
  final pulumi.Input<int?>? periodSeconds,

  /// The port on which the health check will be performed. If not set, the health check will be performed on the component's http_port.
  final pulumi.Input<int?>? port,

  /// The number of successful health checks before considered healthy.
  final pulumi.Input<int?>? successThreshold,

  /// The number of seconds after which the check times out.
  final pulumi.Input<int?>? timeoutSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'failureThreshold': ?failureThreshold,
      'httpPath': ?httpPath,
      'initialDelaySeconds': ?initialDelaySeconds,
      'periodSeconds': ?periodSeconds,
      'port': ?port,
      'successThreshold': ?successThreshold,
      'timeoutSeconds': ?timeoutSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      failureThreshold: pulumi.decodeOptionalInput(
        map['failureThreshold'],
        pulumi.decodeInt,
      ),
      httpPath: pulumi.decodeOptionalInput(
        map['httpPath'],
        pulumi.decodeString,
      ),
      initialDelaySeconds: pulumi.decodeOptionalInput(
        map['initialDelaySeconds'],
        pulumi.decodeInt,
      ),
      periodSeconds: pulumi.decodeOptionalInput(
        map['periodSeconds'],
        pulumi.decodeInt,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      successThreshold: pulumi.decodeOptionalInput(
        map['successThreshold'],
        pulumi.decodeInt,
      ),
      timeoutSeconds: pulumi.decodeOptionalInput(
        map['timeoutSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
