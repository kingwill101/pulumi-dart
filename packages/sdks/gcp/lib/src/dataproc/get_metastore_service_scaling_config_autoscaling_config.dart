// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_metastore_service_scaling_config_autoscaling_config_limit_config.dart';

class const GetMetastoreServiceScalingConfigAutoscalingConfig({
  /// Defines whether autoscaling is enabled. The default value is false.
  required final pulumi.Input<bool> autoscalingEnabled,

  /// Output only. The scaling factor of a service with autoscaling enabled.
  required final pulumi.Input<double> autoscalingFactor,

  /// Represents the limit configuration of a metastore service.
  required final pulumi.Input<
    List<GetMetastoreServiceScalingConfigAutoscalingConfigLimitConfig>
  >
  limitConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoscalingEnabled': autoscalingEnabled,
      'autoscalingFactor': autoscalingFactor,
      'limitConfigs':
          pulumi.Input.mapInputValue<
            List<GetMetastoreServiceScalingConfigAutoscalingConfigLimitConfig>,
            List<Map<String, dynamic>>
          >(
            limitConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetMetastoreServiceScalingConfigAutoscalingConfigLimitConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoscalingEnabled: pulumi.decodeInput(
        map['autoscalingEnabled'],
        pulumi.decodeBool,
      ),
      autoscalingFactor: pulumi.decodeInput(
        map['autoscalingFactor'],
        pulumi.decodeNumber,
      ),
      limitConfigs: pulumi.decodeInput(
        map['limitConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetMetastoreServiceScalingConfigAutoscalingConfigLimitConfig.fromMap,
        ),
      ),
    );
  }
}
