// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_region_instance_group_manager_instance_flexibility_policy_instance_selection.dart';

class const GetRegionInstanceGroupManagerInstanceFlexibilityPolicy({
  /// Named instance selections configuring properties that the group will use when creating new VMs.
  required final pulumi.Input<
    List<
      GetRegionInstanceGroupManagerInstanceFlexibilityPolicyInstanceSelection
    >
  >
  instanceSelections,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceSelections':
          pulumi.Input.mapInputValue<
            List<
              GetRegionInstanceGroupManagerInstanceFlexibilityPolicyInstanceSelection
            >,
            List<Map<String, dynamic>>
          >(
            instanceSelections,
            (value) =>
                pulumi.Input.encodeList<
                  GetRegionInstanceGroupManagerInstanceFlexibilityPolicyInstanceSelection,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceSelections: pulumi.decodeInput(
        map['instanceSelections'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionInstanceGroupManagerInstanceFlexibilityPolicyInstanceSelection
              .fromMap,
        ),
      ),
    );
  }
}
