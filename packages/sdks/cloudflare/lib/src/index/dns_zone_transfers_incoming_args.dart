// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_dns_zone_transfers_incoming_dns_zone_transfers_incoming_args_doc}
/// The set of arguments for DnsZoneTransfersIncoming.
/// {@endtemplate}
/// {@macro pulumi_index_dns_zone_transfers_incoming_dns_zone_transfers_incoming_args_doc}
class const DnsZoneTransfersIncomingArgs({
  /// How often should a secondary zone auto refresh regardless of DNS NOTIFY.
  /// Not applicable for primary zones.
  final pulumi.Input<double?>? autoRefreshSeconds,

  /// Zone name.
  required final pulumi.Input<String> name,

  /// A list of peer tags.
  required final pulumi.Input<List<String>> peers,
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoRefreshSeconds': ?autoRefreshSeconds,
      'name': name,
      'peers': peers,
      'zoneId': zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoRefreshSeconds: pulumi.decodeOptionalInput(
        map['autoRefreshSeconds'],
        pulumi.decodeNumber,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      peers: pulumi.decodeInput(
        map['peers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
