// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Time-based Constraint for Study
class const GoogleCloudAiplatformV1beta1StudyTimeConstraint({
  /// Compares the wallclock time to this time. Must use UTC timezone.
  final pulumi.Input<String?>? endTime,

  /// Counts the wallclock time passed since the creation of this Study.
  final pulumi.Input<String?>? maxDuration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'endTime': ?endTime, 'maxDuration': ?maxDuration};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endTime: pulumi.decodeOptionalInput(map['endTime'], pulumi.decodeString),
      maxDuration: pulumi.decodeOptionalInput(
        map['maxDuration'],
        pulumi.decodeString,
      ),
    );
  }
}
