// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'region_instance_group_manager_instance_flexibility_policy_instance_selection.dart';

class const RegionInstanceGroupManagerInstanceFlexibilityPolicy({
  /// Named instance selections configuring properties that the group will use when creating new VMs.
  final pulumi.Input<
    List<RegionInstanceGroupManagerInstanceFlexibilityPolicyInstanceSelection>?
  >?
  instanceSelections,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceSelections':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              RegionInstanceGroupManagerInstanceFlexibilityPolicyInstanceSelection
            >,
            List<Map<String, dynamic>>
          >(
            instanceSelections,
            (value) =>
                pulumi.Input.encodeList<
                  RegionInstanceGroupManagerInstanceFlexibilityPolicyInstanceSelection,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceSelections: pulumi.decodeOptionalInput(
        map['instanceSelections'],
        (value) => pulumi.decodeObjectList(
          value,
          RegionInstanceGroupManagerInstanceFlexibilityPolicyInstanceSelection
              .fromMap,
        ),
      ),
    );
  }
}
