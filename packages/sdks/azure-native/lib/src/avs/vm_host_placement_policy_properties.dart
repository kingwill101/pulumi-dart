// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// VM-Host placement policy properties
class const VmHostPlacementPolicyProperties({
  /// vm-host placement policy affinity strength (should/must)
  final pulumi.Input<dynamic>? affinityStrength,

  /// placement policy affinity type
  required final pulumi.Input<dynamic> affinityType,

  /// placement policy azure hybrid benefit opt-in type
  final pulumi.Input<dynamic>? azureHybridBenefitType,

  /// Display name of the placement policy
  final pulumi.Input<String?>? displayName,

  /// Host members list
  required final pulumi.Input<List<String>> hostMembers,

  /// Whether the placement policy is enabled or disabled
  final pulumi.Input<dynamic>? state,

  /// Placement Policy type
  /// Expected value is 'VmHost'.
  required final pulumi.Input<String> type,

  /// Virtual machine members list
  required final pulumi.Input<List<String>> vmMembers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'affinityStrength': ?affinityStrength,
      'affinityType': affinityType,
      'azureHybridBenefitType': ?azureHybridBenefitType,
      'displayName': ?displayName,
      'hostMembers': hostMembers,
      'state': ?state,
      'type': type,
      'vmMembers': vmMembers,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      affinityStrength: pulumi.decodeOptionalInput(
        map['affinityStrength'],
        (value) => value,
      ),
      affinityType: pulumi.decodeInput(map['affinityType'], (value) => value),
      azureHybridBenefitType: pulumi.decodeOptionalInput(
        map['azureHybridBenefitType'],
        (value) => value,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      hostMembers: pulumi.decodeInput(
        map['hostMembers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      state: pulumi.decodeOptionalInput(map['state'], (value) => value),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      vmMembers: pulumi.decodeInput(
        map['vmMembers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
