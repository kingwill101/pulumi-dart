// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A policy violation reported against a gallery artifact.
class const PolicyViolationResponse({
  /// Describes the nature of the policy violation.
  final pulumi.Input<String?>? category,

  /// Describes specific details about why this policy violation was reported.
  final pulumi.Input<String?>? details,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'category': ?category, 'details': ?details};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      category: pulumi.decodeOptionalInput(
        map['category'],
        pulumi.decodeString,
      ),
      details: pulumi.decodeOptionalInput(map['details'], pulumi.decodeString),
    );
  }
}
