// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RolloutKindErrorBudget({
  /// The maximum number of failed units allowed in a location without pausing
  /// the rollout.
  final pulumi.Input<int?>? allowedCount,

  /// The maximum percentage of units allowed to fail (0, 100] within a location
  /// without pausing the rollout.
  final pulumi.Input<int?>? allowedPercentage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedCount': ?allowedCount,
      'allowedPercentage': ?allowedPercentage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedCount: pulumi.decodeOptionalInput(
        map['allowedCount'],
        pulumi.decodeInt,
      ),
      allowedPercentage: pulumi.decodeOptionalInput(
        map['allowedPercentage'],
        pulumi.decodeInt,
      ),
    );
  }
}
