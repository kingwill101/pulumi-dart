// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_dns_zone_transfers_peer_get_dns_zone_transfers_peer_args_doc}
/// Arguments for getDnsZoneTransfersPeer.
/// {@endtemplate}
/// {@macro pulumi_index_get_dns_zone_transfers_peer_get_dns_zone_transfers_peer_args_doc}
class const GetDnsZoneTransfersPeerArgs({
  final pulumi.Input<String?>? accountId,
  required final pulumi.Input<String> peerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accountId': ?accountId, 'peerId': peerId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      peerId: pulumi.decodeInput(map['peerId'], pulumi.decodeString),
    );
  }
}
