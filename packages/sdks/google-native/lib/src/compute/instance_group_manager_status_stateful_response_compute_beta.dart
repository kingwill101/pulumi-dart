// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_group_manager_status_stateful_per_instance_configs_response_compute_beta.dart';

class const InstanceGroupManagerStatusStatefulResponseComputeBeta({
  /// A bit indicating whether the managed instance group has stateful configuration, that is, if you have configured any items in a stateful policy or in per-instance configs. The group might report that it has no stateful configuration even when there is still some preserved state on a managed instance, for example, if you have deleted all PICs but not yet applied those deletions.
  required final pulumi.Input<bool> hasStatefulConfig,

  /// A bit indicating whether the managed instance group has stateful configuration, that is, if you have configured any items in a stateful policy or in per-instance configs. The group might report that it has no stateful configuration even when there is still some preserved state on a managed instance, for example, if you have deleted all PICs but not yet applied those deletions. This field is deprecated in favor of has_stateful_config.
  required final pulumi.Input<bool> isStateful,

  /// Status of per-instance configurations on the instance.
  required final pulumi.Input<
    InstanceGroupManagerStatusStatefulPerInstanceConfigsResponseComputeBeta
  >
  perInstanceConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hasStatefulConfig': hasStatefulConfig,
      'isStateful': isStateful,
      'perInstanceConfigs':
          pulumi.Input.mapInputValue<
            InstanceGroupManagerStatusStatefulPerInstanceConfigsResponseComputeBeta,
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
      isStateful: pulumi.decodeInput(map['isStateful'], pulumi.decodeBool),
      perInstanceConfigs: pulumi.decodeObjectInput(
        map['perInstanceConfigs'],
        InstanceGroupManagerStatusStatefulPerInstanceConfigsResponseComputeBeta
            .fromMap,
      ),
    );
  }
}
