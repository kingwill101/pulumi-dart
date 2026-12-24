// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firewall_inbound_rule.dart';
import 'firewall_outbound_rule.dart';

/// {@template pulumi_index_firewall_firewall_args_doc}
/// The set of arguments for Firewall.
/// {@endtemplate}
/// {@macro pulumi_index_firewall_firewall_args_doc}
class const FirewallArgs({
  /// The list of the IDs of the Droplets assigned
  /// to the Firewall (max. 10). If you want to assign more droplets to the
  /// Firewall, add Tags to them and use the `tags` argument below.
  final pulumi.Input<List<int>?>? dropletIds,

  /// The inbound access rule block for the Firewall.
  /// The `inboundRule` block is documented below.
  final pulumi.Input<List<FirewallInboundRule>?>? inboundRules,

  /// The Firewall name
  final pulumi.Input<String?>? name,

  /// The outbound access rule block for the Firewall.
  /// The `outboundRule` block is documented below.
  final pulumi.Input<List<FirewallOutboundRule>?>? outboundRules,

  /// The names of the Tags assigned to the Firewall (max. 5).
  final pulumi.Input<List<String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dropletIds': ?dropletIds,
      'inboundRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<FirewallInboundRule>,
            List<Map<String, dynamic>>
          >(
            inboundRules,
            (value) =>
                pulumi.Input.encodeList<
                  FirewallInboundRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'outboundRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<FirewallOutboundRule>,
            List<Map<String, dynamic>>
          >(
            outboundRules,
            (value) =>
                pulumi.Input.encodeList<
                  FirewallOutboundRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dropletIds: pulumi.decodeOptionalInput(
        map['dropletIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      inboundRules: pulumi.decodeOptionalInput(
        map['inboundRules'],
        (value) => pulumi.decodeObjectList(value, FirewallInboundRule.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      outboundRules: pulumi.decodeOptionalInput(
        map['outboundRules'],
        (value) => pulumi.decodeObjectList(value, FirewallOutboundRule.fromMap),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
