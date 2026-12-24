// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const OrganizationSecurityPolicyRuleRedirectOptions({
  /// Target for the redirect action. This is required if the type is EXTERNAL_302.
  final pulumi.Input<String?>? target,

  /// Type of the redirect action. For organization security policies, only EXTERNAL_302 is supported.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'target': ?target, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      target: pulumi.decodeOptionalInput(map['target'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
