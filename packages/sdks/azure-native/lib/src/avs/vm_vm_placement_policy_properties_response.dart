// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// VM-VM placement policy properties
class const VmVmPlacementPolicyPropertiesResponse({
  /// placement policy affinity type
  required final pulumi.Input<String> affinityType,

  /// Display name of the placement policy
  final pulumi.Input<String?>? displayName,

  /// The provisioning state
  required final pulumi.Input<String> provisioningState,

  /// Whether the placement policy is enabled or disabled
  final pulumi.Input<String?>? state,

  /// Placement Policy type
  /// Expected value is 'VmVm'.
  required final pulumi.Input<String> type,

  /// Virtual machine members list
  required final pulumi.Input<List<String>> vmMembers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'affinityType': affinityType,
      'displayName': ?displayName,
      'provisioningState': provisioningState,
      'state': ?state,
      'type': type,
      'vmMembers': vmMembers,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      affinityType: pulumi.decodeInput(
        map['affinityType'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      vmMembers: pulumi.decodeInput(
        map['vmMembers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
