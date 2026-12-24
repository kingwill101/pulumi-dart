// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_rulesets_result.dart';
import 'get_rulesets_ruleset.dart';

/// Result data returned by getRulesets.
class const GetRulesetsInvokeResult({
  /// The unique ID of the account.
  final String? accountId,

  /// Maximum number of rulesets to fetch (defaults to 1000).
  final int? maxItems,

  /// A list of rulesets. The returned information will not include the rules in each ruleset.
  final List<GetRulesetsResult>? results,

  /// A list of rulesets. The returned information will not include the rules in each ruleset.
  final List<GetRulesetsRuleset>? rulesets,

  /// The unique ID of the zone.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'maxItems': ?maxItems,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetRulesetsResult, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'rulesets': ?switch (rulesets) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetRulesetsRuleset, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      results: pulumi.decodeOptional(
        map['results'],
        (value) => pulumi.decodeObjectList(value, GetRulesetsResult.fromMap),
      ),
      rulesets: pulumi.decodeOptional(
        map['rulesets'],
        (value) => pulumi.decodeObjectList(value, GetRulesetsRuleset.fromMap),
      ),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
