// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_dns_zone_transfers_outgoing_dns_zone_transfers_outgoing_args_doc}
/// The set of arguments for DnsZoneTransfersOutgoing.
/// {@endtemplate}
/// {@macro pulumi_index_dns_zone_transfers_outgoing_dns_zone_transfers_outgoing_args_doc}
class const DnsZoneTransfersOutgoingArgs({
  /// Zone name.
  required final pulumi.Input<String> name,

  /// A list of peer tags.
  required final pulumi.Input<List<String>> peers,
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'peers': peers, 'zoneId': zoneId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      peers: pulumi.decodeInput(
        map['peers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
