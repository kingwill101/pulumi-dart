// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InstanceGroupManagerInstanceFlexibilityPolicyResponse({
  /// Named instance selections configuring properties that the group will use when creating new VMs.
  required final pulumi.Input<Map<String, String>> instanceSelectionLists,

  /// Named instance selections configuring properties that the group will use when creating new VMs.
  required final pulumi.Input<Map<String, String>> instanceSelections,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceSelectionLists': instanceSelectionLists,
      'instanceSelections': instanceSelections,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceSelectionLists: pulumi.decodeInput(
        map['instanceSelectionLists'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      instanceSelections: pulumi.decodeInput(
        map['instanceSelections'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
