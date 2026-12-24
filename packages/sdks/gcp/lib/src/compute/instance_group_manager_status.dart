// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_group_manager_status_all_instances_config.dart';
import 'instance_group_manager_status_stateful.dart';
import 'instance_group_manager_status_version_target.dart';

class const InstanceGroupManagerStatus({
  /// Properties to set on all instances in the group. After setting
  /// allInstancesConfig on the group, you must update the group's instances to
  /// apply the configuration.
  final pulumi.Input<List<InstanceGroupManagerStatusAllInstancesConfig>?>?
  allInstancesConfigs,

  /// A bit indicating whether the managed instance group is in a stable state. A stable state means that: none of the instances in the managed instance group is currently undergoing any type of change (for example, creation, restart, or deletion); no future changes are scheduled for instances in the managed instance group; and the managed instance group itself is not being modified.
  final pulumi.Input<bool?>? isStable,

  /// Stateful status of the given Instance Group Manager.
  final pulumi.Input<List<InstanceGroupManagerStatusStateful>?>? statefuls,

  /// A status of consistency of Instances' versions with their target version specified by version field on Instance Group Manager.
  final pulumi.Input<List<InstanceGroupManagerStatusVersionTarget>?>?
  versionTargets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allInstancesConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstanceGroupManagerStatusAllInstancesConfig>,
            List<Map<String, dynamic>>
          >(
            allInstancesConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceGroupManagerStatusAllInstancesConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'isStable': ?isStable,
      'statefuls':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstanceGroupManagerStatusStateful>,
            List<Map<String, dynamic>>
          >(
            statefuls,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceGroupManagerStatusStateful,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'versionTargets':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstanceGroupManagerStatusVersionTarget>,
            List<Map<String, dynamic>>
          >(
            versionTargets,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceGroupManagerStatusVersionTarget,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allInstancesConfigs: pulumi.decodeOptionalInput(
        map['allInstancesConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          InstanceGroupManagerStatusAllInstancesConfig.fromMap,
        ),
      ),
      isStable: pulumi.decodeOptionalInput(map['isStable'], pulumi.decodeBool),
      statefuls: pulumi.decodeOptionalInput(
        map['statefuls'],
        (value) => pulumi.decodeObjectList(
          value,
          InstanceGroupManagerStatusStateful.fromMap,
        ),
      ),
      versionTargets: pulumi.decodeOptionalInput(
        map['versionTargets'],
        (value) => pulumi.decodeObjectList(
          value,
          InstanceGroupManagerStatusVersionTarget.fromMap,
        ),
      ),
    );
  }
}
