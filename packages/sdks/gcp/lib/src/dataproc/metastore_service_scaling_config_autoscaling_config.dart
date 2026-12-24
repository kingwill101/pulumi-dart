// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'metastore_service_scaling_config_autoscaling_config_limit_config.dart';

class const MetastoreServiceScalingConfigAutoscalingConfig({
  /// Defines whether autoscaling is enabled. The default value is false.
  final pulumi.Input<bool?>? autoscalingEnabled,

  /// (Output)
  /// Output only. The scaling factor of a service with autoscaling enabled.
  final pulumi.Input<double?>? autoscalingFactor,

  /// Represents the limit configuration of a metastore service.
  /// Structure is documented below.
  final pulumi.Input<
    MetastoreServiceScalingConfigAutoscalingConfigLimitConfig?
  >?
  limitConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoscalingEnabled': ?autoscalingEnabled,
      'autoscalingFactor': ?autoscalingFactor,
      'limitConfig':
          ?pulumi.Input.mapOptionalInputValue<
            MetastoreServiceScalingConfigAutoscalingConfigLimitConfig,
            Map<String, dynamic>
          >(limitConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoscalingEnabled: pulumi.decodeOptionalInput(
        map['autoscalingEnabled'],
        pulumi.decodeBool,
      ),
      autoscalingFactor: pulumi.decodeOptionalInput(
        map['autoscalingFactor'],
        pulumi.decodeNumber,
      ),
      limitConfig: pulumi.decodeOptionalObjectInput(
        map['limitConfig'],
        MetastoreServiceScalingConfigAutoscalingConfigLimitConfig.fromMap,
      ),
    );
  }
}
