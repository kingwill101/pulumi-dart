// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Standard rollout policy is the default policy for blue-green.
class const StandardRolloutPolicyContainerV1beta1({
  /// Number of blue nodes to drain in a batch.
  final pulumi.Input<int?>? batchNodeCount,

  /// Percentage of the blue pool nodes to drain in a batch. The range of this field should be (0.0, 1.0].
  final pulumi.Input<double?>? batchPercentage,

  /// Soak time after each batch gets drained. Default to zero.
  final pulumi.Input<String?>? batchSoakDuration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'batchNodeCount': ?batchNodeCount,
      'batchPercentage': ?batchPercentage,
      'batchSoakDuration': ?batchSoakDuration,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      batchNodeCount: pulumi.decodeOptionalInput(
        map['batchNodeCount'],
        pulumi.decodeInt,
      ),
      batchPercentage: pulumi.decodeOptionalInput(
        map['batchPercentage'],
        pulumi.decodeNumber,
      ),
      batchSoakDuration: pulumi.decodeOptionalInput(
        map['batchSoakDuration'],
        pulumi.decodeString,
      ),
    );
  }
}
