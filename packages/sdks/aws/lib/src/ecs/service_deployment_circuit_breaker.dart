// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceDeploymentCircuitBreaker({
  /// Whether to enable the deployment circuit breaker logic for the service.
  required final pulumi.Input<bool> enable,

  /// Whether to enable Amazon ECS to roll back the service if a service deployment fails. If rollback is enabled, when a service deployment fails, the service is rolled back to the last deployment that completed successfully.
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
