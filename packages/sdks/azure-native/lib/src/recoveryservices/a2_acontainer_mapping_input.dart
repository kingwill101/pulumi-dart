// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A2A container mapping input.
class A2AContainerMappingInput {
  /// A value indicating whether the auto update is enabled.
  final pulumi.Input<dynamic>? agentAutoUpdateStatus;

  /// The automation account arm id.
  final pulumi.Input<String?>? automationAccountArmId;

  /// A value indicating the type authentication to use for automation Account.
  final pulumi.Input<dynamic>? automationAccountAuthenticationType;

  /// The class type.
  /// Expected value is 'A2A'.
  final pulumi.Input<String> instanceType;

  /// Creates a new [A2AContainerMappingInput].
  /// [agentAutoUpdateStatus] A value indicating whether the auto update is enabled.
  /// [automationAccountArmId] The automation account arm id.
  /// [automationAccountAuthenticationType] A value indicating the type authentication to use for automation Account.
  /// [instanceType] The class type.
  new({
    this.agentAutoUpdateStatus,
    this.automationAccountArmId,
    pulumi.Input<dynamic>? automationAccountAuthenticationType,
    required this.instanceType,
  }) : automationAccountAuthenticationType =
           automationAccountAuthenticationType ??
           pulumi.Input.fromValue('RunAsAccount');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentAutoUpdateStatus': ?agentAutoUpdateStatus,
      'automationAccountArmId': ?automationAccountArmId,
      'automationAccountAuthenticationType':
          ?automationAccountAuthenticationType,
      'instanceType': instanceType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentAutoUpdateStatus: pulumi.decodeOptionalInput(
        map['agentAutoUpdateStatus'],
        (value) => value,
      ),
      automationAccountArmId: pulumi.decodeOptionalInput(
        map['automationAccountArmId'],
        pulumi.decodeString,
      ),
      automationAccountAuthenticationType: pulumi.decodeOptionalInput(
        map['automationAccountAuthenticationType'],
        (value) => value,
      ),
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
    );
  }
}
