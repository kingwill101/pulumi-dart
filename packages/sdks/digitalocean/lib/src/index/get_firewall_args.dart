// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_firewall_inbound_rule.dart';
import 'get_firewall_outbound_rule.dart';

/// {@template pulumi_index_get_firewall_get_firewall_args_doc}
/// Arguments for getFirewall.
/// {@endtemplate}
/// {@macro pulumi_index_get_firewall_get_firewall_args_doc}
class const GetFirewallArgs({
  /// The list of the IDs of the Droplets assigned to
  /// the Firewall.
  final pulumi.Input<List<int>?>? dropletIds,

  /// The ID of the firewall to retrieve information
  /// about.
  required final pulumi.Input<String> firewallId,
  final pulumi.Input<List<GetFirewallInboundRule>?>? inboundRules,
  final pulumi.Input<List<GetFirewallOutboundRule>?>? outboundRules,

  /// The names of the Tags assigned to the Firewall.
  final pulumi.Input<List<String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dropletIds': ?dropletIds,
      'firewallId': firewallId,
      'inboundRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetFirewallInboundRule>,
            List<Map<String, dynamic>>
          >(
            inboundRules,
            (value) =>
                pulumi.Input.encodeList<
                  GetFirewallInboundRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'outboundRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetFirewallOutboundRule>,
            List<Map<String, dynamic>>
          >(
            outboundRules,
            (value) =>
                pulumi.Input.encodeList<
                  GetFirewallOutboundRule,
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
      firewallId: pulumi.decodeInput(map['firewallId'], pulumi.decodeString),
      inboundRules: pulumi.decodeOptionalInput(
        map['inboundRules'],
        (value) =>
            pulumi.decodeObjectList(value, GetFirewallInboundRule.fromMap),
      ),
      outboundRules: pulumi.decodeOptionalInput(
        map['outboundRules'],
        (value) =>
            pulumi.decodeObjectList(value, GetFirewallOutboundRule.fromMap),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
