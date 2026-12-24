// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Details of the compound assessment.
class const CompoundAssessmentDetailsResponse({
  /// Timestamp when the assessment was created.
  final pulumi.Input<String?>? createdTimestamp,

  /// Status of the assessment.
  required final pulumi.Input<String> status,

  /// Timestamp when the assessment was last updated.
  final pulumi.Input<String?>? updatedTimestamp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdTimestamp': ?createdTimestamp,
      'status': status,
      'updatedTimestamp': ?updatedTimestamp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdTimestamp: pulumi.decodeOptionalInput(
        map['createdTimestamp'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      updatedTimestamp: pulumi.decodeOptionalInput(
        map['updatedTimestamp'],
        pulumi.decodeString,
      ),
    );
  }
}
