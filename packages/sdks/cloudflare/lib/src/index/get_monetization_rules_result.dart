// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_monetization_rules_rule.dart';

/// Result data returned by getMonetizationRules.
class const GetMonetizationRulesResult({
  /// The unique ID of the zone.
  final String? id,

  /// The zone's payment rules, in the order they are evaluated. Empty when the zone has no payment rules.
  final List<GetMonetizationRulesRule>? rules,

  /// The unique ID of the zone.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'rules': ?switch (rules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetMonetizationRulesRule,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      rules: pulumi.decodeOptional(
        map['rules'],
        (value) =>
            pulumi.decodeObjectList(value, GetMonetizationRulesRule.fromMap),
      ),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
