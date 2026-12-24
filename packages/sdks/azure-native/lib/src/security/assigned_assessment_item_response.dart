// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describe the properties of a security assessment object reference (by key)
class const AssignedAssessmentItemResponse({
  /// Unique key to a security assessment object
  final pulumi.Input<String?>? assessmentKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'assessmentKey': ?assessmentKey};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assessmentKey: pulumi.decodeOptionalInput(
        map['assessmentKey'],
        pulumi.decodeString,
      ),
    );
  }
}
