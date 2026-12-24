// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_firewall_inbound_rule.dart';
import 'get_firewall_outbound_rule.dart';
import 'get_firewall_pending_change.dart';

/// Result data returned by getFirewall.
class const GetFirewallResult({
  /// A time value given in ISO8601 combined date and time format
  /// that represents when the Firewall was created.
  final String? createdAt,

  /// The list of the IDs of the Droplets assigned to
  /// the Firewall.
  final List<int>? dropletIds,
  final String? firewallId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final List<GetFirewallInboundRule>? inboundRules,

  /// The name of the Firewall.
  final String? name,
  final List<GetFirewallOutboundRule>? outboundRules,

  /// A set of object containing the fields, `dropletId`,
  /// `removing`, and `status`.  It is provided to detail exactly which Droplets
  /// are having their security policies updated.  When empty, all changes
  /// have been successfully applied.
  final List<GetFirewallPendingChange>? pendingChanges,

  /// A status string indicating the current state of the Firewall.
  /// This can be "waiting", "succeeded", or "failed".
  final String? status,

  /// The names of the Tags assigned to the Firewall.
  final List<String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'dropletIds': ?dropletIds,
      'firewallId': ?firewallId,
      'id': ?id,
      'inboundRules': ?switch (inboundRules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetFirewallInboundRule, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'name': ?name,
      'outboundRules': ?switch (outboundRules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetFirewallOutboundRule,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'pendingChanges': ?switch (pendingChanges) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetFirewallPendingChange,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'status': ?status,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      dropletIds: pulumi.decodeOptional(
        map['dropletIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      firewallId: pulumi.decodeOptional(map['firewallId'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      inboundRules: pulumi.decodeOptional(
        map['inboundRules'],
        (value) =>
            pulumi.decodeObjectList(value, GetFirewallInboundRule.fromMap),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      outboundRules: pulumi.decodeOptional(
        map['outboundRules'],
        (value) =>
            pulumi.decodeObjectList(value, GetFirewallOutboundRule.fromMap),
      ),
      pendingChanges: pulumi.decodeOptional(
        map['pendingChanges'],
        (value) =>
            pulumi.decodeObjectList(value, GetFirewallPendingChange.fromMap),
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
