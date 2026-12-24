// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_firewall_apply_to.dart';
import 'get_firewall_rule.dart';

/// Result data returned by getFirewall.
class const GetFirewallResult({
  /// Configuration of the Applied Resources
  final List<GetFirewallApplyTo>? applyTos,

  /// (int) Unique ID of the Firewall.
  final int? id,

  /// (map) User-defined labels (key-value pairs)
  final Map<String, String>? labels,
  final bool? mostRecent,

  /// (string) Name of the Firewall.
  final String? name,

  /// (string) Configuration of a Rule from this Firewall.
  final List<GetFirewallRule>? rules,
  final String? withSelector,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applyTos': ?switch (applyTos) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetFirewallApplyTo, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'labels': ?labels,
      'mostRecent': ?mostRecent,
      'name': ?name,
      'rules': ?switch (rules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetFirewallRule, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'withSelector': ?withSelector,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applyTos: pulumi.decodeOptional(
        map['applyTos'],
        (value) => pulumi.decodeObjectList(value, GetFirewallApplyTo.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeInt),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      mostRecent: pulumi.decodeOptional(map['mostRecent'], pulumi.decodeBool),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      rules: pulumi.decodeOptional(
        map['rules'],
        (value) => pulumi.decodeObjectList(value, GetFirewallRule.fromMap),
      ),
      withSelector: pulumi.decodeOptional(
        map['withSelector'],
        pulumi.decodeString,
      ),
    );
  }
}
