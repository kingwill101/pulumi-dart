// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VirtualGatewaySpecListenerHealthCheck({
  /// Number of consecutive successful health checks that must occur before declaring listener healthy.
  required final pulumi.Input<int> healthyThreshold,

  /// Time period in milliseconds between each health check execution.
  required final pulumi.Input<int> intervalMillis,

  /// Destination path for the health check request. This is only required if the specified protocol is `http` or `http2`.
  final pulumi.Input<String?>? path,

  /// Destination port for the health check request. This port must match the port defined in the `portMapping` for the listener.
  final pulumi.Input<int?>? port,

  /// Protocol for the health check request. Valid values are `http`, `http2`, and `grpc`.
  required final pulumi.Input<String> protocol,

  /// Amount of time to wait when receiving a response from the health check, in milliseconds.
  required final pulumi.Input<int> timeoutMillis,

  /// Number of consecutive failed health checks that must occur before declaring a virtual gateway unhealthy.
  required final pulumi.Input<int> unhealthyThreshold,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'healthyThreshold': healthyThreshold,
      'intervalMillis': intervalMillis,
      'path': ?path,
      'port': ?port,
      'protocol': protocol,
      'timeoutMillis': timeoutMillis,
      'unhealthyThreshold': unhealthyThreshold,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      healthyThreshold: pulumi.decodeInput(
        map['healthyThreshold'],
        pulumi.decodeInt,
      ),
      intervalMillis: pulumi.decodeInput(
        map['intervalMillis'],
        pulumi.decodeInt,
      ),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
      timeoutMillis: pulumi.decodeInput(map['timeoutMillis'], pulumi.decodeInt),
      unhealthyThreshold: pulumi.decodeInput(
        map['unhealthyThreshold'],
        pulumi.decodeInt,
      ),
    );
  }
}
