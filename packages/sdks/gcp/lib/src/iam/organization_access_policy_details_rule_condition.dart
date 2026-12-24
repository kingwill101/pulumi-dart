// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const OrganizationAccessPolicyDetailsRuleCondition({
  /// Textual representation of an expression in Common Expression Language
  /// syntax.
  final pulumi.Input<String?>? expression,

  /// The identifier for this object. Format specified above.
  required final pulumi.Input<String> service,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'expression': ?expression, 'service': service};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expression: pulumi.decodeOptionalInput(
        map['expression'],
        pulumi.decodeString,
      ),
      service: pulumi.decodeInput(map['service'], pulumi.decodeString),
    );
  }
}
