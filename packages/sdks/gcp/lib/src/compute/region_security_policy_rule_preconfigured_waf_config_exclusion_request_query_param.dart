// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RegionSecurityPolicyRulePreconfiguredWafConfigExclusionRequestQueryParam({
  /// You can specify an exact match or a partial match by using a field operator and a field value.
  /// Available options:
  /// EQUALS: The operator matches if the field value equals the specified value.
  /// STARTS_WITH: The operator matches if the field value starts with the specified value.
  /// ENDS_WITH: The operator matches if the field value ends with the specified value.
  /// CONTAINS: The operator matches if the field value contains the specified value.
  /// EQUALS_ANY: The operator matches if the field value is any value.
  /// Possible values are: `CONTAINS`, `ENDS_WITH`, `EQUALS`, `EQUALS_ANY`, `STARTS_WITH`.
  required final pulumi.Input<String> operator,

  /// A request field matching the specified value will be excluded from inspection during preconfigured WAF evaluation.
  /// The field value must be given if the field operator is not EQUALS_ANY, and cannot be given if the field operator is EQUALS_ANY.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'operator': operator, 'value': ?value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      operator: pulumi.decodeInput(map['operator'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
