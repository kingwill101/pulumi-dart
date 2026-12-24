// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_firewall_rules_result.dart';

/// Result data returned by getFirewallRules.
class const GetFirewallRulesInvokeResult({
  /// The action to search for. Must be an exact match.
  final String? action,

  /// A case-insensitive string to find in the description.
  final String? description,

  /// The unique identifier of the firewall rule.
  final String? id,

  /// Max items to fetch, default: 1000
  final int? maxItems,

  /// When true, indicates that the firewall rule is currently paused.
  final bool? paused,

  /// The items returned by the data source
  final List<GetFirewallRulesResult>? results,

  /// Defines an identifier.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': ?action,
      'description': ?description,
      'id': ?id,
      'maxItems': ?maxItems,
      'paused': ?paused,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetFirewallRulesResult, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptional(map['action'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      paused: pulumi.decodeOptional(map['paused'], pulumi.decodeBool),
      results: pulumi.decodeOptional(
        map['results'],
        (value) =>
            pulumi.decodeObjectList(value, GetFirewallRulesResult.fromMap),
      ),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
