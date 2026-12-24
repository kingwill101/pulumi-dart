// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ruleset_rule.dart';

/// Input properties used for looking up and filtering Ruleset resources.
class const RulesetState({
  /// The unique ID of the account.
  final pulumi.Input<String?>? accountId,

  /// An informative description of the ruleset.
  final pulumi.Input<String?>? description,

  /// The kind of the ruleset.
  /// Available values: "managed", "custom", "root", "zone".
  final pulumi.Input<String?>? kind,

  /// The timestamp of when the ruleset was last modified.
  final pulumi.Input<String?>? lastUpdated,

  /// The human-readable name of the ruleset.
  final pulumi.Input<String?>? name,

  /// The phase of the ruleset.
  /// Available values: "ddos*l4", "ddos*l7", "http*config*settings", "http*custom*errors", "http*log*custom*fields", "http*ratelimit", "http*request*cache*settings", "http*request*dynamic*redirect", "http*request*firewall*custom", "http*request*firewall*managed", "http*request*late*transform", "http*request*origin", "http*request*redirect", "http*request*sanitize", "http*request*sbfm", "http*request*transform", "http*response*cache*settings", "http*response*compression", "http*response*firewall*managed", "http*response*headers*transform", "magic*transit", "magic*transit*ids*managed", "magic*transit*managed", "magic*transit*ratelimit".
  final pulumi.Input<String?>? phase,

  /// The list of rules in the ruleset.
  final pulumi.Input<List<RulesetRule>?>? rules,

  /// The version of the ruleset.
  final pulumi.Input<String?>? version,

  /// The unique ID of the zone.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'description': ?description,
      'kind': ?kind,
      'lastUpdated': ?lastUpdated,
      'name': ?name,
      'phase': ?phase,
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<RulesetRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<RulesetRule, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'version': ?version,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      lastUpdated: pulumi.decodeOptionalInput(
        map['lastUpdated'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      phase: pulumi.decodeOptionalInput(map['phase'], pulumi.decodeString),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(value, RulesetRule.fromMap),
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
