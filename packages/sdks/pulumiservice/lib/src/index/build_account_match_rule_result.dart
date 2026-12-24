// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by buildAccountMatchRule.
class const BuildAccountMatchRuleResult({
  /// The match rule, as the Pulumi Cloud expression a policy group's match rule field takes.
  final Map<String, dynamic>? matchRule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'matchRule': ?matchRule};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      matchRule: pulumi.decodeOptional(
        map['matchRule'],
        (value) => pulumi.decodeMap(value, (value) => value),
      ),
    );
  }
}
