// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_web_analytics_rule_web_analytics_rule_args_doc}
/// The set of arguments for WebAnalyticsRule.
/// {@endtemplate}
/// {@macro pulumi_index_web_analytics_rule_web_analytics_rule_args_doc}
class const WebAnalyticsRuleArgs({
  /// Identifier.
  required final pulumi.Input<String> accountId,
  final pulumi.Input<String?>? host,

  /// Whether the rule includes or excludes traffic from being measured.
  final pulumi.Input<bool?>? inclusive,

  /// Whether the rule is paused or not.
  final pulumi.Input<bool?>? isPaused,
  final pulumi.Input<List<String>?>? paths,

  /// The Web Analytics ruleset identifier.
  required final pulumi.Input<String> rulesetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'host': ?host,
      'inclusive': ?inclusive,
      'isPaused': ?isPaused,
      'paths': ?paths,
      'rulesetId': rulesetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      host: pulumi.decodeOptionalInput(map['host'], pulumi.decodeString),
      inclusive: pulumi.decodeOptionalInput(
        map['inclusive'],
        pulumi.decodeBool,
      ),
      isPaused: pulumi.decodeOptionalInput(map['isPaused'], pulumi.decodeBool),
      paths: pulumi.decodeOptionalInput(
        map['paths'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      rulesetId: pulumi.decodeInput(map['rulesetId'], pulumi.decodeString),
    );
  }
}
