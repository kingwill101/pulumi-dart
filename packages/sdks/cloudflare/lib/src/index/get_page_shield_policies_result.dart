// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPageShieldPoliciesResult({
  /// The action to take if the expression matches
  /// Available values: "allow", "log", "add*reporting*directives".
  required final pulumi.Input<String> action,

  /// A description for the policy
  required final pulumi.Input<String> description,

  /// Whether the policy is enabled
  required final pulumi.Input<bool> enabled,

  /// The expression which must match for the policy to be applied, using the Cloudflare Firewall rule expression syntax
  required final pulumi.Input<String> expression,

  /// Identifier
  required final pulumi.Input<String> id,

  /// The policy which will be applied
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'description': description,
      'enabled': enabled,
      'expression': expression,
      'id': id,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      expression: pulumi.decodeInput(map['expression'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
