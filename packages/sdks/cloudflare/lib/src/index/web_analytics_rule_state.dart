// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering WebAnalyticsRule resources.
class const WebAnalyticsRuleState({
  /// Identifier.
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<String?>? created,
  final pulumi.Input<String?>? host,

  /// Whether the rule includes or excludes traffic from being measured.
  final pulumi.Input<bool?>? inclusive,

  /// Whether the rule is paused or not.
  final pulumi.Input<bool?>? isPaused,
  final pulumi.Input<List<String>?>? paths,
  final pulumi.Input<double?>? priority,

  /// The Web Analytics ruleset identifier.
  final pulumi.Input<String?>? rulesetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'created': ?created,
      'host': ?host,
      'inclusive': ?inclusive,
      'isPaused': ?isPaused,
      'paths': ?paths,
      'priority': ?priority,
      'rulesetId': ?rulesetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      created: pulumi.decodeOptionalInput(map['created'], pulumi.decodeString),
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
      priority: pulumi.decodeOptionalInput(
        map['priority'],
        pulumi.decodeNumber,
      ),
      rulesetId: pulumi.decodeOptionalInput(
        map['rulesetId'],
        pulumi.decodeString,
      ),
    );
  }
}
