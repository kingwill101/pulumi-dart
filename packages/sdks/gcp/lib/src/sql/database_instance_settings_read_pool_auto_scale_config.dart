// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'database_instance_settings_read_pool_auto_scale_config_target_metric.dart';

class const DatabaseInstanceSettingsReadPoolAutoScaleConfig({
  /// True if auto scale in is disabled.
  final pulumi.Input<bool?>? disableScaleIn,

  /// True if Read Pool Auto Scale is enabled.
  final pulumi.Input<bool?>? enabled,

  /// Maximum number of nodes in the read pool. If set to lower than current node count, node count will be updated.
  final pulumi.Input<int?>? maxNodeCount,

  /// Minimum number of nodes in the read pool. If set to higher than current node count, node count will be updated.
  final pulumi.Input<int?>? minNodeCount,

  /// The cooldown period for scale in operations.
  final pulumi.Input<int?>? scaleInCooldownSeconds,

  /// The cooldown period for scale out operations.
  final pulumi.Input<int?>? scaleOutCooldownSeconds,

  /// Target metrics for Read Pool Auto Scale. Must specify `target_metrics.metric` and `target_metrics.target_value` in subblock.
  final pulumi.Input<
    List<DatabaseInstanceSettingsReadPoolAutoScaleConfigTargetMetric>?
  >?
  targetMetrics,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disableScaleIn': ?disableScaleIn,
      'enabled': ?enabled,
      'maxNodeCount': ?maxNodeCount,
      'minNodeCount': ?minNodeCount,
      'scaleInCooldownSeconds': ?scaleInCooldownSeconds,
      'scaleOutCooldownSeconds': ?scaleOutCooldownSeconds,
      'targetMetrics':
          ?pulumi.Input.mapOptionalInputValue<
            List<DatabaseInstanceSettingsReadPoolAutoScaleConfigTargetMetric>,
            List<Map<String, dynamic>>
          >(
            targetMetrics,
            (value) =>
                pulumi.Input.encodeList<
                  DatabaseInstanceSettingsReadPoolAutoScaleConfigTargetMetric,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disableScaleIn: pulumi.decodeOptionalInput(
        map['disableScaleIn'],
        pulumi.decodeBool,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      maxNodeCount: pulumi.decodeOptionalInput(
        map['maxNodeCount'],
        pulumi.decodeInt,
      ),
      minNodeCount: pulumi.decodeOptionalInput(
        map['minNodeCount'],
        pulumi.decodeInt,
      ),
      scaleInCooldownSeconds: pulumi.decodeOptionalInput(
        map['scaleInCooldownSeconds'],
        pulumi.decodeInt,
      ),
      scaleOutCooldownSeconds: pulumi.decodeOptionalInput(
        map['scaleOutCooldownSeconds'],
        pulumi.decodeInt,
      ),
      targetMetrics: pulumi.decodeOptionalInput(
        map['targetMetrics'],
        (value) => pulumi.decodeObjectList(
          value,
          DatabaseInstanceSettingsReadPoolAutoScaleConfigTargetMetric.fromMap,
        ),
      ),
    );
  }
}
