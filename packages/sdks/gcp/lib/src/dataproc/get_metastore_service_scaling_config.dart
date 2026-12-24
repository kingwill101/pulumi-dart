// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_metastore_service_scaling_config_autoscaling_config.dart';

class const GetMetastoreServiceScalingConfig({
  /// Represents the autoscaling configuration of a metastore service.
  required final pulumi.Input<
    List<GetMetastoreServiceScalingConfigAutoscalingConfig>
  >
  autoscalingConfigs,

  /// Metastore instance sizes. Possible values: ["EXTRA_SMALL", "SMALL", "MEDIUM", "LARGE", "EXTRA_LARGE"]
  required final pulumi.Input<String> instanceSize,

  /// Scaling factor, in increments of 0.1 for values less than 1.0, and increments of 1.0 for values greater than 1.0.
  required final pulumi.Input<double> scalingFactor,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoscalingConfigs':
          pulumi.Input.mapInputValue<
            List<GetMetastoreServiceScalingConfigAutoscalingConfig>,
            List<Map<String, dynamic>>
          >(
            autoscalingConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetMetastoreServiceScalingConfigAutoscalingConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'instanceSize': instanceSize,
      'scalingFactor': scalingFactor,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoscalingConfigs: pulumi.decodeInput(
        map['autoscalingConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetMetastoreServiceScalingConfigAutoscalingConfig.fromMap,
        ),
      ),
      instanceSize: pulumi.decodeInput(
        map['instanceSize'],
        pulumi.decodeString,
      ),
      scalingFactor: pulumi.decodeInput(
        map['scalingFactor'],
        pulumi.decodeNumber,
      ),
    );
  }
}
