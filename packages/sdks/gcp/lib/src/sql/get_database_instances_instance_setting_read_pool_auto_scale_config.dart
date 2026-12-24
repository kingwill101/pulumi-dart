// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_database_instances_instance_setting_read_pool_auto_scale_config_target_metric.dart';

class const GetDatabaseInstancesInstanceSettingReadPoolAutoScaleConfig({
  /// True if auto scale in is disabled.
  required final pulumi.Input<bool> disableScaleIn,

  /// True if Read Pool Auto Scale is enabled.
  required final pulumi.Input<bool> enabled,

  /// Maximum number of nodes in the read pool. If set to lower than current node count, node count will be updated.
  required final pulumi.Input<int> maxNodeCount,

  /// Minimum number of nodes in the read pool. If set to higher than current node count, node count will be updated.
  required final pulumi.Input<int> minNodeCount,

  /// The cooldown period for scale in operations.
  required final pulumi.Input<int> scaleInCooldownSeconds,

  /// The cooldown period for scale out operations.
  required final pulumi.Input<int> scaleOutCooldownSeconds,

  /// Target metrics for Read Pool Auto Scale.
  required final pulumi.Input<
    List<GetDatabaseInstancesInstanceSettingReadPoolAutoScaleConfigTargetMetric>
  >
  targetMetrics,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disableScaleIn': disableScaleIn,
      'enabled': enabled,
      'maxNodeCount': maxNodeCount,
      'minNodeCount': minNodeCount,
      'scaleInCooldownSeconds': scaleInCooldownSeconds,
      'scaleOutCooldownSeconds': scaleOutCooldownSeconds,
      'targetMetrics':
          pulumi.Input.mapInputValue<
            List<
              GetDatabaseInstancesInstanceSettingReadPoolAutoScaleConfigTargetMetric
            >,
            List<Map<String, dynamic>>
          >(
            targetMetrics,
            (value) =>
                pulumi.Input.encodeList<
                  GetDatabaseInstancesInstanceSettingReadPoolAutoScaleConfigTargetMetric,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disableScaleIn: pulumi.decodeInput(
        map['disableScaleIn'],
        pulumi.decodeBool,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      maxNodeCount: pulumi.decodeInput(map['maxNodeCount'], pulumi.decodeInt),
      minNodeCount: pulumi.decodeInput(map['minNodeCount'], pulumi.decodeInt),
      scaleInCooldownSeconds: pulumi.decodeInput(
        map['scaleInCooldownSeconds'],
        pulumi.decodeInt,
      ),
      scaleOutCooldownSeconds: pulumi.decodeInput(
        map['scaleOutCooldownSeconds'],
        pulumi.decodeInt,
      ),
      targetMetrics: pulumi.decodeInput(
        map['targetMetrics'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDatabaseInstancesInstanceSettingReadPoolAutoScaleConfigTargetMetric
              .fromMap,
        ),
      ),
    );
  }
}
