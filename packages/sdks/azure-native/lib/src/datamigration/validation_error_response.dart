// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Description about the errors happen while performing migration validation
class const ValidationErrorResponse({
  /// Severity of the error
  final pulumi.Input<String?>? severity,

  /// Error Text
  final pulumi.Input<String?>? text,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'severity': ?severity, 'text': ?text};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      severity: pulumi.decodeOptionalInput(
        map['severity'],
        pulumi.decodeString,
      ),
      text: pulumi.decodeOptionalInput(map['text'], pulumi.decodeString),
    );
  }
}
