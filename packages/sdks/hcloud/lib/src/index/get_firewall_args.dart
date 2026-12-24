// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_firewall_apply_to.dart';
import 'get_firewall_rule.dart';

/// {@template pulumi_index_get_firewall_get_firewall_args_doc}
/// Arguments for getFirewall.
/// {@endtemplate}
/// {@macro pulumi_index_get_firewall_get_firewall_args_doc}
class const GetFirewallArgs({
  /// Configuration of the Applied Resources
  final pulumi.Input<List<GetFirewallApplyTo>?>? applyTos,

  /// ID of the firewall.
  final pulumi.Input<int?>? id,

  /// (map) User-defined labels (key-value pairs)
  final pulumi.Input<Map<String, String>?>? labels,

  /// Return most recent firewall if multiple are found.
  final pulumi.Input<bool?>? mostRecent,

  /// Name of the firewall.
  final pulumi.Input<String?>? name,

  /// (string) Configuration of a Rule from this Firewall.
  final pulumi.Input<List<GetFirewallRule>?>? rules,

  /// [Label selector](https://docs.hetzner.cloud/reference/cloud#label-selector)
  final pulumi.Input<String?>? withSelector,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applyTos':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetFirewallApplyTo>,
            List<Map<String, dynamic>>
          >(
            applyTos,
            (value) =>
                pulumi.Input.encodeList<
                  GetFirewallApplyTo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'id': ?id,
      'labels': ?labels,
      'mostRecent': ?mostRecent,
      'name': ?name,
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetFirewallRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<GetFirewallRule, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'withSelector': ?withSelector,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applyTos: pulumi.decodeOptionalInput(
        map['applyTos'],
        (value) => pulumi.decodeObjectList(value, GetFirewallApplyTo.fromMap),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeInt),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      mostRecent: pulumi.decodeOptionalInput(
        map['mostRecent'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(value, GetFirewallRule.fromMap),
      ),
      withSelector: pulumi.decodeOptionalInput(
        map['withSelector'],
        pulumi.decodeString,
      ),
    );
  }
}
