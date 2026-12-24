// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'lifecycle_policy_policy_details_action_cross_region_copy.dart';

class const LifecyclePolicyPolicyDetailsAction({
  /// The rule for copying shared snapshots across Regions. See the `crossRegionCopy` configuration block.
  required final pulumi.Input<
    List<LifecyclePolicyPolicyDetailsActionCrossRegionCopy>
  >
  crossRegionCopies,
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'crossRegionCopies':
          pulumi.Input.mapInputValue<
            List<LifecyclePolicyPolicyDetailsActionCrossRegionCopy>,
            List<Map<String, dynamic>>
          >(
            crossRegionCopies,
            (value) =>
                pulumi.Input.encodeList<
                  LifecyclePolicyPolicyDetailsActionCrossRegionCopy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      crossRegionCopies: pulumi.decodeInput(
        map['crossRegionCopies'],
        (value) => pulumi.decodeObjectList(
          value,
          LifecyclePolicyPolicyDetailsActionCrossRegionCopy.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
