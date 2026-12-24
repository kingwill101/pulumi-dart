// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AutoProtectionPolicyBindingSummary({
  /// (Output)
  /// The total number of projects protected by the policy.
  final pulumi.Input<String?>? projectCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'projectCount': ?projectCount};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      projectCount: pulumi.decodeOptionalInput(
        map['projectCount'],
        pulumi.decodeString,
      ),
    );
  }
}
