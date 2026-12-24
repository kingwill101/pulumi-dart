// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RuleGroupRuleActionMonetize({
  /// Integer multiplier applied to the base price defined in the rule group's `monetizationConfig` when charging for a matching request. Expressed as a string. Valid values are `1` to `100` (for example, `"5"`).
  final pulumi.Input<String?>? priceMultiplier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'priceMultiplier': ?priceMultiplier};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      priceMultiplier: pulumi.decodeOptionalInput(
        map['priceMultiplier'],
        pulumi.decodeString,
      ),
    );
  }
}
