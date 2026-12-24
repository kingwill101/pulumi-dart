// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering PageShieldPolicy resources.
class const PageShieldPolicyState({
  /// The action to take if the expression matches
  /// Available values: "allow", "log", "add*reporting*directives".
  final pulumi.Input<String?>? action,

  /// A description for the policy
  final pulumi.Input<String?>? description,

  /// Whether the policy is enabled
  final pulumi.Input<bool?>? enabled,

  /// The expression which must match for the policy to be applied, using the Cloudflare Firewall rule expression syntax
  final pulumi.Input<String?>? expression,

  /// The policy which will be applied
  final pulumi.Input<String?>? value,

  /// Identifier
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': ?action,
      'description': ?description,
      'enabled': ?enabled,
      'expression': ?expression,
      'value': ?value,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalInput(map['action'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      expression: pulumi.decodeOptionalInput(
        map['expression'],
        pulumi.decodeString,
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
