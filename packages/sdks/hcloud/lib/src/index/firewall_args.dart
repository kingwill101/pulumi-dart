// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firewall_apply_to.dart';
import 'firewall_rule.dart';

/// {@template pulumi_index_firewall_firewall_args_doc}
/// The set of arguments for Firewall.
/// {@endtemplate}
/// {@macro pulumi_index_firewall_firewall_args_doc}
class const FirewallArgs({
  /// Resources the firewall should be assigned to
  final pulumi.Input<List<FirewallApplyTo>?>? applyTos,

  /// User-defined labels (key-value pairs) should be created with.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Name of the Firewall.
  final pulumi.Input<String?>? name,

  /// Configuration of a Rule from this Firewall.
  final pulumi.Input<List<FirewallRule>?>? rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applyTos':
          ?pulumi.Input.mapOptionalInputValue<
            List<FirewallApplyTo>,
            List<Map<String, dynamic>>
          >(
            applyTos,
            (value) =>
                pulumi.Input.encodeList<FirewallApplyTo, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'labels': ?labels,
      'name': ?name,
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<FirewallRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<FirewallRule, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applyTos: pulumi.decodeOptionalInput(
        map['applyTos'],
        (value) => pulumi.decodeObjectList(value, FirewallApplyTo.fromMap),
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(value, FirewallRule.fromMap),
      ),
    );
  }
}
