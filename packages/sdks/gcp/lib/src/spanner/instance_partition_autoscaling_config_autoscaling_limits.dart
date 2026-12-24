// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InstancePartitionAutoscalingConfigAutoscalingLimits({
  /// Specifies maximum number of nodes allocated to the instance partition. If set, this number
  /// should be greater than or equal to min_nodes.
  final pulumi.Input<int?>? maxNodes,

  /// Specifies maximum number of processing units allocated to the instance partition.
  /// If set, this number should be multiples of 1000 and be greater than or equal to
  /// min_processing_units.
  final pulumi.Input<int?>? maxProcessingUnits,

  /// Specifies number of nodes allocated to the instance partition. If set, this number
  /// should be greater than or equal to 1.
  final pulumi.Input<int?>? minNodes,

  /// Specifies minimum number of processing units allocated to the instance partition.
  /// If set, this number should be multiples of 1000.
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
