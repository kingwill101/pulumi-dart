// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_ruleset_rule.dart';

/// Result data returned by getRuleset.
class const GetRulesetResult({
  /// The unique ID of the account.
  final String? accountId,

  /// An informative description of the ruleset.
  final String? description,

  /// The unique ID of the ruleset.
  final String? id,

  /// Whether to store the ruleset's rules in `rules`. Defaults to `true`. Set to `false` when you only need the ruleset's other attributes, such as its ID. A managed ruleset can have thousands of rules, which makes the state large and plans slow.
  final bool? includeRules,

  /// The kind of the ruleset.
  /// Available values: "managed", "custom", "root", "zone".
  final String? kind,

  /// The timestamp of when the ruleset was last modified.
  final String? lastUpdated,

  /// The human-readable name of the ruleset.
  final String? name,

  /// The phase of the ruleset.
  /// Available values: "ddos*l4", "ddos*l7", "http*config*settings", "http*custom*errors", "http*log*custom*fields", "http*ratelimit", "http*request*cache*settings", "http*request*dynamic*redirect", "http*request*firewall*custom", "http*request*firewall*managed", "http*request*late*transform", "http*request*origin", "http*request*redirect", "http*request*sanitize", "http*request*sbfm", "http*request*transform", "http*response*cache*settings", "http*response*compression", "http*response*firewall*managed", "http*response*headers*transform", "magic*transit", "magic*transit*ids*managed", "magic*transit*managed", "magic*transit*ratelimit".
  final String? phase,

  /// The list of rules in the ruleset.
  final List<GetRulesetRule>? rules,

  /// The unique ID of the ruleset.
  final String? rulesetId,

  /// The version of the ruleset.
  final String? version,

  /// The unique ID of the zone.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'description': ?description,
      'id': ?id,
      'includeRules': ?includeRules,
      'kind': ?kind,
      'lastUpdated': ?lastUpdated,
      'name': ?name,
      'phase': ?phase,
      'rules': ?switch (rules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetRulesetRule, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'rulesetId': ?rulesetId,
      'version': ?version,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      includeRules: pulumi.decodeOptional(
        map['includeRules'],
        pulumi.decodeBool,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      lastUpdated: pulumi.decodeOptional(
        map['lastUpdated'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      phase: pulumi.decodeOptional(map['phase'], pulumi.decodeString),
      rules: pulumi.decodeOptional(
        map['rules'],
        (value) => pulumi.decodeObjectList(value, GetRulesetRule.fromMap),
      ),
      rulesetId: pulumi.decodeOptional(map['rulesetId'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
