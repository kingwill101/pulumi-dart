// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_group_manager_status_stateful_response_compute_v1.dart';
import 'instance_group_manager_status_version_target_response_compute_v1.dart';

class const InstanceGroupManagerStatusResponseComputeV1({
  /// The URL of the Autoscaler that targets this instance group manager.
  required final pulumi.Input<String> autoscaler,

  /// A bit indicating whether the managed instance group is in a stable state. A stable state means that: none of the instances in the managed instance group is currently undergoing any type of change (for example, creation, restart, or deletion); no future changes are scheduled for instances in the managed instance group; and the managed instance group itself is not being modified.
  required final pulumi.Input<bool> isStable,

  /// Stateful status of the given Instance Group Manager.
  required final pulumi.Input<
    InstanceGroupManagerStatusStatefulResponseComputeV1
  >
  stateful,

  /// A status of consistency of Instances' versions with their target version specified by version field on Instance Group Manager.
  required final pulumi.Input<
    InstanceGroupManagerStatusVersionTargetResponseComputeV1
  >
  versionTarget,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoscaler': autoscaler,
      'isStable': isStable,
      'stateful':
          pulumi.Input.mapInputValue<
            InstanceGroupManagerStatusStatefulResponseComputeV1,
            Map<String, dynamic>
          >(stateful, (value) => value.toMap()),
      'versionTarget':
          pulumi.Input.mapInputValue<
            InstanceGroupManagerStatusVersionTargetResponseComputeV1,
            Map<String, dynamic>
          >(versionTarget, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoscaler: pulumi.decodeInput(map['autoscaler'], pulumi.decodeString),
      isStable: pulumi.decodeInput(map['isStable'], pulumi.decodeBool),
      stateful: pulumi.decodeObjectInput(
        map['stateful'],
        InstanceGroupManagerStatusStatefulResponseComputeV1.fromMap,
      ),
      versionTarget: pulumi.decodeObjectInput(
        map['versionTarget'],
        InstanceGroupManagerStatusVersionTargetResponseComputeV1.fromMap,
      ),
    );
  }
}
