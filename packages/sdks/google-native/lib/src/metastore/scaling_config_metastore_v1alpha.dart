// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scaling_config_instance_size_metastore_v1alpha.dart';

/// Represents the scaling configuration of a metastore service.
class const ScalingConfigMetastoreV1alpha({
  /// An enum of readable instance sizes, with each instance size mapping to a float value (e.g. InstanceSize.EXTRA_SMALL = scaling_factor(0.1))
  final pulumi.Input<ScalingConfigInstanceSizeMetastoreV1alpha?>? instanceSize,

  /// Scaling factor, increments of 0.1 for values less than 1.0, and increments of 1.0 for values greater than 1.0.
  final pulumi.Input<double?>? scalingFactor,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceSize':
          ?pulumi.Input.mapOptionalInputValue<
            ScalingConfigInstanceSizeMetastoreV1alpha,
            String
          >(instanceSize, (value) => value.wireValue),
      'scalingFactor': ?scalingFactor,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceSize: pulumi.decodeEnumOptionalInput(
        map['instanceSize'],
        ScalingConfigInstanceSizeMetastoreV1alpha.fromValue,
      ),
      scalingFactor: pulumi.decodeOptionalInput(
        map['scalingFactor'],
        pulumi.decodeNumber,
      ),
    );
  }
}
