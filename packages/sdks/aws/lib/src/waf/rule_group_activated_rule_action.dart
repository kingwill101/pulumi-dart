// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class RuleGroupActivatedRuleAction {
  /// e.g., `BLOCK`, `ALLOW`, or `COUNT`.
  final pulumi.Input<String> type;

  /// Creates a new [RuleGroupActivatedRuleAction].
  /// [type] e.g., `BLOCK`, `ALLOW`, or `COUNT`.
  const RuleGroupActivatedRuleAction({
    required this.type,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'type': type,
    };
  }

  factory RuleGroupActivatedRuleAction.fromMap(Map<String, dynamic> map) {
    return RuleGroupActivatedRuleAction(
      type: pulumi.Input.fromValue(map['type'] as String),
    );
  }
}
