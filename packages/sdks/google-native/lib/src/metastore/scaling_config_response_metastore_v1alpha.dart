// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents the scaling configuration of a metastore service.
class const ScalingConfigResponseMetastoreV1alpha({
  /// An enum of readable instance sizes, with each instance size mapping to a float value (e.g. InstanceSize.EXTRA_SMALL = scaling_factor(0.1))
  required final pulumi.Input<String> instanceSize,

  /// Scaling factor, increments of 0.1 for values less than 1.0, and increments of 1.0 for values greater than 1.0.
  required final pulumi.Input<double> scalingFactor,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceSize': instanceSize,
      'scalingFactor': scalingFactor,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
