// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_group_manager_status_all_instances_config_response_compute_beta.dart';
import 'instance_group_manager_status_stateful_response_compute_beta.dart';
import 'instance_group_manager_status_version_target_response_compute_beta.dart';

class const InstanceGroupManagerStatusResponseComputeBeta({
  /// [Output only] Status of all-instances configuration on the group.
  required final pulumi.Input<
    InstanceGroupManagerStatusAllInstancesConfigResponseComputeBeta
  >
  allInstancesConfig,

  /// The URL of the Autoscaler that targets this instance group manager.
  required final pulumi.Input<String> autoscaler,

  /// A bit indicating whether the managed instance group is in a stable state. A stable state means that: none of the instances in the managed instance group is currently undergoing any type of change (for example, creation, restart, or deletion); no future changes are scheduled for instances in the managed instance group; and the managed instance group itself is not being modified.
  required final pulumi.Input<bool> isStable,

  /// Stateful status of the given Instance Group Manager.
  required final pulumi.Input<
    InstanceGroupManagerStatusStatefulResponseComputeBeta
  >
  stateful,

  /// A status of consistency of Instances' versions with their target version specified by version field on Instance Group Manager.
  required final pulumi.Input<
    InstanceGroupManagerStatusVersionTargetResponseComputeBeta
  >
  versionTarget,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allInstancesConfig':
          pulumi.Input.mapInputValue<
            InstanceGroupManagerStatusAllInstancesConfigResponseComputeBeta,
            Map<String, dynamic>
          >(allInstancesConfig, (value) => value.toMap()),
      'autoscaler': autoscaler,
      'isStable': isStable,
      'stateful':
          pulumi.Input.mapInputValue<
            InstanceGroupManagerStatusStatefulResponseComputeBeta,
            Map<String, dynamic>
          >(stateful, (value) => value.toMap()),
      'versionTarget':
          pulumi.Input.mapInputValue<
            InstanceGroupManagerStatusVersionTargetResponseComputeBeta,
            Map<String, dynamic>
          >(versionTarget, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allInstancesConfig: pulumi.decodeObjectInput(
        map['allInstancesConfig'],
        InstanceGroupManagerStatusAllInstancesConfigResponseComputeBeta.fromMap,
      ),
      autoscaler: pulumi.decodeInput(map['autoscaler'], pulumi.decodeString),
      isStable: pulumi.decodeInput(map['isStable'], pulumi.decodeBool),
      stateful: pulumi.decodeObjectInput(
        map['stateful'],
        InstanceGroupManagerStatusStatefulResponseComputeBeta.fromMap,
      ),
      versionTarget: pulumi.decodeObjectInput(
        map['versionTarget'],
        InstanceGroupManagerStatusVersionTargetResponseComputeBeta.fromMap,
      ),
    );
  }
}
