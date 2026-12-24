// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authz_policy_http_rule_to_not_operation_header_set_header_value.dart';

class const AuthzPolicyHttpRuleToNotOperationHeaderSetHeader({
  /// Specifies the name of the header in the request.
  final pulumi.Input<String?>? name,

  /// Specifies how the header match will be performed.
  /// Structure is documented below.
  final pulumi.Input<AuthzPolicyHttpRuleToNotOperationHeaderSetHeaderValue?>?
  value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'value':
          ?pulumi.Input.mapOptionalInputValue<
            AuthzPolicyHttpRuleToNotOperationHeaderSetHeaderValue,
            Map<String, dynamic>
          >(value, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      value: pulumi.decodeOptionalObjectInput(
        map['value'],
        AuthzPolicyHttpRuleToNotOperationHeaderSetHeaderValue.fromMap,
      ),
    );
  }
}
