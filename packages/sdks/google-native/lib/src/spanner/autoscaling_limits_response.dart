// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The autoscaling limits for the instance. Users can define the minimum and maximum compute capacity allocated to the instance, and the autoscaler will only scale within that range. Users can either use nodes or processing units to specify the limits, but should use the same unit to set both the min_limit and max_limit.
class const AutoscalingLimitsResponse({
  /// Maximum number of nodes allocated to the instance. If set, this number should be greater than or equal to min_nodes.
  required final pulumi.Input<int> maxNodes,

  /// Maximum number of processing units allocated to the instance. If set, this number should be multiples of 1000 and be greater than or equal to min_processing_units.
  required final pulumi.Input<int> maxProcessingUnits,

  /// Minimum number of nodes allocated to the instance. If set, this number should be greater than or equal to 1.
  required final pulumi.Input<int> minNodes,

  /// Minimum number of processing units allocated to the instance. If set, this number should be multiples of 1000.
  required final pulumi.Input<int> minProcessingUnits,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxNodes': maxNodes,
      'maxProcessingUnits': maxProcessingUnits,
      'minNodes': minNodes,
      'minProcessingUnits': minProcessingUnits,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxNodes: pulumi.decodeInput(map['maxNodes'], pulumi.decodeInt),
      maxProcessingUnits: pulumi.decodeInput(
        map['maxProcessingUnits'],
        pulumi.decodeInt,
      ),
      minNodes: pulumi.decodeInput(map['minNodes'], pulumi.decodeInt),
      minProcessingUnits: pulumi.decodeInput(
        map['minProcessingUnits'],
        pulumi.decodeInt,
      ),
    );
  }
}
