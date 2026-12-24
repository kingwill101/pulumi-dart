// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_ruleset_get_ruleset_args_doc}
/// Arguments for getRuleset.
/// {@endtemplate}
/// {@macro pulumi_index_get_ruleset_get_ruleset_args_doc}
class const GetRulesetArgs({
  /// The unique ID of the account.
  final pulumi.Input<String?>? accountId,

  /// The unique ID of the ruleset.
  final pulumi.Input<String?>? id,

  /// Whether to store the ruleset's rules in `rules`. Defaults to `true`. Set to `false` when you only need the ruleset's other attributes, such as its ID. A managed ruleset can have thousands of rules, which makes the state large and plans slow.
  final pulumi.Input<bool?>? includeRules,

  /// The unique ID of the ruleset.
  final pulumi.Input<String?>? rulesetId,

  /// The unique ID of the zone.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'id': ?id,
      'includeRules': ?includeRules,
      'rulesetId': ?rulesetId,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      includeRules: pulumi.decodeOptionalInput(
        map['includeRules'],
        pulumi.decodeBool,
      ),
      rulesetId: pulumi.decodeOptionalInput(
        map['rulesetId'],
        pulumi.decodeString,
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
