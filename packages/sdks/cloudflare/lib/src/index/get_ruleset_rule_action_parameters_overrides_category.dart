// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRulesetRuleActionParametersOverridesCategory({
  /// The action to override rules in the category with.
  required final pulumi.Input<String> action,

  /// The name of the category to override.
  required final pulumi.Input<String> category,

  /// Whether to enable execution of rules in the category.
  required final pulumi.Input<bool> enabled,

  /// The sensitivity level to use for rules in the category. This option is only applicable for DDoS phases.
  /// Available values: "default", "medium", "low", "eoff".
  required final pulumi.Input<String> sensitivityLevel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'category': category,
      'enabled': enabled,
      'sensitivityLevel': sensitivityLevel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      category: pulumi.decodeInput(map['category'], pulumi.decodeString),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      sensitivityLevel: pulumi.decodeInput(
        map['sensitivityLevel'],
        pulumi.decodeString,
      ),
    );
  }
}
