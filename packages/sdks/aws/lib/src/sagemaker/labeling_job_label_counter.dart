// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LabelingJobLabelCounter({
  /// Total number of objects that could not be labeled due to an error.
  required final pulumi.Input<int> failedNonRetryableError,

  /// Total number of objects labeled by a human worker.
  required final pulumi.Input<int> humanLabeled,

  /// Total number of objects labeled by automated data labeling.
  required final pulumi.Input<int> machineLabeled,

  /// Total number of objects labeled.
  required final pulumi.Input<int> totalLabeled,

  /// Total number of objects not yet labeled.
  required final pulumi.Input<int> unlabeled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'failedNonRetryableError': failedNonRetryableError,
      'humanLabeled': humanLabeled,
      'machineLabeled': machineLabeled,
      'totalLabeled': totalLabeled,
      'unlabeled': unlabeled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      failedNonRetryableError: pulumi.decodeInput(
        map['failedNonRetryableError'],
        pulumi.decodeInt,
      ),
      humanLabeled: pulumi.decodeInput(map['humanLabeled'], pulumi.decodeInt),
      machineLabeled: pulumi.decodeInput(
        map['machineLabeled'],
        pulumi.decodeInt,
      ),
      totalLabeled: pulumi.decodeInput(map['totalLabeled'], pulumi.decodeInt),
      unlabeled: pulumi.decodeInput(map['unlabeled'], pulumi.decodeInt),
    );
  }
}
