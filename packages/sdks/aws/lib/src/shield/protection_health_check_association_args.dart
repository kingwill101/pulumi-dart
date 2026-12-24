// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_shield_protection_health_check_association_protection_health_check_association_args_doc}
/// The set of arguments for ProtectionHealthCheckAssociation.
/// {@endtemplate}
/// {@macro pulumi_shield_protection_health_check_association_protection_health_check_association_args_doc}
class const ProtectionHealthCheckAssociationArgs({
  /// ARN of the Route53 Health Check resource which will be associated to the protected resource.
  required final pulumi.Input<String> healthCheckArn,

  /// The ID of the protected resource.
  required final pulumi.Input<String> shieldProtectionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'healthCheckArn': healthCheckArn,
      'shieldProtectionId': shieldProtectionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      healthCheckArn: pulumi.decodeInput(
        map['healthCheckArn'],
        pulumi.decodeString,
      ),
      shieldProtectionId: pulumi.decodeInput(
        map['shieldProtectionId'],
        pulumi.decodeString,
      ),
    );
  }
}
