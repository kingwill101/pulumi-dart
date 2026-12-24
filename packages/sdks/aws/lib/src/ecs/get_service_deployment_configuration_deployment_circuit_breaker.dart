// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetServiceDeploymentConfigurationDeploymentCircuitBreaker({
  /// Whether circuit breaker is enabled
  required final pulumi.Input<bool> enable,

  /// Whether to rollback on failure
  required final pulumi.Input<bool> rollback,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enable': enable, 'rollback': rollback};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enable: pulumi.decodeInput(map['enable'], pulumi.decodeBool),
      rollback: pulumi.decodeInput(map['rollback'], pulumi.decodeBool),
    );
  }
}
