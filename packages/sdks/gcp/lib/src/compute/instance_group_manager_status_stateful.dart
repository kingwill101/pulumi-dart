// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_group_manager_status_stateful_per_instance_config.dart';

class const InstanceGroupManagerStatusStateful({
  /// A bit indicating whether the managed instance group has stateful configuration, that is, if you have configured any items in a stateful policy or in per-instance configs. The group might report that it has no stateful config even when there is still some preserved state on a managed instance, for example, if you have deleted all PICs but not yet applied those deletions.
  final pulumi.Input<bool?>? hasStatefulConfig,

  /// Status of per-instance configs on the instances.
  final pulumi.Input<
    List<InstanceGroupManagerStatusStatefulPerInstanceConfig>?
  >?
  perInstanceConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hasStatefulConfig': ?hasStatefulConfig,
      'perInstanceConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstanceGroupManagerStatusStatefulPerInstanceConfig>,
            List<Map<String, dynamic>>
          >(
            perInstanceConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceGroupManagerStatusStatefulPerInstanceConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hasStatefulConfig: pulumi.decodeOptionalInput(
        map['hasStatefulConfig'],
        pulumi.decodeBool,
      ),
      perInstanceConfigs: pulumi.decodeOptionalInput(
        map['perInstanceConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          InstanceGroupManagerStatusStatefulPerInstanceConfig.fromMap,
        ),
      ),
    );
  }
}
