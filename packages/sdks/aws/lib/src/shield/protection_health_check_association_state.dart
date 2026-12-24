// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ProtectionHealthCheckAssociation resources.
class const ProtectionHealthCheckAssociationState({
  /// ARN of the Route53 Health Check resource which will be associated to the protected resource.
  final pulumi.Input<String?>? healthCheckArn,

  /// The ID of the protected resource.
  final pulumi.Input<String?>? shieldProtectionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'healthCheckArn': ?healthCheckArn,
      'shieldProtectionId': ?shieldProtectionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      healthCheckArn: pulumi.decodeOptionalInput(
        map['healthCheckArn'],
        pulumi.decodeString,
      ),
      shieldProtectionId: pulumi.decodeOptionalInput(
        map['shieldProtectionId'],
        pulumi.decodeString,
      ),
    );
  }
}
