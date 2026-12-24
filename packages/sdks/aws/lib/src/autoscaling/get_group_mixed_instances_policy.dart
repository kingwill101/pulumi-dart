// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_group_mixed_instances_policy_instances_distribution.dart';
import 'get_group_mixed_instances_policy_launch_template.dart';

class const GetGroupMixedInstancesPolicy({
  /// List of instances distribution objects.
  required final pulumi.Input<
    List<GetGroupMixedInstancesPolicyInstancesDistribution>
  >
  instancesDistributions,

  /// List of launch templates along with the overrides.
  required final pulumi.Input<List<GetGroupMixedInstancesPolicyLaunchTemplate>>
  launchTemplates,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instancesDistributions':
          pulumi.Input.mapInputValue<
            List<GetGroupMixedInstancesPolicyInstancesDistribution>,
            List<Map<String, dynamic>>
          >(
            instancesDistributions,
            (value) =>
                pulumi.Input.encodeList<
                  GetGroupMixedInstancesPolicyInstancesDistribution,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'launchTemplates':
          pulumi.Input.mapInputValue<
            List<GetGroupMixedInstancesPolicyLaunchTemplate>,
            List<Map<String, dynamic>>
          >(
            launchTemplates,
            (value) =>
                pulumi.Input.encodeList<
                  GetGroupMixedInstancesPolicyLaunchTemplate,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instancesDistributions: pulumi.decodeInput(
        map['instancesDistributions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGroupMixedInstancesPolicyInstancesDistribution.fromMap,
        ),
      ),
      launchTemplates: pulumi.decodeInput(
        map['launchTemplates'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGroupMixedInstancesPolicyLaunchTemplate.fromMap,
        ),
      ),
    );
  }
}
