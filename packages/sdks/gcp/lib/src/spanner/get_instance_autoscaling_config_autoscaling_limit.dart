// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetInstanceAutoscalingConfigAutoscalingLimit({
  /// Specifies maximum number of nodes allocated to the instance. If set, this number
  /// should be greater than or equal to min_nodes.
  required final pulumi.Input<int> maxNodes,

  /// Specifies maximum number of processing units allocated to the instance.
  /// If set, this number should be multiples of 1000 and be greater than or equal to
  /// min_processing_units.
  required final pulumi.Input<int> maxProcessingUnits,

  /// Specifies number of nodes allocated to the instance. If set, this number
  /// should be greater than or equal to 1.
  required final pulumi.Input<int> minNodes,

  /// Specifies minimum number of processing units allocated to the instance.
  /// If set, this number should be multiples of 1000.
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
