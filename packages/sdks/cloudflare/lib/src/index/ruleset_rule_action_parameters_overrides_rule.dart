// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RulesetRuleActionParametersOverridesRule({
  /// The action to override the rule with.
  final pulumi.Input<String?>? action,

  /// Whether to enable execution of the rule.
  final pulumi.Input<bool?>? enabled,

  /// The ID of the rule to override.
  required final pulumi.Input<String> id,

  /// The score threshold to use for the rule.
  final pulumi.Input<int?>? scoreThreshold,

  /// The sensitivity level to use for the rule. This option is only applicable for DDoS phases.
  /// Available values: "default", "medium", "low", "eoff".
  final pulumi.Input<String?>? sensitivityLevel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': ?action,
      'enabled': ?enabled,
      'id': id,
      'scoreThreshold': ?scoreThreshold,
      'sensitivityLevel': ?sensitivityLevel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalInput(map['action'], pulumi.decodeString),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      scoreThreshold: pulumi.decodeOptionalInput(
        map['scoreThreshold'],
        pulumi.decodeInt,
      ),
      sensitivityLevel: pulumi.decodeOptionalInput(
        map['sensitivityLevel'],
        pulumi.decodeString,
      ),
    );
  }
}
