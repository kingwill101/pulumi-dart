// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The result of the assessment
class const AssessmentStatusResponseResponse({
  /// Programmatic code for the cause of the assessment status
  final pulumi.Input<String?>? cause,

  /// Programmatic code for the status of the assessment
  required final pulumi.Input<String> code,

  /// Human readable description of the assessment status
  final pulumi.Input<String?>? description,

  /// The time that the assessment was created and first evaluated. Returned as UTC time in ISO 8601 format
  required final pulumi.Input<String> firstEvaluationDate,

  /// The time that the status of the assessment last changed. Returned as UTC time in ISO 8601 format
  required final pulumi.Input<String> statusChangeDate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cause': ?cause,
      'code': code,
      'description': ?description,
      'firstEvaluationDate': firstEvaluationDate,
      'statusChangeDate': statusChangeDate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cause: pulumi.decodeOptionalInput(map['cause'], pulumi.decodeString),
      code: pulumi.decodeInput(map['code'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      firstEvaluationDate: pulumi.decodeInput(
        map['firstEvaluationDate'],
        pulumi.decodeString,
      ),
      statusChangeDate: pulumi.decodeInput(
        map['statusChangeDate'],
        pulumi.decodeString,
      ),
    );
  }
}
