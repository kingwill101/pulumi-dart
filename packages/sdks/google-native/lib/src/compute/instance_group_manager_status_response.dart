// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_group_manager_status_all_instances_config_response.dart';
import 'instance_group_manager_status_stateful_response.dart';
import 'instance_group_manager_status_version_target_response.dart';

class const InstanceGroupManagerStatusResponse({
  /// [Output only] Status of all-instances configuration on the group.
  required final pulumi.Input<
    InstanceGroupManagerStatusAllInstancesConfigResponse
  >
  allInstancesConfig,

  /// The URL of the Autoscaler that targets this instance group manager.
  required final pulumi.Input<String> autoscaler,

  /// A bit indicating whether the managed instance group is in a stable state. A stable state means that: none of the instances in the managed instance group is currently undergoing any type of change (for example, creation, restart, or deletion); no future changes are scheduled for instances in the managed instance group; and the managed instance group itself is not being modified.
  required final pulumi.Input<bool> isStable,

  /// Stateful status of the given Instance Group Manager.
  required final pulumi.Input<InstanceGroupManagerStatusStatefulResponse>
  stateful,

  /// A status of consistency of Instances' versions with their target version specified by version field on Instance Group Manager.
  required final pulumi.Input<InstanceGroupManagerStatusVersionTargetResponse>
  versionTarget,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allInstancesConfig':
          pulumi.Input.mapInputValue<
            InstanceGroupManagerStatusAllInstancesConfigResponse,
            Map<String, dynamic>
          >(allInstancesConfig, (value) => value.toMap()),
      'autoscaler': autoscaler,
      'isStable': isStable,
      'stateful':
          pulumi.Input.mapInputValue<
            InstanceGroupManagerStatusStatefulResponse,
            Map<String, dynamic>
          >(stateful, (value) => value.toMap()),
      'versionTarget':
          pulumi.Input.mapInputValue<
            InstanceGroupManagerStatusVersionTargetResponse,
            Map<String, dynamic>
          >(versionTarget, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allInstancesConfig: pulumi.decodeObjectInput(
        map['allInstancesConfig'],
        InstanceGroupManagerStatusAllInstancesConfigResponse.fromMap,
      ),
      autoscaler: pulumi.decodeInput(map['autoscaler'], pulumi.decodeString),
      isStable: pulumi.decodeInput(map['isStable'], pulumi.decodeBool),
      stateful: pulumi.decodeObjectInput(
        map['stateful'],
        InstanceGroupManagerStatusStatefulResponse.fromMap,
      ),
      versionTarget: pulumi.decodeObjectInput(
        map['versionTarget'],
        InstanceGroupManagerStatusVersionTargetResponse.fromMap,
      ),
    );
  }
}
