// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authz_policy_http_rule_from.dart';
import 'authz_policy_http_rule_to.dart';

class const AuthzPolicyHttpRule({
  /// Describes properties of one or more sources of a request.
  /// Structure is documented below.
  final pulumi.Input<AuthzPolicyHttpRuleFrom?>? from,

  /// Describes properties of one or more targets of a request
  /// Structure is documented below.
  final pulumi.Input<AuthzPolicyHttpRuleTo?>? to,

  /// CEL expression that describes the conditions to be satisfied for the action. The result of the CEL expression is ANDed with the from and to. Refer to the CEL language reference for a list of available attributes.
  final pulumi.Input<String?>? when,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'from':
          ?pulumi.Input.mapOptionalInputValue<
            AuthzPolicyHttpRuleFrom,
            Map<String, dynamic>
          >(from, (value) => value.toMap()),
      'to':
          ?pulumi.Input.mapOptionalInputValue<
            AuthzPolicyHttpRuleTo,
            Map<String, dynamic>
          >(to, (value) => value.toMap()),
      'when': ?when,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      from: pulumi.decodeOptionalObjectInput(
        map['from'],
        AuthzPolicyHttpRuleFrom.fromMap,
      ),
      to: pulumi.decodeOptionalObjectInput(
        map['to'],
        AuthzPolicyHttpRuleTo.fromMap,
      ),
      when: pulumi.decodeOptionalInput(map['when'], pulumi.decodeString),
    );
  }
}
