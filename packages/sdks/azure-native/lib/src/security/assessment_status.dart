// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The result of the assessment
class const AssessmentStatus({
  /// Programmatic code for the cause of the assessment status
  final pulumi.Input<String?>? cause,

  /// Programmatic code for the status of the assessment
  required final pulumi.Input<dynamic> code,

  /// Human readable description of the assessment status
  final pulumi.Input<String?>? description,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cause': ?cause,
      'code': code,
      'description': ?description,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cause: pulumi.decodeOptionalInput(map['cause'], pulumi.decodeString),
      code: pulumi.decodeInput(map['code'], (value) => value),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
    );
  }
}
