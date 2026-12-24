// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'contact_detail.dart';

/// {@template pulumi_peering_peer_asn_args_doc}
/// The set of arguments for PeerAsn.
/// {@endtemplate}
/// {@macro pulumi_peering_peer_asn_args_doc}
class const PeerAsnArgs({
  /// The Autonomous System Number (ASN) of the peer.
  final pulumi.Input<int?>? peerAsn,

  /// The peer ASN name.
  final pulumi.Input<String?>? peerAsnName,

  /// The contact details of the peer.
  final pulumi.Input<List<ContactDetail>?>? peerContactDetail,

  /// The name of the peer.
  final pulumi.Input<String?>? peerName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'peerAsn': ?peerAsn,
      'peerAsnName': ?peerAsnName,
      'peerContactDetail':
          ?pulumi.Input.mapOptionalInputValue<
            List<ContactDetail>,
            List<Map<String, dynamic>>
          >(
            peerContactDetail,
            (value) =>
                pulumi.Input.encodeList<ContactDetail, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'peerName': ?peerName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      peerAsn: pulumi.decodeOptionalInput(map['peerAsn'], pulumi.decodeInt),
      peerAsnName: pulumi.decodeOptionalInput(
        map['peerAsnName'],
        pulumi.decodeString,
      ),
      peerContactDetail: pulumi.decodeOptionalInput(
        map['peerContactDetail'],
        (value) => pulumi.decodeObjectList(value, ContactDetail.fromMap),
      ),
      peerName: pulumi.decodeOptionalInput(
        map['peerName'],
        pulumi.decodeString,
      ),
    );
  }
}
