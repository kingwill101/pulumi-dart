// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Onboarding configuration.
class const OnboardingConfigurationResponse({
  /// Azure Arc virtual machine ID.
  final pulumi.Input<String?>? arcVirtualMachineId,

  /// Location of the resource.
  final pulumi.Input<String?>? location,

  /// Resource ID.
  final pulumi.Input<String?>? resourceId,

  /// Tenant ID of the resource.
  final pulumi.Input<String?>? tenantId,

  /// Type of the onboarding resource to support polymorphic resource.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arcVirtualMachineId': ?arcVirtualMachineId,
      'location': ?location,
      'resourceId': ?resourceId,
      'tenantId': ?tenantId,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arcVirtualMachineId: pulumi.decodeOptionalInput(
        map['arcVirtualMachineId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceId: pulumi.decodeOptionalInput(
        map['resourceId'],
        pulumi.decodeString,
      ),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
