// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_firewall_rules_get_firewall_rules_args_doc}
/// Arguments for getFirewallRules.
/// {@endtemplate}
/// {@macro pulumi_index_get_firewall_rules_get_firewall_rules_args_doc}
class const GetFirewallRulesArgs({
  /// The action to search for. Must be an exact match.
  final pulumi.Input<String?>? action,

  /// A case-insensitive string to find in the description.
  final pulumi.Input<String?>? description,

  /// The unique identifier of the firewall rule.
  final pulumi.Input<String?>? id,

  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,

  /// When true, indicates that the firewall rule is currently paused.
  final pulumi.Input<bool?>? paused,

  /// Defines an identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': ?action,
      'description': ?description,
      'id': ?id,
      'maxItems': ?maxItems,
      'paused': ?paused,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalInput(map['action'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      paused: pulumi.decodeOptionalInput(map['paused'], pulumi.decodeBool),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
