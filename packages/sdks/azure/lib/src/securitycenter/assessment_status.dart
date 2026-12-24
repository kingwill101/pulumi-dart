// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AssessmentStatus({
  /// Specifies the cause of the assessment status.
  final pulumi.Input<String?>? cause,

  /// Specifies the programmatic code of the assessment status. Possible values are `Healthy`, `Unhealthy` and `NotApplicable`.
  required final pulumi.Input<String> code,

  /// Specifies the human readable description of the assessment status.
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
      code: pulumi.decodeInput(map['code'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
    );
  }
}
