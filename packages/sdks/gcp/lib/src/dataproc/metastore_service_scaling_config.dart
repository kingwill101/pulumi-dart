// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'metastore_service_scaling_config_autoscaling_config.dart';

class const MetastoreServiceScalingConfig({
  /// Represents the autoscaling configuration of a metastore service.
  /// Structure is documented below.
  final pulumi.Input<MetastoreServiceScalingConfigAutoscalingConfig?>?
  autoscalingConfig,

  /// Metastore instance sizes.
  /// Possible values are: `EXTRA_SMALL`, `SMALL`, `MEDIUM`, `LARGE`, `EXTRA_LARGE`.
  final pulumi.Input<String?>? instanceSize,

  /// Scaling factor, in increments of 0.1 for values less than 1.0, and increments of 1.0 for values greater than 1.0.
  final pulumi.Input<double?>? scalingFactor,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoscalingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            MetastoreServiceScalingConfigAutoscalingConfig,
            Map<String, dynamic>
          >(autoscalingConfig, (value) => value.toMap()),
      'instanceSize': ?instanceSize,
      'scalingFactor': ?scalingFactor,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoscalingConfig: pulumi.decodeOptionalObjectInput(
        map['autoscalingConfig'],
        MetastoreServiceScalingConfigAutoscalingConfig.fromMap,
      ),
      instanceSize: pulumi.decodeOptionalInput(
        map['instanceSize'],
        pulumi.decodeString,
      ),
      scalingFactor: pulumi.decodeOptionalInput(
        map['scalingFactor'],
        pulumi.decodeNumber,
      ),
    );
  }
}
