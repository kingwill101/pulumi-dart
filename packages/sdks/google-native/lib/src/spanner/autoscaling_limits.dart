// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The autoscaling limits for the instance. Users can define the minimum and maximum compute capacity allocated to the instance, and the autoscaler will only scale within that range. Users can either use nodes or processing units to specify the limits, but should use the same unit to set both the min_limit and max_limit.
class const AutoscalingLimits({
  /// Maximum number of nodes allocated to the instance. If set, this number should be greater than or equal to min_nodes.
  final pulumi.Input<int?>? maxNodes,

  /// Maximum number of processing units allocated to the instance. If set, this number should be multiples of 1000 and be greater than or equal to min_processing_units.
  final pulumi.Input<int?>? maxProcessingUnits,

  /// Minimum number of nodes allocated to the instance. If set, this number should be greater than or equal to 1.
  final pulumi.Input<int?>? minNodes,

  /// Minimum number of processing units allocated to the instance. If set, this number should be multiples of 1000.
  final pulumi.Input<int?>? minProcessingUnits,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxNodes': ?maxNodes,
      'maxProcessingUnits': ?maxProcessingUnits,
      'minNodes': ?minNodes,
      'minProcessingUnits': ?minProcessingUnits,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxNodes: pulumi.decodeOptionalInput(map['maxNodes'], pulumi.decodeInt),
      maxProcessingUnits: pulumi.decodeOptionalInput(
        map['maxProcessingUnits'],
        pulumi.decodeInt,
      ),
      minNodes: pulumi.decodeOptionalInput(map['minNodes'], pulumi.decodeInt),
      minProcessingUnits: pulumi.decodeOptionalInput(
        map['minProcessingUnits'],
        pulumi.decodeInt,
      ),
    );
  }
}
