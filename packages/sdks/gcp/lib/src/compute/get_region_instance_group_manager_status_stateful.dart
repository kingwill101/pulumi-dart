// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_region_instance_group_manager_status_stateful_per_instance_config.dart';

class const GetRegionInstanceGroupManagerStatusStateful({
  /// A bit indicating whether the managed instance group has stateful configuration, that is, if you have configured any items in a stateful policy or in per-instance configs. The group might report that it has no stateful config even when there is still some preserved state on a managed instance, for example, if you have deleted all PICs but not yet applied those deletions.
  required final pulumi.Input<bool> hasStatefulConfig,

  /// Status of per-instance configs on the instances.
  required final pulumi.Input<
    List<GetRegionInstanceGroupManagerStatusStatefulPerInstanceConfig>
  >
  perInstanceConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hasStatefulConfig': hasStatefulConfig,
      'perInstanceConfigs':
          pulumi.Input.mapInputValue<
            List<GetRegionInstanceGroupManagerStatusStatefulPerInstanceConfig>,
            List<Map<String, dynamic>>
          >(
            perInstanceConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetRegionInstanceGroupManagerStatusStatefulPerInstanceConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hasStatefulConfig: pulumi.decodeInput(
        map['hasStatefulConfig'],
        pulumi.decodeBool,
      ),
      perInstanceConfigs: pulumi.decodeInput(
        map['perInstanceConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionInstanceGroupManagerStatusStatefulPerInstanceConfig.fromMap,
        ),
      ),
    );
  }
}
