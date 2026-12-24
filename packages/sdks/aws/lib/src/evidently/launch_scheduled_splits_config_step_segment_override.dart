// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LaunchScheduledSplitsConfigStepSegmentOverride({
  /// Specifies a number indicating the order to use to evaluate segment overrides, if there are more than one. Segment overrides with lower numbers are evaluated first.
  required final pulumi.Input<int> evaluationOrder,

  /// The name or ARN of the segment to use.
  required final pulumi.Input<String> segment,

  /// The traffic allocation percentages among the feature variations to assign to this segment. This is a set of key-value pairs. The keys are variation names. The values represent the amount of traffic to allocate to that variation for this segment. This is expressed in thousandths of a percent, so a weight of 50000 represents 50% of traffic.
  required final pulumi.Input<Map<String, int>> weights,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'evaluationOrder': evaluationOrder,
      'segment': segment,
      'weights': weights,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      evaluationOrder: pulumi.decodeInput(
        map['evaluationOrder'],
        pulumi.decodeInt,
      ),
      segment: pulumi.decodeInput(map['segment'], pulumi.decodeString),
      weights: pulumi.decodeInput(
        map['weights'],
        (value) => pulumi.decodeMap(value, pulumi.decodeInt),
      ),
    );
  }
}
