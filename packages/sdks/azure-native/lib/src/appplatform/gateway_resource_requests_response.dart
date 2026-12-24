// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Resource request payload of Spring Cloud Gateway.
class GatewayResourceRequestsResponse {
  /// Cpu allocated to each Spring Cloud Gateway instance.
  final pulumi.Input<String?>? cpu;

  /// Memory allocated to each Spring Cloud Gateway instance.
  final pulumi.Input<String?>? memory;

  /// Creates a new [GatewayResourceRequestsResponse].
  /// [cpu] Cpu allocated to each Spring Cloud Gateway instance.
  /// [memory] Memory allocated to each Spring Cloud Gateway instance.
  new({pulumi.Input<String?>? cpu, pulumi.Input<String?>? memory})
    : cpu = cpu ?? pulumi.Input.fromValue('1'),
      memory = memory ?? pulumi.Input.fromValue('2Gi');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cpu': ?cpu, 'memory': ?memory};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpu: pulumi.decodeOptionalInput(map['cpu'], pulumi.decodeString),
      memory: pulumi.decodeOptionalInput(map['memory'], pulumi.decodeString),
    );
  }
}
