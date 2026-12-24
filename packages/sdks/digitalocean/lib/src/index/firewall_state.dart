// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firewall_inbound_rule.dart';
import 'firewall_outbound_rule.dart';
import 'firewall_pending_change.dart';

/// Input properties used for looking up and filtering Firewall resources.
class const FirewallState({
  /// A time value given in ISO8601 combined date and time format
  /// that represents when the Firewall was created.
  final pulumi.Input<String?>? createdAt,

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

  /// An list of object containing the fields, "dropletId",
  /// "removing", and "status".  It is provided to detail exactly which Droplets
  /// are having their security policies updated.  When empty, all changes
  /// have been successfully applied.
  final pulumi.Input<List<FirewallPendingChange>?>? pendingChanges,

  /// A status string indicating the current state of the Firewall.
  /// This can be "waiting", "succeeded", or "failed".
  final pulumi.Input<String?>? status,

  /// The names of the Tags assigned to the Firewall (max. 5).
  final pulumi.Input<List<String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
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
      'pendingChanges':
          ?pulumi.Input.mapOptionalInputValue<
            List<FirewallPendingChange>,
            List<Map<String, dynamic>>
          >(
            pendingChanges,
            (value) =>
                pulumi.Input.encodeList<
                  FirewallPendingChange,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'status': ?status,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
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
      pendingChanges: pulumi.decodeOptionalInput(
        map['pendingChanges'],
        (value) =>
            pulumi.decodeObjectList(value, FirewallPendingChange.fromMap),
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
