// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authz_policy_network_rule_from.dart';
import 'authz_policy_network_rule_to.dart';

class const AuthzPolicyNetworkRule({
  /// Describes properties of one or more sources of a request.
  /// Structure is documented below.
  final pulumi.Input<AuthzPolicyNetworkRuleFrom?>? from,

  /// Describes properties of one or more targets of a request
  /// Structure is documented below.
  final pulumi.Input<AuthzPolicyNetworkRuleTo?>? to,

  /// CEL expression that describes the conditions to be satisfied for the action. The result of the CEL expression is ANDed with the from and to. Refer to the CEL language reference for a list of available attributes.
  final pulumi.Input<String?>? when,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'from':
          ?pulumi.Input.mapOptionalInputValue<
            AuthzPolicyNetworkRuleFrom,
            Map<String, dynamic>
          >(from, (value) => value.toMap()),
      'to':
          ?pulumi.Input.mapOptionalInputValue<
            AuthzPolicyNetworkRuleTo,
            Map<String, dynamic>
          >(to, (value) => value.toMap()),
      'when': ?when,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      from: pulumi.decodeOptionalObjectInput(
        map['from'],
        AuthzPolicyNetworkRuleFrom.fromMap,
      ),
      to: pulumi.decodeOptionalObjectInput(
        map['to'],
        AuthzPolicyNetworkRuleTo.fromMap,
      ),
      when: pulumi.decodeOptionalInput(map['when'], pulumi.decodeString),
    );
  }
}
