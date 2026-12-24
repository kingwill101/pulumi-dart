// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getPageShieldPolicy.
class const GetPageShieldPolicyResult({
  /// The action to take if the expression matches
  /// Available values: "allow", "log", "add*reporting*directives".
  final String? action,

  /// A description for the policy
  final String? description,

  /// Whether the policy is enabled
  final bool? enabled,

  /// The expression which must match for the policy to be applied, using the Cloudflare Firewall rule expression syntax
  final String? expression,

  /// Identifier
  final String? id,

  /// Identifier
  final String? policyId,

  /// The policy which will be applied
  final String? value,

  /// Identifier
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': ?action,
      'description': ?description,
      'enabled': ?enabled,
      'expression': ?expression,
      'id': ?id,
      'policyId': ?policyId,
      'value': ?value,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptional(map['action'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      expression: pulumi.decodeOptional(map['expression'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      policyId: pulumi.decodeOptional(map['policyId'], pulumi.decodeString),
      value: pulumi.decodeOptional(map['value'], pulumi.decodeString),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
