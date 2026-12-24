// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InstanceGroupManagerInstanceFlexibilityPolicyComputeBeta({
  /// Named instance selections configuring properties that the group will use when creating new VMs.
  final pulumi.Input<Map<String, String>?>? instanceSelectionLists,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'instanceSelectionLists': ?instanceSelectionLists};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceSelectionLists: pulumi.decodeOptionalInput(
        map['instanceSelectionLists'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
