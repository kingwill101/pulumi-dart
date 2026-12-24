// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_group_manager_status_stateful_per_instance_configs_response_compute_v1.dart';

class const InstanceGroupManagerStatusStatefulResponseComputeV1({
  /// A bit indicating whether the managed instance group has stateful configuration, that is, if you have configured any items in a stateful policy or in per-instance configs. The group might report that it has no stateful configuration even when there is still some preserved state on a managed instance, for example, if you have deleted all PICs but not yet applied those deletions.
  required final pulumi.Input<bool> hasStatefulConfig,

  /// Status of per-instance configurations on the instance.
  required final pulumi.Input<
    InstanceGroupManagerStatusStatefulPerInstanceConfigsResponseComputeV1
  >
  perInstanceConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hasStatefulConfig': hasStatefulConfig,
      'perInstanceConfigs':
          pulumi.Input.mapInputValue<
            InstanceGroupManagerStatusStatefulPerInstanceConfigsResponseComputeV1,
            Map<String, dynamic>
          >(perInstanceConfigs, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hasStatefulConfig: pulumi.decodeInput(
        map['hasStatefulConfig'],
        pulumi.decodeBool,
      ),
      perInstanceConfigs: pulumi.decodeObjectInput(
        map['perInstanceConfigs'],
        InstanceGroupManagerStatusStatefulPerInstanceConfigsResponseComputeV1
            .fromMap,
      ),
    );
  }
}
