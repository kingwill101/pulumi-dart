// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_group_policy_assignment_resource_selector_selector.dart';

class const ResourceGroupPolicyAssignmentResourceSelector({
  /// Specifies a name for the resource selector.
  final pulumi.Input<String?>? name,

  /// One or more `resourceSelector` block as defined below.
  required final pulumi.Input<
    List<ResourceGroupPolicyAssignmentResourceSelectorSelector>
  >
  selectors,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'selectors':
          pulumi.Input.mapInputValue<
            List<ResourceGroupPolicyAssignmentResourceSelectorSelector>,
            List<Map<String, dynamic>>
          >(
            selectors,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceGroupPolicyAssignmentResourceSelectorSelector,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      selectors: pulumi.decodeInput(
        map['selectors'],
        (value) => pulumi.decodeObjectList(
          value,
          ResourceGroupPolicyAssignmentResourceSelectorSelector.fromMap,
        ),
      ),
    );
  }
}
